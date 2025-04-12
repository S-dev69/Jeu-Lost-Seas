from model.model_pg import execute_select_query, execute_insert_query

def c_jeu(GET, POST, SESSION, REQUEST_VARS, id_partie):
    if 'JOUEUR' not in SESSION:
        REQUEST_VARS['redirect'] = "/"
    else:
        REQUEST_VARS['id_partie'] = id_partie
        
        # Récupérer la grille (simplifié ici)
        query = "SELECT taille_grille_associee FROM Classement WHERE idCl = (SELECT idCl FROM Joueur WHERE idJoueur = %s)"
        taille = execute_select_query(SESSION['CONNEXION'], query, (SESSION['JOUEUR']['idJoueur'],))[0]['taille_grille_associee']
        REQUEST_VARS['taille'] = taille
        REQUEST_VARS['grille'] = [[' ' for _ in range(taille)] for _ in range(taille)]  # À compléter avec les données réelles
        
        # Récupérer les contraintes (simplifié)
        REQUEST_VARS['contraintes_lignes'] = [None] * taille  # À compléter
        REQUEST_VARS['contraintes_colonnes'] = [None] * taille  # À compléter
        
        # Récupérer la pioche (simplifié)
        query = "SELECT COUNT(*) AS nb FROM A_Pioche WHERE idP = %s"
        pioche = execute_select_query(SESSION['CONNEXION'], query, (id_partie,))[0]['nb']
        REQUEST_VARS['pioche'] = pioche
        REQUEST_VARS['tuiles_pioche'] = [{'id': i, 'image': f'/static/tuile_{i}.png'} for i in range(1, pioche + 1)]  # À compléter
        
        # Score actuel (simplifié)
        query = "SELECT score FROM Partie WHERE idPartie = %s"
        REQUEST_VARS['score'] = execute_select_query(SESSION['CONNEXION'], query, (id_partie,))[0]['score']
        
        # Action de placement ou arrêt
        if POST and 'bouton_placer' in POST:
            # Logique de placement (à implémenter)
            pass
        if POST and 'bouton_arreter' in POST:
            query = "UPDATE Partie SET etat = 'Terminée' WHERE idPartie = %s"
            execute_insert_query(SESSION['CONNEXION'], query, (id_partie,))
            REQUEST_VARS['redirect'] = "/parties"

    return 'jeu.html'