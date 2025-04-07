import psycopg
from psycopg import sql
from psycopg.rows import dict_row
from logzero import logger
from operator import itemgetter, attrgetter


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