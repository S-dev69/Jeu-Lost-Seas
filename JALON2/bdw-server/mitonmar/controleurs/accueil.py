from model.model_pg import get_joueur, count_instances, get_dernières_parties, count_parties_en_cours
from controleurs.includes import add_activity

add_activity(SESSION['HISTORIQUE'], "affichage des données")

# Valeur par défaut pour current_id (premier joueur ou None)
current_id = SESSION.get('current_id', 1)  # Exemple : joueur ID 1 par défaut

# Si un joueur est sélectionné via GET
if GET and 'idjoueur' in GET:
    current_id = GET['idjoueur']
    SESSION['current_id'] = current_id  # Sauvegarde dans la session

# Récupération des données avec gestion des cas None
joueur_data = get_joueur(SESSION['CONNEXION'], current_id)
REQUEST_VARS['joueur'] = joueur_data if joueur_data else {}

nb_joueurs_data = count_instances(SESSION['CONNEXION'], 'joueur')
REQUEST_VARS['nb_joueurs'] = nb_joueurs_data[0]['nb'] if nb_joueurs_data else 0

nb_parties_data = count_instances(SESSION['CONNEXION'], 'partie')
REQUEST_VARS['nb_parties'] = nb_parties_data[0]['nb'] if nb_parties_data else 0

REQUEST_VARS['nb_parties_en_cours'] = count_parties_en_cours(SESSION['CONNEXION'])
REQUEST_VARS['dernieres_parties'] = get_dernières_parties(SESSION['CONNEXION']) or []