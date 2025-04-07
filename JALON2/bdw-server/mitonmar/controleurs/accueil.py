from model.model_pg import get_instances, get_recipe, get_steps_recipe , get_instances_sorted
from controleurs.includes import add_activity
from operator import itemgetter, attrgetter
add_activity(SESSION['HISTORIQUE'], "affichage des données")

if GET and 'idjoueur' in GET: # Cas affichage des détails d'un joueur
    current_id = GET['id_joueur'][0] # récupération de l'identifiant de joueur à afficher
    REQUEST_VARS['joueur'] = get_joueur(SESSION['CONNEXION'], current_id)[0]
    print(REQUEST_VARS['joueur'])
