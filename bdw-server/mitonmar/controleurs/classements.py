from model.model_pg import execute_select_query

def c_classements(GET, POST, SESSION, REQUEST_VARS):
    # Liste des classements
    query = "SELECT idCl, nom, taille_grille_associee, niveau FROM Classement"
    REQUEST_VARS['classements'] = execute_select_query(SESSION['CONNEXION'], query)

    # Classement sélectionné
    if GET and 'idCl' in GET and GET['idCl'].isdigit():
        selected_id = int(GET['idCl'])
        REQUEST_VARS['classement_selected'] = execute_select_query(SESSION['CONNEXION'], 
            "SELECT * FROM Classement WHERE idCl = %s", (selected_id,))[0]
        
        # Joueurs du classement avec mise en évidence du joueur sélectionné
        query = """
        SELECT j.nom, j.prenom, j.pseudo, p.score, p.date_Debut AS date_fin,
               RANK() OVER (ORDER BY p.score DESC) AS rang,
               j.idJoueur
        FROM Partie p
        JOIN Joueur j ON p.idJoueur = j.idJoueur
        WHERE p.etat = 'Terminée' AND j.idCl = %s
        ORDER BY p.score DESC
        """
        joueurs = execute_select_query(SESSION['CONNEXION'], query, (selected_id,))
        if 'JOUEUR' in SESSION:
            for joueur in joueurs:
                if joueur['idJoueur'] == SESSION['JOUEUR']['idJoueur']:
                    joueur['is_current'] = True
        REQUEST_VARS['joueurs_classement'] = joueurs

    return 'classements.html'