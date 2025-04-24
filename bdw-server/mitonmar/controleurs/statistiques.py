from model.model_pg import (
    get_avg_parties_per_joueur,
    get_joueur_with_max_score,
    get_joueur_with_min_score,
    get_parties_without_contraintes,  # Note : cette fonction retourne maintenant un entier
    get_avg_score_by_difficulty
)
from controleurs.includes import add_activity, add_message, get_current_joueur

print("[DEBUG] Début exécution statistiques.py")

# Enregistrer l'accès à la page
add_activity(SESSION['HISTORIQUE'], "Accès à la page des statistiques")

# Initialiser les variables de rendu
REQUEST_VARS['avg_parties_joueur'] = 0
REQUEST_VARS['max_score_joueur'] = {'pseudo': 'Aucun', 'score': 0}
REQUEST_VARS['min_score_joueur'] = {'pseudo': 'Aucun', 'score': 0}
REQUEST_VARS['nb_parties_sans_contraintes'] = 0  # Nouvelle clé pour le nombre
REQUEST_VARS['avg_score_par_difficulte'] = []
REQUEST_VARS['error_message'] = None

# 1. Récupérer le joueur connecté
current_joueur = get_current_joueur(SESSION)
if not current_joueur:
    add_message(SESSION, "danger", "Utilisateur non connecté.")
    print("[DEBUG] Aucun joueur connecté.")
else:
    id_joueur = current_joueur.get('idjoueur')
    print("[DEBUG] Joueur connecté:", id_joueur)

    # 2. Calculer les statistiques
    # 2.1. Nombre moyen de parties par joueur
    try:
        result = get_avg_parties_per_joueur(SESSION['CONNEXION'])
        REQUEST_VARS['avg_parties_joueur'] = round(result[0]['avg_parties'], 2) if result and result[0]['avg_parties'] else 0
        print("[DEBUG] Moyenne parties:", REQUEST_VARS['avg_parties_joueur'])
    except Exception as e:
        add_message(SESSION, "danger", f"Erreur calcul moyenne parties : {str(e)}")
        REQUEST_VARS['error_message'] = f"Erreur calcul moyenne parties : {str(e)}"
        print("[DEBUG] Erreur moyenne parties:", str(e))

    # 2.2. Joueur avec le score maximum
    try:
        result = get_joueur_with_max_score(SESSION['CONNEXION'])
        REQUEST_VARS['max_score_joueur'] = result[0] if result else {'pseudo': 'Aucun', 'score': 0}
        print("[DEBUG] Score max:", REQUEST_VARS['max_score_joueur'])
    except Exception as e:
        add_message(SESSION, "danger", f"Erreur score max : {str(e)}")
        REQUEST_VARS['error_message'] = f"Erreur score max : {str(e)}"
        print("[DEBUG] Erreur score max:", str(e))

    # 2.3. Joueur avec le score minimum
    try:
        result = get_joueur_with_min_score(SESSION['CONNEXION'])
        REQUEST_VARS['min_score_joueur'] = result[0] if result else {'pseudo': 'Aucun', 'score': 0}
        print("[DEBUG] Score min:", REQUEST_VARS['min_score_joueur'])
    except Exception as e:
        add_message(SESSION, "danger", f"Erreur score min : {str(e)}")
        REQUEST_VARS['error_message'] = f"Erreur score min : {str(e)}"
        print("[DEBUG] Erreur score min:", str(e))

    # 2.4. Nombre de parties sans contraintes validées
    try:
        result = get_parties_without_contraintes(SESSION['CONNEXION'])
        REQUEST_VARS['nb_parties_sans_contraintes'] = result  # Stocke le nombre directement
        print("[DEBUG] Nombre de parties sans contraintes:", REQUEST_VARS['nb_parties_sans_contraintes'])
    except Exception as e:
        add_message(SESSION, "danger", f"Erreur nombre de parties sans contraintes : {str(e)}")
        REQUEST_VARS['error_message'] = f"Erreur nombre de parties sans contraintes : {str(e)}"
        print("[DEBUG] Erreur nombre de parties sans contraintes:", str(e))

    # 2.5. Score moyen par difficulté
    try:
        result = get_avg_score_by_difficulty(SESSION['CONNEXION'])
        REQUEST_VARS['avg_score_par_difficulte'] = result if result else []
        print("[DEBUG] Score par difficulté:", REQUEST_VARS['avg_score_par_difficulte'])
    except Exception as e:
        add_message(SESSION, "danger", f"Erreur score difficulté : {str(e)}")
        REQUEST_VARS['error_message'] = f"Erreur score difficulté : {str(e)}"
        print("[DEBUG] Erreur score difficulté:", str(e))

print("[DEBUG] Fin exécution statistiques.py")