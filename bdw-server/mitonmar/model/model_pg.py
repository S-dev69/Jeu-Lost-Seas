import psycopg
from psycopg import sql
from psycopg.rows import dict_row
from logzero import logger
from operator import itemgetter, attrgetter

#acceuil
def execute_select_query(connexion, query, params=[]):
    """
    Méthode générique pour exécuter une requête SELECT (qui peut retourner plusieurs instances).
    Utilisée par des fonctions plus spécifiques.
    """
    with connexion.cursor() as cursor:
        try:
            cursor.execute(query, params)
            cursor.row_factory = dict_row
            result = cursor.fetchall()
            return result 
        except psycopg.Error as e:
            logger.error(e)
    return None

def execute_other_query(connexion, query, params=[]):
    """
    Méthode générique pour exécuter une requête INSERT, UPDATE, DELETE.
    Utilisée par des fonctions plus spécifiques.
    """
    with connexion.cursor() as cursor:
        try:
            cursor.execute(query, params)
            result = cursor.rowcount
            return result 
        except psycopg.Error as e:
            logger.error(e)
    return None

def get_instances(connexion, nom_table):
    query = sql.SQL('SELECT * FROM {table}').format(table=sql.Identifier(nom_table))
    return execute_select_query(connexion, query)

def get_instances_sorted(connexion, nom_table):
    """
    Retourne les instances de la table nom_table
    String nom_table : nom de la table
    """
    query = sql.SQL('SELECT * FROM {table}').format(table=sql.Identifier(nom_table), )
    v = execute_select_query(connexion, query)
    un_dict = dict()
    for i in v:
        if list(i.values())[2] not in list(un_dict.keys()):
            un_dict[list(i.values())[2]] = []
        
        un_dict[list(i.values())[2]].append(list(i.values())[1])
        un_dict[list(i.values())[2]].sort()


    return sorted(v)


def count_instances(connexion, nom_table):
    """
    Retourne le nombre d'instances de la table nom_table
    String nom_table : nom de la table
    """
    query = sql.SQL('SELECT COUNT(*) AS nb FROM {table}').format(table=sql.Identifier(nom_table))
    return execute_select_query(connexion, query)


def get_joueur(connexion, idjoueur):
    """Récupère un joueur spécifique par son idJoueur"""
    query = """
    SELECT idJoueur, nom, prenom, pseudo 
    FROM Joueur 
    WHERE idJoueur = %s
    """
    result = execute_select_query(connexion, query, [idjoueur])
    return result[0] if result else None

def get_dernières_parties(connexion):
    """Récupère les 10 dernières parties terminées"""
    query = """
    SELECT j.pseudo, p.score, p.taille_grille, p.difficulte
    FROM Partie p
    JOIN Joueur j ON p.idJoueur = j.idJoueur
    WHERE p.statut = 'termine'
    ORDER BY p.date_fin DESC
    LIMIT 10
    """
    return execute_select_query(connexion, query)

def count_parties_en_cours(connexion):
    """Compte les parties non terminées"""
    query = "SELECT COUNT(*) AS nb FROM partie WHERE statut != 'termine'"
    result = execute_select_query(connexion, query)
    return result[0]['nb'] if result else 0

#regle
def get_grid_size(connexion, id_grille):
    """
    Récupère la taille de la grille (nombre maximal de lignes et colonnes) pour un idGrille donné.
    Args:
        connexion: Objet de connexion à la base de données
        id_grille: Identifiant de la grille (INTEGER)
    Returns:
        Taille de la grille (int) ou None en cas d'erreur
    """
    try:
        cursor = connexion.cursor()
        query = """
            SELECT MAX(num_ligne) + 1 AS max_lignes, MAX(num_colonne) + 1 AS max_colonnes
            FROM données_jeu.Grille
            WHERE idGrille = %s
        """
        cursor.execute(query, (id_grille,))
        result = cursor.fetchone()
        cursor.close()
        if result and result[0] and result[1]:
            return max(result[0], result[1])
        print(f"Aucune grille trouvée pour idGrille={id_grille}")
        return None
    except Exception as e:
        print(f"Erreur lors de la récupération de la taille de la grille : {e}")
        return None

def get_random_tiles(connexion):
    """
    Récupère aléatoirement une tuile de jeu et une tuile de contrainte depuis la base de données.
    Args:
        connexion: Objet de connexion à la base de données
    Returns:
        Dictionnaire avec les noms de fichiers des tuiles ('tj' et 'tc')
    """
    try:
        cursor = connexion.cursor()
        query_tj = """
            SELECT nomFichier
            FROM données_jeu.Tuile
            WHERE typeT = 'jeu'
            ORDER BY RANDOM()
            LIMIT 1
        """
        cursor.execute(query_tj)
        tj_result = cursor.fetchone()
        print("Tuile de jeu récupérée :", tj_result)  # Log pour déboguer

        query_tc = """
            SELECT nomFichier
            FROM données_jeu.Tuile
            WHERE typeT = 'contrainte'
            ORDER BY RANDOM()
            LIMIT 1
        """
        cursor.execute(query_tc)
        tc_result = cursor.fetchone()
        print("Tuile de contrainte récupérée :", tc_result)  # Log pour déboguer

        cursor.close()
        if tj_result and tc_result:
            return {'tj': tj_result[0], 'tc': tc_result[0]}
        print("Aucune tuile trouvée : tj_result =", tj_result, ", tc_result =", tc_result)
        return None
    except Exception as e:
        print(f"Erreur lors de la récupération des tuiles aléatoires : {e}")
        return None

#classements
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
    SELECT nom, taille_grille_associee, niveau, 
           date_Creation, date_mise_a_jour
    FROM Classement
    WHERE idCl = %s
    """
    result = execute_select_query(connexion, query, [id_classement])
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
    return execute_select_query(connexion, query, [id_classement])
