import random
import psycopg2
from logzero import logger

# Fonctions génériques pour les requêtes SQL
def execute_select_query(connexion, query, params=None):
    try:
        with connexion.cursor() as cursor:
            cursor.execute(query, params)
            columns = [desc[0] for desc in cursor.description]
            return [dict(zip(columns, row)) for row in cursor.fetchall()]
    except psycopg2.Error as e:
        logger.error(f"Erreur lors de l'exécution de la requête SELECT: {str(e)}")
        return []

def execute_insert_query(connexion, query, params=None):
    """
    Méthode générique pour exécuter une requête INSERT (avec retour d'ID si RETURNING).
    Args:
        connexion: Objet de connexion à la base de données (psycopg2.connection)
        query: Requête SQL à exécuter
        params: Paramètres pour la requête (optionnel)
    Returns:
        Liste de dictionnaires pour RETURNING ou True en cas de succès
    """
    try:
        with connexion.cursor() as cursor:
            cursor.execute(query, params)
            connexion.commit()
            if "RETURNING" in query.upper():
                columns = [desc[0] for desc in cursor.description]
                return [dict(zip(columns, row)) for row in cursor.fetchall()]
            return True
    except psycopg2.Error as e:
        connexion.rollback()
        logger.error(f"Erreur lors de l'exécution de la requête INSERT: {str(e)}")
        raise e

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
def get_joueur(connexion, id_joueur):
    """Récupère un joueur spécifique par son idJoueur"""
    query = "SELECT idjoueur AS idJoueur, nom, prenom, pseudo FROM Joueur WHERE idjoueur = %s"
    result = execute_select_query(connexion, query, (id_joueur,))
    return result[0] if result else None

def get_instances(connexion, nom_table):
    """Retourne toutes les instances d'une table donnée"""
    if nom_table.lower() == 'joueur':
        query = "SELECT idjoueur AS idJoueur, nom, prenom, pseudo FROM joueur"
    else:
        query = f"SELECT * FROM {nom_table}"
    return execute_select_query(connexion, query)

def get_instances_sorted(connexion, nom_table):
    """
    Retourne les instances d'une table triées par la troisième colonne
    (suppose que la table a au moins 3 colonnes).
    """
    query = f"SELECT * FROM {nom_table}"
    result = execute_select_query(connexion, query)
    if result:
        # Trie par la troisième colonne (index 2 des valeurs)
        return sorted(result, key=lambda x: list(x.values())[2])
    return []

def count_instances(connexion, nom_table):
    """Compte le nombre d'instances dans une table donnée"""
    query = f"SELECT COUNT(*) AS nb FROM {nom_table}"
    result = execute_select_query(connexion, query)
    return result[0]['nb'] if result else 0

def get_dernières_parties(connexion):
    """Récupère les 5 dernières parties terminées"""
    query = """
    SELECT p.idPartie, p.score, j.pseudo, p.n AS taille_grille, p.difficulte
    FROM Partie p
    JOIN Joueur j ON p.idJoueur = j.idJoueur
    WHERE p.etat = 'Terminée'
    ORDER BY p.idPartie DESC
    LIMIT 5
    """
    return execute_select_query(connexion, query)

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
    return result if result else []  # Modification pour uniformité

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
    return result if result else []  # Modification pour uniformité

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
    return result if result else []  # Modification pour uniformité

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

# Fonctions pour la page des parties
def get_parties_en_cours(connexion, id_joueur):
    """Récupère les parties en cours d'un joueur"""
    query = """
    SELECT p.idPartie, p.difficulte, p.n, p.score, p.etat
    FROM Partie p
    WHERE p.idJoueur = %s AND p.etat = 'En cours'
    """
    return execute_select_query(connexion, query, (id_joueur,))

def create_partie(connexion, id_joueur, difficulte, n):
    """Crée une nouvelle partie avec grille et pioche"""
    try:
        # Insérer la partie
        query_partie = """
        INSERT INTO Partie (idJoueur, difficulte, n, score, etat)
        VALUES (%s, %s, %s, 0, 'En cours')
        RETURNING idPartie
        """
        result = execute_insert_query(connexion, query_partie, (id_joueur, difficulte, n))
        id_partie = result[0]['idpartie']

        # Créer la grille
        query_grille = """
        INSERT INTO Grille (idPartie, taille)
        VALUES (%s, %s)
        RETURNING idGrille
        """
        result = execute_insert_query(connexion, query_grille, (id_partie, n))
        id_grille = result[0]['idgrille']

        # Sélectionner les contraintes selon le niveau de difficulté
        if difficulte == "Facile":
            niveau_contrainte = "facile"
            query_contraintes = """
            SELECT idC
            FROM Contrainte
            WHERE niveau = %s
            ORDER BY RANDOM()
            LIMIT %s
            """
            contraintes = execute_select_query(connexion, query_contraintes, (niveau_contrainte, 2 * n))
        elif difficulte == "Moyen":
            query_facile = """
            SELECT idC
            FROM Contrainte
            WHERE niveau = 'facile'
            ORDER BY RANDOM()
            LIMIT %s
            """
            query_difficile = """
            SELECT idC
            FROM Contrainte
            WHERE niveau = 'difficile'
            ORDER BY RANDOM()
            LIMIT %s
            """
            contraintes_facile = execute_select_query(connexion, query_facile, (n,))
            contraintes_difficile = execute_select_query(connexion, query_difficile, (n,))
            contraintes = contraintes_facile + contraintes_difficile
        else:  # Difficile
            niveau_contrainte = "difficile"
            query_contraintes = """
            SELECT idC
            FROM Contrainte
            WHERE niveau = %s
            ORDER BY RANDOM()
            LIMIT %s
            """
            contraintes = execute_select_query(connexion, query_contraintes, (niveau_contrainte, 2 * n))

        # Associer les contraintes à la grille
        for i, contrainte in enumerate(contraintes):
            query_contient = """
            INSERT INTO Contient (idGrille, num_ligne, num_colonne, idC)
            VALUES (%s, %s, %s, %s)
            """
            num_ligne = 1 if i < n else n
            num_colonne = (i % n) + 1
            execute_insert_query(connexion, query_contient, (id_grille, num_ligne, num_colonne, contrainte['idc']))

        # Créer la pioche
        query_pioche = """
        INSERT INTO Pioche (idPartie, nb_cartes)
        VALUES (%s, %s)
        """
        execute_insert_query(connexion, query_pioche, (id_partie, 2 * n))

        return id_partie
    except Exception as e:
        logger.error(f"Erreur lors de la création de la partie: {str(e)}")
        raise e

def get_grille_by_partie(connexion, id_partie):
    """Récupère la grille d'une partie"""
    query = """
    SELECT g.idGrille, g.taille, c.num_ligne, c.num_colonne, c.idC
    FROM Grille g
    LEFT JOIN Contient c ON g.idGrille = c.idGrille
    WHERE g.idPartie = %s
    """
    return execute_select_query(connexion, query, (id_partie,))

def get_pioche_by_partie(connexion, id_partie):
    """Récupère la pioche d'une partie"""
    query = """
    SELECT nb_cartes
    FROM Pioche
    WHERE idPartie = %s
    """
    result = execute_select_query(connexion, query, (id_partie,))
    return result[0]['nb_cartes'] if result else 0