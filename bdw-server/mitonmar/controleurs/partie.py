from model.model_pg import execute_select_query, execute_insert_query

def c_parties(GET, POST, SESSION, REQUEST_VARS):
    if 'JOUEUR' not in SESSION:
        REQUEST_VARS['redirect'] = "/"
    else:
        id_joueur = SESSION['JOUEUR']['idJoueur']
        
        # Liste des parties en cours
        query = "SELECT idPartie, score, etat FROM Partie WHERE idJoueur = %s AND etat = 'En cours'"
        REQUEST_VARS['parties_en_cours'] = execute_select_query(SESSION['CONNEXION'], query, (id_joueur,))
        
        # Création d'une nouvelle partie
        if POST and 'bouton_creer' in POST:
            n = int(POST['n']) if 'n' in POST and POST['n'].isdigit() else 5
            difficulte = POST.get('difficulte', 'Facile')
            query = "INSERT INTO Partie (date_Debut, etat, score, idJoueur) VALUES (NOW(), 'En cours', 0, %s) RETURNING idPartie"
            id_partie = execute_insert_query(SESSION['CONNEXION'], query, (id_joueur,))[0]['idPartie']
            # Ici, il faudrait aussi créer la grille et la pioche (simplifié pour l'exemple)
            REQUEST_VARS['redirect'] = f"/jeu/{id_partie}"
        
        # Reprise d'une partie
        if POST and 'idPartie' in POST:
            id_partie = int(POST['idPartie'])
            REQUEST_VARS['redirect'] = f"/jeu/{id_partie}"

    return 'partie.html'