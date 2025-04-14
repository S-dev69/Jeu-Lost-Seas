from model.model_pg import execute_select_query, create_partie
from controleurs.includes import add_message

print("[DEBUG] Début exécution partie.py")

# 1. Vérification joueur
try:
    print("[DEBUG] SESSION initiale:", SESSION)
    if 'JOUEUR' not in SESSION or SESSION['JOUEUR'] is None:
        print("[DEBUG] Aucun joueur, redirection vers /")
        REQUEST_VARS['redirect'] = "/"
        add_message(SESSION, "danger", "Aucun joueur sélectionné.")
        REQUEST_VARS['parties_en_cours'] = []
    else:
        id_joueur = SESSION['JOUEUR']['idjoueur']
        print("[DEBUG] id_joueur:", id_joueur)

        # 2. Liste des parties en cours
        try:
            query = "SELECT idpartie, score, etat FROM Partie WHERE idjoueur = %s AND etat = 'En cours'"
            REQUEST_VARS['parties_en_cours'] = execute_select_query(SESSION['CONNEXION'], query, (id_joueur,))
            print("[DEBUG] Parties en cours:", REQUEST_VARS['parties_en_cours'])
        except Exception as e:
            print("[DEBUG] Erreur récupération parties:", str(e))
            add_message(SESSION, "danger", f"Erreur récupération parties: {str(e)}")
            REQUEST_VARS['parties_en_cours'] = []

        # 3. Création d'une nouvelle partie
        if 'bouton_creer' in POST:
            print("[DEBUG] Tentative création partie, POST:", POST)
            try:
                n = int(POST['n']) if 'n' in POST and POST['n'].isdigit() else 5
                difficulte = POST.get('difficulte', 'Facile')
                niveau_contraintes = [difficulte.lower()] * (2 * n)
                print("[DEBUG] Appel create_partie avec id_joueur:", id_joueur, "n:", n, "difficulte:", difficulte)
                id_partie = create_partie(SESSION['CONNEXION'], id_joueur, difficulte, n, niveau_contraintes)
                print("[DEBUG] create_partie retourné id_partie:", id_partie)
                SESSION['current_partie'] = id_partie
                print("[DEBUG] SESSION['current_partie'] défini:", SESSION['current_partie'])
                REQUEST_VARS['redirect'] = "/jeu"
                add_message(SESSION, "success", f"Partie #{id_partie} créée.")
            except Exception as e:
                print("[DEBUG] Erreur création partie:", str(e))
                add_message(SESSION, "danger", f"Erreur création: {str(e)}")
                SESSION['current_partie'] = None

        # 4. Reprise d'une partie
        if 'idPartie' in POST:
            print("[DEBUG] Tentative reprise partie, POST:", POST)
            try:
                id_partie_val = POST['idPartie']
                if isinstance(id_partie_val, list):
                    id_partie_val = id_partie_val[0]
                id_partie = int(id_partie_val)
                SESSION['current_partie'] = id_partie
                print("[DEBUG] Reprise partie, id_partie:", id_partie)
                REQUEST_VARS['redirect'] = "/jeu"
                add_message(SESSION, "success", f"Partie #{id_partie} reprise.")
            except Exception as e:
                print("[DEBUG] Erreur reprise partie:", str(e))
                add_message(SESSION, "danger", f"Erreur reprise: {str(e)}")

except Exception as e:
    print("[DEBUG] Erreur globale:", str(e))
    add_message(SESSION, "danger", f"Erreur: {str(e)}")
    REQUEST_VARS['parties_en_cours'] = []

print("[DEBUG] Fin exécution partie.py")