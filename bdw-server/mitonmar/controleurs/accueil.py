from model.model_pg import (
    get_joueur,
    count_instances,
    get_dernières_parties, 
    count_parties_en_cours,
    get_instances
)
from controleurs.includes import add_activity, add_message

add_activity(SESSION['HISTORIQUE'], "Accès à la page d'accueil")

# 1. Récupération de tous les joueurs
try:
    joueurs = get_instances(SESSION['CONNEXION'], 'joueur')
    REQUEST_VARS['joueurs'] = joueurs if joueurs else []
except Exception as e:
    add_message("danger", f"Erreur chargement joueurs: {str(e)}")
    REQUEST_VARS['joueurs'] = []

# 2. Gestion du joueur courant
current_id = None

if GET and 'idjoueur' in GET and GET['idjoueur'].isdigit():
    current_id = int(GET['idjoueur'])
    SESSION['current_id'] = current_id
elif 'current_id' in SESSION:
    current_id = SESSION['current_id']
elif REQUEST_VARS['joueurs']:
    current_id = REQUEST_VARS['joueurs'][0]['idjoueur']  # Premier joueur par défaut

# 3. Récupération données du joueur
try:
    if current_id:
        joueur_data = get_joueur(SESSION['CONNEXION'], current_id)
        REQUEST_VARS['joueur'] = joueur_data if joueur_data else {
            'idjoueur': None,
            'nom': 'Inconnu',
            'prenom': '',
            'pseudo': ''
        }
    else:
        REQUEST_VARS['joueur'] = {
            'idjoueur': None,
            'nom': 'Aucun',
            'prenom': 'joueur',
            'pseudo': ''
        }
except Exception as e:
    add_message("danger", f"Erreur chargement joueur: {str(e)}")
    REQUEST_VARS['joueur'] = {
        'idjoueur': None,
        'nom': 'Erreur',
        'prenom': '',
        'pseudo': ''
    }

# 4. Récupération des statistiques
try:
    # Statistiques de base
    REQUEST_VARS['nb_joueurs'] = count_instances(SESSION['CONNEXION'], 'joueur')[0]['nb']
    REQUEST_VARS['nb_parties'] = count_instances(SESSION['CONNEXION'], 'partie')[0]['nb']
    REQUEST_VARS['nb_parties_en_cours'] = count_parties_en_cours(SESSION['CONNEXION']) or 0
    REQUEST_VARS['dernieres_parties'] = get_dernières_parties(SESSION['CONNEXION']) or []
except Exception as e:
    add_message("danger", f"Erreur statistiques: {str(e)}")
    REQUEST_VARS.update({
        'nb_joueurs': 0,
        'nb_parties': 0,
        'nb_parties_en_cours': 0,
        'dernieres_parties': []
    })