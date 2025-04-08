from model.model_pg import (
    get_all_classements,
    get_classement_details,
    get_joueurs_by_classement
)
from controleurs.includes import add_activity, add_message

add_activity(SESSION['HISTORIQUE'], "Consultation des classements")

# Récupérer tous les classements
REQUEST_VARS['classements'] = get_all_classements(SESSION['CONNEXION'])

# Gérer la sélection du classement
selected_id = None
if GET and 'idCl' in GET and GET['idCl'].isdigit():
    selected_id = int(GET['idCl'])
    SESSION['selected_classement'] = selected_id
elif 'selected_classement' in SESSION:
    selected_id = SESSION['selected_classement']

# Récupérer les détails si un classement est sélectionné
if selected_id:
    REQUEST_VARS['classement_selected'] = get_classement_details(SESSION['CONNEXION'], selected_id)
    
    # Récupérer les joueurs avec leur rang
    joueurs = get_joueurs_by_classement(SESSION['CONNEXION'], selected_id)
    for index, joueur in enumerate(joueurs, 1):
        joueur['rang'] = index
    REQUEST_VARS['joueurs_classement'] = joueurs
else:
    REQUEST_VARS['classement_selected'] = None
    REQUEST_VARS['joueurs_classement'] = []