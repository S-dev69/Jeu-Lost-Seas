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
    add_message(SESSION, "danger", f"Erreur chargement joueurs: {str(e)}")
    REQUEST_VARS['joueurs'] = []

# 2. Gestion du joueur courant
current_id = None

if GET and 'idjoueur' in GET and GET['idjoueur'].isdigit():
    current_id = int(GET['idjoueur'])
    SESSION['current_id'] = current_id
elif 'current_id' in SESSION:
    current_id = SESSION['current_id']
elif REQUEST_VARS['joueurs']:
    # Utilisation de .get() pour éviter KeyError, avec une clé par défaut
    current_id = REQUEST_VARS['joueurs'][0].get('idJoueur') or REQUEST_VARS['joueurs'][0].get('idjoueur')
    if current_id is None:
        add_message(SESSION, "danger", "Aucun identifiant valide trouvé pour le premier joueur.")

# 3. Récupération données du joueur
try:
    if current_id:
        joueur_data = get_joueur(SESSION['CONNEXION'], current_id)
        REQUEST_VARS['joueur'] = joueur_data if joueur_data else {
            'idJoueur': None,
            'nom': 'Inconnu',
            'prenom': '',
            'pseudo': ''
        }
        SESSION['JOUEUR'] = REQUEST_VARS['joueur']  # Mise à jour de SESSION['JOUEUR'] pour parties.py
    else:
        REQUEST_VARS['joueur'] = {
            'idJoueur': None,
            'nom': 'Aucun',
            'prenom': 'joueur',
            'pseudo': ''
        }
        SESSION['JOUEUR'] = None
except Exception as e:
    add_message(SESSION, "danger", f"Erreur chargement joueur: {str(e)}")
    REQUEST_VARS['joueur'] = {
        'idJoueur': None,
        'nom': 'Erreur',
        'prenom': '',
        'pseudo': ''
    }
    SESSION['JOUEUR'] = None

# 4. Récupération des statistiques
try:
    REQUEST_VARS['nb_joueurs'] = count_instances(SESSION['CONNEXION'], 'joueur')[0]['nb']
    REQUEST_VARS['nb_parties'] = count_instances(SESSION['CONNEXION'], 'partie')[0]['nb']
    REQUEST_VARS['nb_parties_en_cours'] = count_parties_en_cours(SESSION['CONNEXION']) or 0
    REQUEST_VARS['dernieres_parties'] = get_dernières_parties(SESSION['CONNEXION']) or []
except Exception as e:
    add_message(SESSION, "danger", f"Erreur statistiques: {str(e)}")
    REQUEST_VARS.update({
        'nb_joueurs': 0,
        'nb_parties': 0,
        'nb_parties_en_cours': 0,
        'dernieres_parties': []
    })