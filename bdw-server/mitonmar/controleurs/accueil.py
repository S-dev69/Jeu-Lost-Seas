from model.model_pg import (
    get_joueur,
    count_instances,
    get_dernières_parties, 
    count_parties_en_cours,
    get_instances
)
from controleurs.includes import add_activity, add_message, set_current_joueur, get_current_joueur

print("[DEBUG] Début exécution accueil.py (version corrigée 3)")
print("[DEBUG] GET brut:", GET)
print("[DEBUG] SESSION initiale:", SESSION)

add_activity(SESSION['HISTORIQUE'], "Accès à la page d'accueil")

# 1. Récupération de tous les joueurs
try:
    joueurs = get_instances(SESSION['CONNEXION'], 'joueur')
    REQUEST_VARS['joueurs'] = joueurs if joueurs else []
    print("[DEBUG] Joueurs récupérés:", joueurs)
except Exception as e:
    add_message(SESSION, "danger", f"Erreur chargement joueurs: {str(e)}")
    REQUEST_VARS['joueurs'] = []
    print("[DEBUG] Erreur joueurs:", str(e))

# 2. Gestion du joueur courant
REQUEST_VARS['selection_message'] = None
REQUEST_VARS['error_message'] = None
print("[DEBUG] SESSION['JOUEUR'] initial:", SESSION.get('JOUEUR'))

if 'idjoueur' in GET:
    # Gérer le cas où GET['idjoueur'] est une liste
    idjoueur = GET['idjoueur'][0] if isinstance(GET['idjoueur'], list) else GET['idjoueur']
    print("[DEBUG] idjoueur reçu:", idjoueur)
    if idjoueur and idjoueur.isdigit():
        try:
            joueur_data = get_joueur(SESSION['CONNEXION'], int(idjoueur))
            print("[DEBUG] Données joueur récupérées:", joueur_data)
            if joueur_data:
                set_current_joueur(SESSION, joueur_data)
                REQUEST_VARS['selection_message'] = f"Le joueur sélectionné est {joueur_data['prenom']} {joueur_data['nom']} ({joueur_data['pseudo']})."
                print("[DEBUG] Message de sélection défini:", REQUEST_VARS['selection_message'])
            else:
                add_message(SESSION, "danger", "Joueur non trouvé.")
                REQUEST_VARS['error_message'] = "Joueur non trouvé."
                print("[DEBUG] Joueur non trouvé pour id:", idjoueur)
        except Exception as e:
            add_message(SESSION, "danger", f"Erreur lors de la sélection: {str(e)}")
            REQUEST_VARS['error_message'] = f"Erreur lors de la sélection: {str(e)}"
            print("[DEBUG] Erreur sélection:", str(e))
    else:
        REQUEST_VARS['error_message'] = "Veuillez sélectionner un joueur valide."
        print("[DEBUG] idjoueur vide ou invalide:", idjoueur)

# 3. Récupération données du joueur
try:
    joueur_data = get_current_joueur(SESSION)
    print("[DEBUG] Joueur courant récupéré:", joueur_data)
    REQUEST_VARS['joueur'] = joueur_data if joueur_data else {
        'idJoueur': None,
        'nom': 'Aucun',
        'prenom': 'joueur',
        'pseudo': ''
    }
    print("[DEBUG] REQUEST_VARS['joueur']:", REQUEST_VARS['joueur'])
except Exception as e:
    add_message(SESSION, "danger", f"Erreur chargement joueur: {str(e)}")
    REQUEST_VARS['joueur'] = {
        'idJoueur': None,
        'nom': 'Erreur',
        'prenom': '',
        'pseudo': ''
    }
    print("[DEBUG] Erreur joueur:", str(e))

# 4. Récupération des statistiques
try:
    REQUEST_VARS['nb_joueurs'] = count_instances(SESSION['CONNEXION'], 'joueur')
    REQUEST_VARS['nb_parties'] = count_instances(SESSION['CONNEXION'], 'partie')
    REQUEST_VARS['nb_parties_en_cours'] = count_parties_en_cours(SESSION['CONNEXION']) or 0
    REQUEST_VARS['dernieres_parties'] = get_dernières_parties(SESSION['CONNEXION']) or []
    print("[DEBUG] Stats:", REQUEST_VARS['nb_joueurs'], REQUEST_VARS['nb_parties'], REQUEST_VARS['nb_parties_en_cours'])
except Exception as e:
    add_message(SESSION, "danger", f"Erreur statistiques: {str(e)}")
    REQUEST_VARS.update({
        'nb_joueurs': 0,
        'nb_parties': 0,
        'nb_parties_en_cours': 0,
        'dernieres_parties': []
    })
    print("[DEBUG] Erreur stats:", str(e))

print("[DEBUG] Fin exécution accueil.py (version corrigée 3)")