import psycopg
from psycopg import sql
from psycopg.rows import dict_row
from logzero import logger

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
    """
    Retourne les instances de la table nom_table dans le schéma données_jeu
    String nom_table : nom de la table
    """
    query = sql.SQL('SELECT * FROM données_jeu.{table}').format(table=sql.Identifier(nom_table))
    return execute_select_query(connexion, query)

def count_instances(connexion, nom_table):
    """
    Retourne le nombre d'instances de la table nom_table dans le schéma données_jeu
    String nom_table : nom de la table
    """
    query = sql.SQL('SELECT COUNT(*) AS nb FROM données_jeu.{table}').format(table=sql.Identifier(nom_table))
    return execute_select_query(connexion, query)

def get_grid_size(connexion, id_grille):
    """
    Retourne la taille maximale de la grille (nombre de lignes ou colonnes) pour une grille donnée
    Integer id_grille : identifiant de la grille
    """
    query = """
        SELECT MAX(num_ligne) + 1 AS taille_ligne, MAX(num_colonne) + 1 AS taille_colonne
        FROM données_jeu.Grille
        WHERE idGrille = %s
    """
    result = execute_select_query(connexion, query, [id_grille])
    if result:
        taille = max(result[0]['taille_ligne'], result[0]['taille_colonne'])
        return taille
    return None

def get_tile_filenames(connexion, filenames):
    """
    Retourne les noms de fichiers des tuiles correspondant aux noms spécifiés
    List filenames : liste des noms de fichiers à rechercher (ex: ['tj01.png', 'tc101.png'])
    Retourne un dictionnaire avec les noms trouvés
    """
    query = """
        SELECT fichierT
        FROM données_jeu.Tuile
        WHERE fichierT IN %s
    """
    result = execute_select_query(connexion, query, [tuple(filenames)])
    if result:
        return {row['fichierT']: row['fichierT'] for row in result}
    return None