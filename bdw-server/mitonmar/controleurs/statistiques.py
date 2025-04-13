from model.model_pg import execute_select_query
import logging

logging.basicConfig(level=logging.DEBUG)
logger = logging.getLogger(__name__)

def c_statistiques(GET, POST, SESSION, REQUEST_VARS):
    logger.debug("Entrée dans c_statistiques")
    logger.debug(f"SESSION: {SESSION}")

    # Initialiser toutes les variables
    REQUEST_VARS['avg_parties_joueur'] = 0
    REQUEST_VARS['max_score_joueur'] = {'pseudo': 'Aucun', 'score': 0}
    REQUEST_VARS['min_score_joueur'] = {'pseudo': 'Aucun', 'score': 0}
    REQUEST_VARS['joueurs_sans_contraintes'] = []
    REQUEST_VARS['avg_score_par_difficulte'] = []

    # Vérifier la connexion
    if 'CONNEXION' not in SESSION or not SESSION['CONNEXION']:
        logger.error("Connexion à la base absente")
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': 'Erreur : connexion à la base de données absente.'}
        return 'statistiques.html'

    # 1. Nombre moyen de parties par joueur
    try:
        query = """
            SELECT COALESCE(AVG(nb_parties)::float, 0) AS avg_parties
            FROM (SELECT idJoueur, COUNT(*) AS nb_parties
                  FROM Partie
                  GROUP BY idJoueur) sub
        """
        result = execute_select_query(SESSION['CONNEXION'], query)
        REQUEST_VARS['avg_parties_joueur'] = round(result[0]['avg_parties'], 2) if result and result[0]['avg_parties'] else 0
        logger.debug(f"Moyenne parties: {REQUEST_VARS['avg_parties_joueur']}")
    except Exception as e:
        logger.error(f"Erreur moyenne parties : {str(e)}")
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': f"Erreur calcul moyenne parties : {str(e)}"}

    # 2. Joueur avec le score maximum
    try:
        query = """
            SELECT j.pseudo, COALESCE(p.score, 0) AS score
            FROM Partie p
            JOIN Joueur j ON p.idJoueur = j.idJoueur
            ORDER BY p.score DESC
            LIMIT 1
        """
        result = execute_select_query(SESSION['CONNEXION'], query)
        REQUEST_VARS['max_score_joueur'] = result[0] if result else {'pseudo': 'Aucun', 'score': 0}
        logger.debug(f"Score max: {REQUEST_VARS['max_score_joueur']}")
    except Exception as e:
        logger.error(f"Erreur score max : {str(e)}")
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': f"Erreur score max : {str(e)}"}

    # 3. Joueur avec le score minimum
    try:
        query = """
            SELECT j.pseudo, COALESCE(p.score, 0) AS score
            FROM Partie p
            JOIN Joueur j ON p.idJoueur = j.idJoueur
            ORDER BY p.score ASC
            LIMIT 1
        """
        result = execute_select_query(SESSION['CONNEXION'], query)
        REQUEST_VARS['min_score_joueur'] = result[0] if result else {'pseudo': 'Aucun', 'score': 0}
        logger.debug(f"Score min: {REQUEST_VARS['min_score_joueur']}")
    except Exception as e:
        logger.error(f"Erreur score min : {str(e)}")
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': f"Erreur score min : {str(e)}"}

    # 4. Parties sans contraintes validées
    try:
        query = """
            SELECT j.pseudo, p.idPartie
            FROM Partie p
            JOIN Joueur j ON p.idJoueur = j.idJoueur
            WHERE p.score = 0
        """
        result = execute_select_query(SESSION['CONNEXION'], query)
        REQUEST_VARS['joueurs_sans_contraintes'] = result if result else []
        logger.debug(f"Parties sans contraintes: {REQUEST_VARS['joueurs_sans_contraintes']}")
    except Exception as e:
        logger.error(f"Erreur parties sans contraintes : {str(e)}")
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': f"Erreur parties sans contraintes : {str(e)}"}

    # 5. Score moyen par difficulté
    try:
        query = """
            SELECT CASE
                WHEN score <= 100 THEN 'Facile'
                WHEN score <= 200 THEN 'Moyen'
                ELSE 'Difficile'
            END AS niveau,
            COALESCE(AVG(score)::float, 0) AS avg_score
            FROM Partie
            WHERE score IS NOT NULL
            GROUP BY CASE
                WHEN score <= 100 THEN 'Facile'
                WHEN score <= 200 THEN 'Moyen'
                ELSE 'Difficile'
            END
        """
        result = execute_select_query(SESSION['CONNEXION'], query)
        REQUEST_VARS['avg_score_par_difficulte'] = result if result else []
        logger.debug(f"Score par difficulté: {REQUEST_VARS['avg_score_par_difficulte']}")
    except Exception as e:
        logger.error(f"Erreur score difficulté : {str(e)}")
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': f"Erreur score difficulté : {str(e)}"}

    logger.debug("Rendu de statistiques.html")
    return 'statistiques.html'