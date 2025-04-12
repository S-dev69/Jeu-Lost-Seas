from model.model_pg import execute_select_query

def c_statistiques(GET, POST, SESSION, REQUEST_VARS):
    if 'JOUEUR' in SESSION:
        id_joueur = SESSION['JOUEUR']['idJoueur']
        
        # Nombre de parties jouées par le joueur
        query = "SELECT COUNT(*) AS nb_parties FROM Partie WHERE idJoueur = %s"
        REQUEST_VARS['avg_parties_joueur'] = execute_select_query(SESSION['CONNEXION'], query, (id_joueur,))[0]['nb_parties']
        
        # Score maximum du joueur
        query = "SELECT MAX(score) AS max_score FROM Partie WHERE idJoueur = %s"
        result = execute_select_query(SESSION['CONNEXION'], query, (id_joueur,))
        REQUEST_VARS['max_score_joueur'] = result[0]['max_score'] if result[0]['max_score'] else 0
        
        # Score minimum du joueur
        query = "SELECT MIN(score) AS min_score FROM Partie WHERE idJoueur = %s"
        result = execute_select_query(SESSION['CONNEXION'], query, (id_joueur,))
        REQUEST_VARS['min_score_joueur'] = result[0]['min_score'] if result[0]['min_score'] else 0
        
        # Parties sans contraintes validées (simplifié ici)
        # Note : Cela nécessite une logique supplémentaire avec les contraintes, à implémenter selon votre modèle
        REQUEST_VARS['joueurs_sans_contraintes'] = []  # À compléter si nécessaire
        
        # Score moyen par difficulté pour le joueur
        query = """
        SELECT c.niveau, AVG(p.score) AS avg_score
        FROM Partie p
        JOIN Joueur j ON p.idJoueur = j.idJoueur
        JOIN Classement c ON j.idCl = c.idCl
        WHERE p.idJoueur = %s
        GROUP BY c.niveau
        """
        REQUEST_VARS['avg_score_par_difficulte'] = execute_select_query(SESSION['CONNEXION'], query, (id_joueur,))
    else:
        REQUEST_VARS['avg_parties_joueur'] = 0
        REQUEST_VARS['max_score_joueur'] = 0
        REQUEST_VARS['min_score_joueur'] = 0
        REQUEST_VARS['joueurs_sans_contraintes'] = []
        REQUEST_VARS['avg_score_par_difficulte'] = []

    return 'statistiques.html'