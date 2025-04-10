from model.model_pg import create_partie, get_parties_en_cours, get_grille_by_partie, get_pioche_by_partie
from controleurs.includes import add_activity, format_message, check_file_access, get_static_path
from tempfile import mkstemp
from os.path import basename
import random

add_activity(SESSION['HISTORIQUE'], "accès à la page des parties")

REQUEST_VARS = {}
REQUEST_VARS['taille_grille'] = 5
REQUEST_VARS['difficulte'] = 'Facile'
REQUEST_VARS['parties_en_cours'] = []
REQUEST_VARS['fichier_genere'] = None
REQUEST_VARS['grille'] = None
REQUEST_VARS['pioche'] = None
REQUEST_VARS['id_partie'] = None
REQUEST_VARS['redirect'] = None

if 'JOUEUR' not in SESSION or not SESSION['JOUEUR']:
    REQUEST_VARS.update(format_message("Aucun joueur sélectionné. Redirection vers la page d'accueil.", "alert-error"))
    REQUEST_VARS['redirect'] = "/"
else:
    id_joueur = SESSION['JOUEUR']['idjoueur']
    parties_en_cours = get_parties_en_cours(SESSION['CONNEXION'], id_joueur)
    if parties_en_cours:
        REQUEST_VARS['parties_en_cours'] = [
            {'idpartie': p['idpartie'], 'score': p['score'], 'etat': p['etat']}
            for p in parties_en_cours
        ]
    else:
        REQUEST_VARS.update(format_message("Aucune partie en cours pour ce joueur.", "alert-info"))

    if POST and 'bouton_creer' in POST:
        try:
            taille_grille = int(POST.get('n', 5))
            difficulte = POST.get('difficulte', 'Facile')
            REQUEST_VARS['taille_grille'] = taille_grille
            REQUEST_VARS['difficulte'] = difficulte

            if not 2 <= taille_grille <= 10:
                raise ValueError("La taille de la grille doit être entre 2 et 10.")

            # Nombre de contraintes : 2n (bords de la grille)
            nb_contraintes = 2 * taille_grille
            if difficulte == "Facile":
                niveau_contraintes = ["facile"] * nb_contraintes
            elif difficulte == "Moyen":
                niveau_contraintes = ["facile"] * (nb_contraintes // 2) + ["difficile"] * (nb_contraintes // 2)
            elif difficulte == "Difficile":
                niveau_contraintes = ["difficile"] * nb_contraintes
            random.shuffle(niveau_contraintes)

            # Création de la partie avec grille et pioche
            id_partie = create_partie(SESSION['CONNEXION'], id_joueur, difficulte, taille_grille, niveau_contraintes)
            REQUEST_VARS.update(format_message(f"Partie {id_partie} créée avec succès.", "alert-success"))
            REQUEST_VARS['redirect'] = f"/jeu/{id_partie}"

        except Exception as e:
            REQUEST_VARS.update(format_message(f"Erreur lors de la création de la partie : {str(e)}", "alert-error"))

    if POST and 'idPartie' in POST:
        try:
            id_partie = int(POST['idPartie'])
            REQUEST_VARS['redirect'] = f"/jeu/{id_partie}"
        except Exception as e:
            REQUEST_VARS.update(format_message(f"Erreur lors de la reprise de la partie : {str(e)}", "alert-error"))

    if POST and 'bouton_generer_regles' in POST:
        filepath = mkstemp(suffix='.txt', dir=SESSION['DIR_HISTORIQUE'])[1]
        with open(filepath, 'w') as fp:
            fp.write("Règles de Lost Seas :\n")
            fp.write(f"- Grille de taille {REQUEST_VARS['taille_grille']}x{REQUEST_VARS['taille_grille']}\n")
            fp.write(f"- Difficulté : {REQUEST_VARS['difficulte']}\n")
            fp.write("- Respectez les contraintes de placement des tuiles\n")
            fp.write("- Score basé sur les tuiles correctement placées\n")
        if check_file_access(filepath):
            REQUEST_VARS['fichier_genere'] = basename(filepath)
        else:
            REQUEST_VARS.update(format_message("Erreur : le fichier des règles n'est pas disponible.", "alert-error"))