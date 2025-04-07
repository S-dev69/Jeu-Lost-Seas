from model.model_pg import get_grid_size, get_tile_filenames
from controleurs.includes import add_activity, format_message, check_file_access
from tempfile import mkstemp
from os.path import basename

add_activity(SESSION['HISTORIQUE'], "affichage des règles du jeu")

# Récupération de la taille de la grille (par défaut idGrille = 1)
taille_grille = get_grid_size(SESSION['CONNEXION'], 1)
if taille_grille:
    REQUEST_VARS['taille_grille'] = taille_grille
else:
    REQUEST_VARS['taille_grille'] = 5  # Valeur par défaut si erreur
    REQUEST_VARS.update(format_message("Erreur lors de la récupération de la taille de la grille.", "alert-error"))

# Récupération des noms de fichiers tj01.png et tc101.png
tile_filenames = get_tile_filenames(SESSION['CONNEXION'], ['tj01.png', 'tc101.png'])
if tile_filenames:
    REQUEST_VARS['tile1'] = tile_filenames.get('tj01.png', 'tj01.png')
    REQUEST_VARS['tile2'] = tile_filenames.get('tc101.png', 'tc101.png')
else:
    REQUEST_VARS['tile1'] = 'tj01.png'
    REQUEST_VARS['tile2'] = 'tc101.png'
    REQUEST_VARS.update(format_message("Erreur lors de la récupération des noms de fichiers des tuiles.", "alert-error"))

# Gestion de la génération d'un fichier temporaire si demandé
if POST and 'bouton_generer' in POST:
    filepath = mkstemp(suffix='.txt', dir=SESSION['DIR_HISTORIQUE'])[1]
    with open(filepath, 'w') as fp:
        fp.write("Règles de Lost Seas :\n")
        fp.write(f"- Grille de taille {taille_grille}x{taille_grille}\n")
        fp.write(f"- Tuile 1 : {REQUEST_VARS['tile1']}\n")
        fp.write(f"- Tuile 2 : {REQUEST_VARS['tile2']}\n")
        fp.write("- Respectez les contraintes de placement des tuiles\n")
    if check_file_access(filepath):
        REQUEST_VARS['fichier_genere'] = basename(filepath)
    else:
        REQUEST_VARS.update(format_message("Erreur : le fichier des règles n'est pas disponible.", "alert-error"))