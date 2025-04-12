import random
import psycopg2
from logzero import logger

# Fonctions génériques pour les requêtes SQL
import logging
logger = logging.getLogger(__name__)

# Fonctions utilitaires pour les requêtes SQL
def execute_select_query(connexion, query, params=None):
    with connexion.cursor() as cursor:
        cursor.execute(query, params or ())
        return [dict(zip([col[0] for col in cursor.description], row)) for row in cursor.fetchall()]

def execute_insert_query(connexion, query, params=None):
    with connexion.cursor() as cursor:
        cursor.execute(query, params or ())
        if "RETURNING" in query.upper():
            return cursor.fetchone()
        connexion.commit()

def execute_other_query(connexion, query, params=None):
    """
    Méthode générique pour exécuter une requête UPDATE ou DELETE.
    Args:
        connexion: Objet de connexion à la base de données (psycopg2.connection)
        query: Requête SQL à exécuter
        params: Paramètres pour la requête (optionnel)
    Returns:
        Nombre de lignes affectées ou None en cas d'erreur
    """
    try:
        with connexion.cursor() as cursor:
            cursor.execute(query, params)
            result = cursor.rowcount
            connexion.commit()
            return result
    except psycopg2.Error as e:
        logger.error(f"Erreur lors de l'exécution de la requête: {str(e)}")
        return None

# Fonctions pour la page d'accueil
'''def get_joueur(connexion, id_joueur):
    """Récupère un joueur spécifique par son idJoueur"""
    query = "SELECT idjoueur AS idJoueur, nom, prenom, pseudo FROM Joueur WHERE idjoueur = %s"
    result = execute_select_query(connexion, query, (id_joueur,))
    return result[0] if result else None'''
def get_joueur(connexion, id_joueur):
    query = "SELECT idjoueur AS idJoueur, nom, prenom, pseudo FROM Joueur WHERE idjoueur = %s"
    result = execute_select_query(connexion, query, (id_joueur,))
    print(f"[DEBUG MODEL] Résultat get_joueur pour id {id_joueur}: {result}")
    return result[0] if result else None

def get_instances(connexion, nom_table):
    """Retourne toutes les instances d'une table donnée"""
    if nom_table.lower() == 'joueur':
        query = "SELECT idjoueur AS idJoueur, nom, prenom, pseudo FROM joueur"
    else:
        query = f"SELECT * FROM {nom_table}"
    return execute_select_query(connexion, query)

def count_instances(connexion, nom_table):
    """Compte le nombre d'instances dans une table donnée"""
    query = f"SELECT COUNT(*) AS nb FROM {nom_table}"
    result = execute_select_query(connexion, query)
    return result[0]['nb'] if result else 0

'''def get_dernières_parties(connexion):
    """Récupère les 5 dernières parties terminées"""
    query = """
    SELECT p.idPartie, p.score, j.pseudo, p.n AS taille_grille, p.difficulte
    FROM Partie p
    JOIN Joueur j ON p.idJoueur = j.idJoueur
    WHERE p.etat = 'Terminée'
    ORDER BY p.idPartie DESC
    LIMIT 5
    """
    return execute_select_query(connexion, query)'''
def get_dernières_parties(connexion):
    """
    Récupère les 10 dernières parties terminées
    """
    query = """
        SELECT p.idPartie, p.score, j.pseudo, p.tailleGrille AS taille_grille, p.difficulte
        FROM Partie p
        JOIN Joueur j ON p.idJoueur = j.idJoueur
        WHERE p.terminee = TRUE
        ORDER BY p.idPartie DESC
        LIMIT 10
    """
    result = execute_select_query(connexion, query)
    print(f"[DEBUG MODEL] Résultat get_dernières_parties: {result}")
    return result

def count_parties_en_cours(connexion):
    """Compte les parties en cours"""
    query = "SELECT COUNT(*) AS nb FROM Partie WHERE etat = 'En cours'"
    result = execute_select_query(connexion, query)
    return result[0]['nb'] if result else 0

# Fonctions pour la page des règles
def get_grid_size(connexion, id_grille):
    """
    Récupère la taille maximale de la grille pour un idGrille donné.
    """
    query = """
    SELECT MAX(num_ligne) + 1 AS max_lignes, MAX(num_colonne) + 1 AS max_colonnes
    FROM Grille
    WHERE idGrille = %s
    """
    result = execute_select_query(connexion, query, (id_grille,))
    if result and result[0]['max_lignes'] and result[0]['max_colonnes']:
        return max(result[0]['max_lignes'], result[0]['max_colonnes'])
    logger.warning(f"Aucune grille trouvée pour idGrille={id_grille}")
    return None

def get_random_tiles(connexion):
    """
    Récupère aléatoirement une tuile de jeu et une tuile de contrainte.
    """
    query_tj = """
    SELECT fichierT
    FROM Tuile
    WHERE typeT = 'jeu'
    ORDER BY RANDOM()
    LIMIT 1
    """
    query_tc = """
    SELECT fichierT
    FROM Tuile
    WHERE typeT = 'contrainte'
    ORDER BY RANDOM()
    LIMIT 1
    """
    tj_result = execute_select_query(connexion, query_tj)
    tc_result = execute_select_query(connexion, query_tc)
    if tj_result and tc_result:
        return {'tj': tj_result[0]['fichiert'], 'tc': tc_result[0]['fichiert']}
    logger.warning(f"Aucune tuile trouvée: tj={tj_result}, tc={tc_result}")
    return None

# Fonctions pour la page des classements
def get_all_classements(connexion):
    """Récupère tous les classements disponibles"""
    query = """
    SELECT idCl, nom, taille_grille_associee, niveau
    FROM Classement
    ORDER BY nom
    """
    return execute_select_query(connexion, query)

def get_classement_details(connexion, id_classement):
    """Récupère les détails d'un classement spécifique"""
    query = """
    SELECT nom, taille_grille_associee, niveau, date_Creation, date_mise_a_jour
    FROM Classement
    WHERE idCl = %s
    """
    result = execute_select_query(connexion, query, (id_classement,))
    return result[0] if result else None

def get_joueurs_by_classement(connexion, id_classement):
    """Récupère les joueurs d'un classement avec leurs scores"""
    query = """
    SELECT j.nom, j.prenom, j.pseudo, p.score, p.date_fin
    FROM Partie p
    JOIN Joueur j ON p.idJoueur = j.idJoueur
    WHERE p.idClassement = %s
    ORDER BY p.score DESC, p.date_fin ASC
    """
    return execute_select_query(connexion, query, (id_classement,))

# Fonctions pour la page des statistiques
def get_avg_parties_par_joueur(connexion):
    """Calcule le nombre moyen de parties par joueur"""
    query = """
    SELECT COALESCE(AVG(nb_parties), 0) AS avg
    FROM (
        SELECT j.idJoueur, COUNT(p.idPartie) AS nb_parties
        FROM Joueur j
        LEFT JOIN Partie p ON j.idJoueur = p.idJoueur
        GROUP BY j.idJoueur
    ) AS parties_par_joueur
    """
    result = execute_select_query(connexion, query)
    return result if result else []

def get_joueur_max_score(connexion):
    """Récupère le joueur avec le score le plus élevé"""
    query = """
    SELECT j.idJoueur, j.nom, j.prenom, j.pseudo, MAX(p.score) AS max_score
    FROM Joueur j
    JOIN Partie p ON j.idJoueur = p.idJoueur
    GROUP BY j.idJoueur, j.nom, j.prenom, j.pseudo
    ORDER BY max_score DESC
    LIMIT 1
    """
    result = execute_select_query(connexion, query)
    return result if result else []

def get_joueur_min_score(connexion):
    """Récupère le joueur avec le score le plus bas"""
    query = """
    SELECT j.idJoueur, j.nom, j.prenom, j.pseudo, MIN(p.score) AS min_score
    FROM Joueur j
    JOIN Partie p ON j.idJoueur = p.idJoueur
    GROUP BY j.idJoueur, j.nom, j.prenom, j.pseudo
    ORDER BY min_score ASC
    LIMIT 1
    """
    result = execute_select_query(connexion, query)
    return result if result else []

def get_joueurs_sans_contraintes(connexion):
    """Récupère les joueurs et parties sans contraintes validées"""
    query = """
    SELECT j.idJoueur, j.nom, j.prenom, j.pseudo, p.idPartie, p.score
    FROM Joueur j
    JOIN Partie p ON j.idJoueur = p.idJoueur
    LEFT JOIN Contient ct ON ct.idGrille = p.idGrille 
        AND ct.num_ligne = p.num_ligne 
        AND ct.num_colonne = p.num_colonne
    LEFT JOIN A_Pour_Element ape ON ape.idT = ct.idT
    LEFT JOIN Concerne cc ON cc.idE = ape.idE
    WHERE p.etat = 'Terminée'
    GROUP BY j.idJoueur, j.nom, j.prenom, j.pseudo, p.idPartie, p.score
    HAVING COUNT(CASE WHEN cc.nb_instances_element > 0 THEN 1 END) = 0
    """
    return execute_select_query(connexion, query)

def get_avg_score_par_difficulte(connexion):
    """Calcule le score moyen par niveau de difficulté"""
    query = """
    SELECT p.difficulte AS niveau, COALESCE(AVG(p.score), 0) AS avg_score
    FROM Partie p
    WHERE p.etat = 'Terminée'
    GROUP BY p.difficulte
    ORDER BY p.difficulte
    """
    try:
        result = execute_select_query(connexion, query)
        return result if result else []
    except psycopg2.errors.UndefinedColumn as e:
        logger.error(f"Colonne introuvable dans la table Partie: {str(e)}")
        return []

# Partie
def get_parties_en_cours(connexion, id_joueur):
    query = """
        SELECT p.idPartie, p.score, p.etat
        FROM Partie p
        WHERE p.idJoueur = %s AND p.etat = 'En cours';
    """
    return execute_select_query(connexion, query, (id_joueur,))

def create_partie(connexion, id_joueur, difficulte, taille_grille, niveau_contraintes):
    with connexion.cursor() as cursor:
        # Insérer la partie
        date_debut = "2025-04-10"  # Date actuelle (à dynamiser si besoin)
        cursor.execute(
            "INSERT INTO Partie (date_Debut, etat, score, idJoueur, idGrille, num_ligne, num_colonne) "
            "VALUES (%s, 'En cours', 0, %s, 1, 0, 0) RETURNING idPartie",
            (date_debut, id_joueur)
        )
        id_partie = cursor.fetchone()[0]

        # Créer la grille (taille n x n)
        for i in range(taille_grille):
            for j in range(taille_grille):
                cursor.execute(
                    "INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (%s, %s, %s) "
                    "ON CONFLICT DO NOTHING",
                    (id_partie, i, j)
                )

        # Associer le joueur à la grille
        cursor.execute(
            "INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) "
            "VALUES (%s, %s, 0, 0) ON CONFLICT DO NOTHING",
            (id_joueur, id_partie)
        )

        # Ajouter les contraintes (2n)
        contraintes_disponibles = {
            "facile": [101, 102, 103],  # Exemples d'IDs de contraintes faciles
            "difficile": [104, 105, 106]  # Exemples d'IDs de contraintes difficiles
        }
        for idx, niveau in enumerate(niveau_contraintes):
            id_contrainte = random.choice(contraintes_disponibles[niveau])
            ligne = idx // taille_grille if idx < taille_grille else taille_grille - 1
            colonne = idx % taille_grille if idx < taille_grille else idx % taille_grille
            cursor.execute(
                "INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) "
                "VALUES (%s, %s, %s, %s) ON CONFLICT DO NOTHING",
                (id_contrainte, id_partie, ligne, colonne)
            )

        # Initialiser la pioche avec n cartes découvertes
        tuiles = list(range(1, 64))  # IDs des tuiles disponibles
        random.shuffle(tuiles)
        cursor.execute(
            "INSERT INTO Pioche (idP) VALUES (%s) ON CONFLICT DO NOTHING",
            (id_partie,)
        )
        for tuile_id in tuiles[:taille_grille]:  # n cartes découvertes
            cursor.execute(
                "INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (%s, %s, 1)",
                (id_partie, tuile_id)
            )
        for tuile_id in tuiles[taille_grille:]:  # Reste non découvert
            cursor.execute(
                "INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (%s, %s, 0)",
                (id_partie, tuile_id)
            )

        connexion.commit()
        return id_partie

def get_grille_by_partie(connexion, id_partie):
    query = """
    SELECT g.idGrille, g.num_ligne, g.num_colonne, c.idT AS idc
    FROM Grille g
    LEFT JOIN Contient c ON g.idGrille = c.idGrille 
        AND g.num_ligne = c.num_ligne 
        AND g.num_colonne = c.num_colonne
    WHERE g.idGrille = %s
    """
    result = execute_select_query(connexion, query, (id_partie,))
    if result:
        taille = max(max(r['num_ligne'], r['num_colonne']) for r in result) + 1
        for r in result:
            r['taille'] = taille
    return result

def get_pioche_by_partie(connexion, id_partie):
    query = """
    SELECT idT AS id, nb_tuiles_decouverte AS nb
    FROM A_Pioche
    WHERE idP = %s
    """
    result = execute_select_query(connexion, query, (id_partie,))
    return result if result else []

# Jeu
def placer_tuile(connexion, id_partie, ligne, colonne, index_tuile):
    try:
        # Vérifier si la tuile est disponible dans la pioche
        query_check = """
        SELECT nb_tuiles_decouverte
        FROM A_Pioche
        WHERE idP = %s AND idT = %s
        """
        result = execute_select_query(connexion, query_check, (id_partie, index_tuile))
        if not result or result[0]['nb_tuiles_decouverte'] <= 0:
            raise ValueError("Tuile non disponible dans la pioche.")

        # Placer la tuile sur la grille
        query = """
        INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne)
        VALUES (%s, %s, %s, %s)
        ON CONFLICT (idGrille, num_ligne, num_colonne) DO UPDATE SET idT = %s
        """
        execute_insert_query(connexion, query, (index_tuile, id_partie, ligne, colonne, index_tuile))

        # Mettre à jour la pioche
        query_pioche = """
        UPDATE A_Pioche
        SET nb_tuiles_decouverte = nb_tuiles_decouverte - 1
        WHERE idP = %s AND idT = %s
        """
        execute_insert_query(connexion, query_pioche, (id_partie, index_tuile))
    except Exception as e:
        logger.error(f"Erreur lors du placement de la tuile : {str(e)}")
        raise e

def arreter_partie(connexion, id_partie):
    query = """
    UPDATE Partie SET etat = 'Arrêtée' WHERE idPartie = %s
    """
    execute_insert_query(connexion, query, (id_partie,))

def cloturer_partie(connexion, id_partie, grille_2d, contraintes_lignes, contraintes_colonnes):
    taille = len(grille_2d)
    score = 0
    validations = {'lignes': contraintes_lignes, 'colonnes': contraintes_colonnes}

    for i in range(1, taille - 1):
        if validations['lignes'][i] and any(grille_2d[i][j] != ' ' for j in range(1, taille - 1)):
            validations['lignes'][i]['valide'] = True
            score += 1
        elif validations['lignes'][i]:
            validations['lignes'][i]['valide'] = False
        
        if validations['colonnes'][i] and any(grille_2d[j][i] != ' ' for j in range(1, taille - 1)):
            validations['colonnes'][i]['valide'] = True
            score += 1
        elif validations['colonnes'][i]:
            validations['colonnes'][i]['valide'] = False

    query = """
    UPDATE Partie SET etat = 'Terminée', score = %s WHERE idPartie = %s
    """
    execute_insert_query(connexion, query, (score, id_partie))

    return score, validations

def get_classement(connexion, taille, difficulte):
    query = """
    SELECT p.idJoueur, p.score
    FROM Partie p
    WHERE p.etat = 'Terminée'
    ORDER BY p.score DESC
    """
    result = execute_select_query(connexion, query)
    total_joueurs = len(set(r['idjoueur'] for r in result))
    rang = next((i + 1 for i, r in enumerate(result) if r['idjoueur'] == SESSION['JOUEUR']['idjoueur']), total_joueurs + 1)
    return {'rang': rang, 'total_joueurs': total_joueurs}