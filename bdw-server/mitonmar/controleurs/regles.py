from model.model_pg import get_grid_size, get_random_tiles
from controleurs.includes import add_activity, format_message, check_file_access, get_static_path
from tempfile import mkstemp
from os.path import basename

# Ajouter l'activité à l'historique
add_activity(SESSION['HISTORIQUE'], "affichage des règles du jeu")

# Récupération de la taille de la grille (par défaut idGrille = 1)
taille_grille = get_grid_size(SESSION['CONNEXION'], 1)
if taille_grille:
    REQUEST_VARS['taille_grille'] = taille_grille
else:
    REQUEST_VARS['taille_grille'] = 5  # Valeur par défaut si erreur
    REQUEST_VARS.update(format_message("Erreur lors de la récupération de la taille de la grille.", "alert-error"))

# Récupération aléatoire d'une tuile de jeu et d'une tuile de contrainte
random_tiles = get_random_tiles(SESSION['CONNEXION'])
if random_tiles:
    REQUEST_VARS['tile1'] = get_static_path(random_tiles['tj'])  # Tuile de jeu
    REQUEST_VARS['tile2'] = get_static_path(random_tiles['tc'])  # Tuile de contrainte
else:
    REQUEST_VARS['tile1'] = get_static_path('tj01.png')  # Tuile de jeu par défaut
    REQUEST_VARS['tile2'] = get_static_path('tc101.png')  # Tuile de contrainte par défaut
    REQUEST_VARS.update(format_message("Erreur lors de la récupération des tuiles aléatoires.", "alert-error"))

# Log pour vérifier les chemins générés
print("tile1 path (jeu):", REQUEST_VARS['tile1'])
print("tile2 path (contrainte):", REQUEST_VARS['tile2'])

# Gestion de la génération d'un fichier temporaire si demandé
if POST and 'bouton_generer' in POST:
    filepath = mkstemp(suffix='.txt', dir=SESSION['DIR_HISTORIQUE'])[1]
    with open(filepath, 'w') as fp:
        fp.write("Règles de Lost Seas :\n")
        fp.write(f"- Grille de taille {taille_grille}x{taille_grille}\n")
        fp.write(f"- Exemple de tuile de jeu : {REQUEST_VARS['tile1']}\n")
        fp.write(f"- Exemple de tuile de contrainte : {REQUEST_VARS['tile2']}\n")
        fp.write("- Respectez les contraintes de placement des tuiles\n")
        fp.write("- Score basé sur les tuiles correctement placées\n")
    if check_file_access(filepath):
        REQUEST_VARS['fichier_genere'] = basename(filepath)
    else:
        REQUEST_VARS.update(format_message("Erreur : le fichier des règles n'est pas disponible.", "alert-error"))