from model.model_pg import (
    get_instances,
    count_instances,
    get_avg_parties_par_joueur,
    get_joueur_max_score,
    get_joueur_min_score,
    get_joueurs_sans_contraintes,
    get_avg_score_par_difficulte
)
from controleurs.includes import add_activity, add_message

add_activity(SESSION['HISTORIQUE'], "Accès à la page des statistiques")

# Initialisation avec des valeurs par défaut
REQUEST_VARS.update({
    'avg_parties_par_joueur': 0,
    'joueur_max_score': None,
    'joueur_min_score': None,
    'joueurs_sans_contraintes': [],
    'avg_score_par_difficulte': []
})

try:
    # Nombre moyen de parties par joueur
    avg_parties = get_avg_parties_par_joueur(SESSION['CONNEXION'])
    REQUEST_VARS['avg_parties_par_joueur'] = float(avg_parties[0]['avg']) if avg_parties and 'avg' in avg_parties[0] else 0

    # Joueur avec le score maximum
    joueur_max = get_joueur_max_score(SESSION['CONNEXION'])
    REQUEST_VARS['joueur_max_score'] = joueur_max[0] if joueur_max else None

    # Joueur avec le score minimum
    joueur_min = get_joueur_min_score(SESSION['CONNEXION'])
    REQUEST_VARS['joueur_min_score'] = joueur_min[0] if joueur_min else None

    # Joueurs sans contraintes validées
    joueurs_sans_contraintes = get_joueurs_sans_contraintes(SESSION['CONNEXION'])
    REQUEST_VARS['joueurs_sans_contraintes'] = joueurs_sans_contraintes if joueurs_sans_contraintes else []

    # Score moyen par niveau de difficulté
    avg_score_difficulte = get_avg_score_par_difficulte(SESSION['CONNEXION'])
    REQUEST_VARS['avg_score_par_difficulte'] = avg_score_difficulte if avg_score_difficulte else []

except Exception as e:
    add_message(SESSION, "danger", f"Erreur lors du chargement des statistiques: {str(e)}")