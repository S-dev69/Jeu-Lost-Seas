from model.model_pg import get_grille_by_partie, get_pioche_by_partie, placer_tuile, arreter_partie, cloturer_partie, get_classement, execute_select_query
from controleurs.includes import add_activity, format_message, get_static_path

# Historique
try:
    id_partie = int(REQUEST.get('id_partie', 0))
    add_activity(SESSION['HISTORIQUE'], f"accès à la page de jeu pour la partie {id_partie}")
except (ValueError, NameError):
    add_activity(SESSION['HISTORIQUE'], "accès à la page de jeu pour une partie inconnue")
    id_partie = 0

# Initialisation des variables pour le template
REQUEST_VARS = {
    'id_partie': id_partie,
    'grille': None,
    'pioche': None,
    'score': 0,
    'classement': None,
    'fin_partie': False,
    'redirect': None,
    'tuiles_pioche': []
}

# Vérification du joueur courant
if 'JOUEUR' not in SESSION or not SESSION['JOUEUR']:
    REQUEST_VARS.update(format_message("Aucun joueur sélectionné. Redirection vers la page d'accueil.", "alert-error"))
    REQUEST_VARS['redirect'] = "/"
else:
    id_joueur = SESSION['JOUEUR']['idjoueur']

    # Vérification de l'état de la partie
    query_etat = "SELECT etat FROM Partie WHERE idPartie = %s AND idJoueur = %s"
    etat_partie = execute_select_query(SESSION['CONNEXION'], query_etat, (id_partie, id_joueur))
    if not etat_partie or etat_partie[0]['etat'] not in ['En cours', 'Arrêtée']:
        REQUEST_VARS.update(format_message("Partie invalide ou terminée.", "alert-error"))
        REQUEST_VARS['redirect'] = "/parties"
    else:
        # Récupération de la grille et de la pioche
        grille = get_grille_by_partie(SESSION['CONNEXION'], id_partie)
        pioche_data = get_pioche_by_partie(SESSION['CONNEXION'], id_partie)
        REQUEST_VARS['tuiles_pioche'] = [
            {'id': t['id'], 'nb': t['nb'], 'image': get_static_path(f"tuile_{t['id']}.png")}
            for t in pioche_data if t['nb'] > 0
        ]
        REQUEST_VARS['pioche'] = len(REQUEST_VARS['tuiles_pioche'])  # Nombre de tuiles disponibles

        if grille:
            # Calcul de la taille de la grille
            taille = max(max(g['num_ligne'], g['num_colonne']) for g in grille) + 1
            grille_2d = [[' ' for _ in range(taille)] for _ in range(taille)]
            contraintes_lignes = [None] * taille
            contraintes_colonnes = [None] * taille

            # Remplissage de la grille et des contraintes
            for cell in grille:
                i, j = cell['num_ligne'], cell['num_colonne']
                if cell['idc']:
                    if i == 0 or i == taille - 1:
                        contraintes_colonnes[j] = {'id': cell['idc'], 'valide': None, 'image': get_static_path(f"contrainte_{cell['idc']}.png")}
                    if j == 0 or j == taille - 1:
                        contraintes_lignes[i] = {'id': cell['idc'], 'valide': None, 'image': get_static_path(f"contrainte_{cell['idc']}.png")}
                    if 0 < i < taille - 1 and 0 < j < taille - 1:
                        grille_2d[i][j] = get_static_path(f"tuile_{cell['idc']}.png")

            REQUEST_VARS['grille'] = grille_2d
            REQUEST_VARS['taille'] = taille
            REQUEST_VARS['contraintes_lignes'] = contraintes_lignes
            REQUEST_VARS['contraintes_colonnes'] = contraintes_colonnes

        # Gestion du placement d'une tuile
        if POST and 'bouton_placer' in POST:
            try:
                ligne = int(POST.get('ligne', -1))
                colonne = int(POST.get('colonne', -1))
                index_tuile = int(POST.get('index_tuile', -1))

                if not (0 < ligne < taille - 1 and 0 < colonne < taille - 1):
                    raise ValueError("Coordonnées hors de la grille jouable.")
                if index_tuile not in [t['id'] for t in REQUEST_VARS['tuiles_pioche']]:
                    raise ValueError("Index de tuile invalide.")
                if grille_2d[ligne][colonne] != ' ':
                    raise ValueError("Cellule déjà occupée.")

                placer_tuile(SESSION['CONNEXION'], id_partie, ligne, colonne, index_tuile)
                REQUEST_VARS['tuiles_pioche'] = [t for t in REQUEST_VARS['tuiles_pioche'] if t['id'] != index_tuile]
                REQUEST_VARS['pioche'] -= 1
                grille_2d[ligne][colonne] = get_static_path(f"tuile_{index_tuile}.png")
                REQUEST_VARS.update(format_message("Tuile placée avec succès.", "alert-success"))

                # Vérification de la fin de partie
                if all(grille_2d[i][j] != ' ' for i in range(1, taille - 1) for j in range(1, taille - 1)):
                    score, validations = cloturer_partie(SESSION['CONNEXION'], id_partie, grille_2d, contraintes_lignes, contraintes_colonnes)
                    REQUEST_VARS['score'] = score
                    REQUEST_VARS['fin_partie'] = True
                    REQUEST_VARS['contraintes_lignes'] = validations['lignes']
                    REQUEST_VARS['contraintes_colonnes'] = validations['colonnes']
                    classement = get_classement(SESSION['CONNEXION'], taille, 'Facile')  # À ajuster selon la difficulté réelle
                    REQUEST_VARS['classement'] = classement

            except Exception as e:
                REQUEST_VARS.update(format_message(f"Erreur lors du placement : {str(e)}", "alert-error"))

        # Arrêt temporaire de la partie
        if POST and 'bouton_arreter' in POST:
            arreter_partie(SESSION['CONNEXION'], id_partie)
            REQUEST_VARS.update(format_message("Partie arrêtée temporairement.", "alert-info"))
            REQUEST_VARS['redirect'] = "/"