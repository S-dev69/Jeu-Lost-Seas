#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
partie.py
"""

from model.model_pg import create_partie, get_parties_en_cours
from controleurs.includes import add_activity, add_message

print("[DEBUG] Début exécution partie.py")

# Ajouter une activité pour le journal historique
add_activity(SESSION.get('HISTORIQUE', []), "Accès à la page des parties")

try:
    print("[DEBUG] SESSION initiale:", SESSION)
    current_id = SESSION.get('JOUEUR', {}).get('idjoueur')
    
    if not current_id:
        print("[DEBUG] Aucun joueur, redirection vers /")
        REQUEST_VARS['redirect'] = "/"
        add_message(SESSION, "danger", "Aucun joueur sélectionné.")
        REQUEST_VARS['parties_en_cours'] = []
    else:
        print("[DEBUG] current_id:", current_id)
        
        # Récupérer les parties en cours
        try:
            parties_en_cours = get_parties_en_cours(SESSION['CONNEXION'], current_id)
            REQUEST_VARS['parties_en_cours'] = parties_en_cours
            print("[DEBUG] Parties en cours:", parties_en_cours)
        except Exception as e:
            print("[DEBUG] Erreur récupération parties:", str(e))
            add_message(SESSION, "danger", f"Erreur récupération parties: {str(e)}")
            REQUEST_VARS['parties_en_cours'] = []

        # Création d'une nouvelle partie
        if POST and 'bouton_creer' in POST:
            print("[DEBUG] Tentative création partie, POST:", POST)
            try:
                # Extraire et valider les données du formulaire
                difficulte = POST.get('difficulte', 'Facile')  # Corrigé de 'Difficulte' à 'difficulte'
                if isinstance(difficulte, list):
                    difficulte = difficulte[0]
                
                n_raw = POST.get('n', '5')
                if isinstance(n_raw, list):
                    n_raw = n_raw[0]
                
                taille = int(n_raw) if n_raw.isdigit() else 5
                if taille < 2 or taille > 10:
                    raise ValueError("Taille de grille doit être entre 2 et 10")
                if difficulte == 'Difficile' and taille > 9:
                    raise ValueError("Pour le niveau Difficile, la taille de la grille doit être au maximum 9")
                
                print("[DEBUG] Données formulaire: difficulte=", difficulte, "taille=", taille)
                add_message(SESSION, "success", "Les données ont bien été envoyées.")

                # Créer la partie (create_partie s'occupe de créer la grille)
                id_partie = create_partie(
                    SESSION['CONNEXION'],
                    current_id,
                    difficulte,
                    taille
                )
                if not id_partie:
                    raise Exception("Échec de la création de la partie.")

                print("[DEBUG] Partie créée: id_partie=", id_partie)
                
                # Mettre à jour la session
                SESSION['current_partie'] = id_partie
                REQUEST_VARS['redirect'] = "/jeu"
                
                # Ajouter des messages et activité
                add_message(SESSION, "success", f"Partie #{id_partie} créée avec succès!")
                add_activity(SESSION.get('HISTORIQUE', []), f"Création partie #{id_partie}")
                
            except Exception as e:
                print("[DEBUG] Erreur création partie:", str(e))
                add_message(SESSION, "danger", f"Erreur lors de la création: {str(e)}")
                SESSION['current_partie'] = None

        # Reprise d'une partie existante
        elif POST and 'idPartie' in POST:
            print("[DEBUG] Tentative reprise partie, POST:", POST)
            try:
                id_partie_val = POST['idPartie']
                if isinstance(id_partie_val, list):
                    id_partie_val = id_partie_val[0]
                id_partie = int(id_partie_val)
                
                SESSION['current_partie'] = id_partie
                REQUEST_VARS['redirect'] = "/jeu"
                add_message(SESSION, "success", f"Partie #{id_partie} reprise.")
                add_activity(SESSION.get('HISTORIQUE', []), f"Reprise partie #{id_partie}")
                print("[DEBUG] Reprise partie: id_partie=", id_partie)
                
            except Exception as e:
                print("[DEBUG] Erreur reprise partie:", str(e))
                add_message(SESSION, "danger", f"Erreur reprise: {str(e)}")

except Exception as e:
    print("[DEBUG] Erreur globale:", str(e))
    add_message(SESSION, "danger", f"Erreur: {str(e)}")
    REQUEST_VARS['parties_en_cours'] = []

print("[DEBUG] Fin exécution partie.py")