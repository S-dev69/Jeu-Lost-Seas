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
    query = """
        SELECT p.idPartie, p.score, j.pseudo
        FROM Partie p
        JOIN Joueur j ON p.idJoueur = j.idJoueur
        ORDER BY p.date_Debut DESC
        LIMIT 10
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
    try:
        result = execute_select_query(connexion, query)
        logger.debug(f"[DEBUG] get_all_classements: {len(result)} classements récupérés: {result}")
        return result
    except Exception as e:
        logger.error(f"[ERROR] get_all_classements failed: {str(e)}")
        return []

def get_classement_details(connexion, id_classement):
    """Récupère les détails d'un classement spécifique"""
    query = """
    SELECT idCl, nom, taille_grille_associee, niveau, date_Creation, date_mise_a_jour
    FROM Classement
    WHERE idCl = %s
    """
    try:
        result = execute_select_query(connexion, query, (id_classement,))
        return result[0] if result else None
    except Exception as e:
        logger.error(f"Erreur get_classement_details: {str(e)}")
        return None

def get_joueurs_by_classement(connexion, id_classement):
    """
    Récupère les joueurs associés à un classement spécifique avec leur rang, score et date.
    """
    query = """
    SELECT 
        j.idJoueur,
        j.nom, 
        j.prenom, 
        j.pseudo, 
        p.score, 
        p.date_Debut AS date_fin,
        RANK() OVER (ORDER BY p.score DESC, p.date_Debut ASC) AS rang
    FROM Partie p
    JOIN Joueur j ON p.idJoueur = j.idJoueur
    JOIN Classement c ON c.taille_grille_associee = p.n AND c.niveau = p.difficulte
    WHERE p.etat = 'Terminée' AND c.idCl = %s
    ORDER BY p.score DESC, p.date_Debut ASC
    """
    try:
        result = execute_select_query(connexion, query, (id_classement,))
        logger.debug(f"[DEBUG] get_joueurs_by_classement idCl={id_classement}: {len(result)} joueurs récupérés: {result}")
        return result
    except Exception as e:
        logger.error(f"Erreur get_joueurs_by_classement idCl={id_classement}: {str(e)}")
        return []
    
def get_classements_summary(connexion):
    """Récupère une liste de classements avec nom, taille de grille et niveau."""
    query = """
    SELECT idCl, nom, taille_grille_associee, niveau
    FROM Classement
    ORDER BY nom
    """
    try:
        result = execute_select_query(connexion, query)
        logger.debug(f"[DEBUG] get_classements_summary: {len(result)} classements récupérés")
        return result
    except Exception as e:
        logger.error(f"Erreur get_classements_summary: {str(e)}")
        return []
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


def get_grille_by_partie(connexion, id_grille):
    print("[DEBUG MODEL] Chargement grille pour id_grille:", id_grille)
    try:
        with connexion.cursor() as cursor:
            # Trouver la taille
            cursor.execute(
                "SELECT MAX(num_ligne) + 1 AS taille FROM Grille WHERE idgrille = %s",
                (id_grille,)
            )
            result = cursor.fetchone()
            if not result or result[0] is None:
                print("[DEBUG MODEL] Grille non trouvée pour id_grille:", id_grille)
                return []
            taille = result[0]
            print("[DEBUG MODEL] Taille calculée de la grille:", taille)
            
            # Créer une grille complète
            grille = []
            for i in range(taille):
                for j in range(taille):
                    cursor.execute(
                        """
                        SELECT g.idgrille, g.num_ligne, g.num_colonne, c.idT AS idc
                        FROM Grille g
                        LEFT JOIN Contient c ON g.idgrille = c.idgrille 
                            AND g.num_ligne = c.num_ligne 
                            AND g.num_colonne = c.num_colonne
                        WHERE g.idgrille = %s AND g.num_ligne = %s AND g.num_colonne = %s
                        """,
                        (id_grille, i, j)
                    )
                    result = cursor.fetchone()
                    cellule = {
                        'idgrille': id_grille,
                        'num_ligne': i,
                        'num_colonne': j,
                        'idc': None,
                        'taille': taille
                    }
                    if result:
                        cellule.update({
                            'idgrille': result[0],
                            'num_ligne': result[1],
                            'num_colonne': result[2],
                            'idc': result[3]
                        })
                    grille.append(cellule)
            print("[DEBUG MODEL] Grille retournée:", grille)
            return grille
    except Exception as e:
        print("[DEBUG MODEL] Erreur chargement grille:", str(e))
        raise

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

def get_partie(connexion, id_partie):
    query = """
        SELECT idPartie, date_Debut, etat, score, idJoueur, idGrille, num_ligne, num_colonne
        FROM Partie
        WHERE idPartie = %s
    """
    try:
        result = execute_select_query(connexion, query, (id_partie,))
        return result[0] if result else None
    except Exception as e:
        logger.error(f"Erreur get_partie : {str(e)}")
        return None

def create_partie(connexion, id_joueur, difficulte, taille_grille, niveau_contraintes):
    print("[DEBUG MODEL] Entrée dans create_partie: id_joueur=", id_joueur, "difficulte=", difficulte, "taille_grille=", taille_grille, "niveau_contraintes=", niveau_contraintes)
    try:
        with connexion.cursor() as cursor:
            # Générer un idGrille
            cursor.execute("SELECT MAX(idgrille) FROM Grille")
            max_id = cursor.fetchone()[0]
            id_grille = (max_id + 1) if max_id is not None else 1
            print("[DEBUG MODEL] idGrille généré:", id_grille)

            # Insérer toutes les cases dans Grille
            for i in range(taille_grille):
                for j in range(taille_grille):
                    cursor.execute(
                        "INSERT INTO Grille (idgrille, num_ligne, num_colonne) VALUES (%s, %s, %s)",
                        (id_grille, i, j)
                    )
            print("[DEBUG MODEL] Grille insérée: idGrille=", id_grille)

            # Récupérer les tuiles contraintes
            cursor.execute(
                "SELECT idT FROM Tuile WHERE typeT = 'contrainte' AND idT BETWEEN 101 AND 164"
            )
            tuiles_contraintes = [row[0] for row in cursor.fetchall()]
            if len(tuiles_contraintes) < 2 * taille_grille - 1:
                print("[DEBUG MODEL] Pas assez de tuiles contraintes:", len(tuiles_contraintes))
                raise ValueError("Nombre insuffisant de tuiles contraintes")
            print("[DEBUG MODEL] Tuiles contraintes disponibles:", tuiles_contraintes)

            # Supprimer toute tuile dans ligne 0 et colonne 0
            cursor.execute(
                """
                DELETE FROM Contient
                WHERE idgrille = %s AND (num_ligne = 0 OR num_colonne = 0)
                """,
                (id_grille,)
            )
            print("[DEBUG MODEL] Tuiles supprimées de ligne 0 et colonne 0")

            # Placer les tuiles contraintes
            random.shuffle(tuiles_contraintes)
            positions_contraintes = [(0, j) for j in range(taille_grille)] + [(i, 0) for i in range(1, taille_grille)]
            for idx, (i, j) in enumerate(positions_contraintes):
                id_tuile = tuiles_contraintes[idx % len(tuiles_contraintes)]  # Réutiliser si manque de tuiles
                cursor.execute(
                    """
                    INSERT INTO Contient (idgrille, num_ligne, num_colonne, idT)
                    VALUES (%s, %s, %s, %s)
                    ON CONFLICT DO NOTHING
                    """,
                    (id_grille, i, j, id_tuile)
                )
                print("[DEBUG MODEL] Tuile contrainte placée: idT=", id_tuile, "à position", (i, j))

            # Placer des tuiles jeu ailleurs (ex. Facile)
            if difficulte == 'Facile':
                cursor.execute(
                    "SELECT idT FROM Tuile WHERE typeT = 'jeu' AND idT BETWEEN 1 AND 63"
                )
                tuiles_jeu = [row[0] for row in cursor.fetchall()]
                random.shuffle(tuiles_jeu)
                i, j = random.randint(1, taille_grille-1), random.randint(1, taille_grille-1)
                cursor.execute(
                    """
                    INSERT INTO Contient (idgrille, num_ligne, num_colonne, idT)
                    VALUES (%s, %s, %s, %s)
                    ON CONFLICT DO NOTHING
                    """,
                    (id_grille, i, j, tuiles_jeu[0])
                )
                print("[DEBUG MODEL] Tuile jeu placée: idT=", tuiles_jeu[0], "à position", (i, j))

            # Insérer la partie
            cursor.execute(
                """
                INSERT INTO Partie (date_debut, etat, score, idgrille, num_ligne, num_colonne, idjoueur)
                VALUES (NOW(), 'En cours', 0, %s, %s, %s, %s) RETURNING idpartie
                """,
                (id_grille, 0, 0, id_joueur)
            )
            id_partie = cursor.fetchone()[0]
            print("[DEBUG MODEL] Partie créée: id_partie=", id_partie)

            connexion.commit()
            return id_partie
    except Exception as e:
        print("[DEBUG MODEL] Erreur création partie:", str(e))
        connexion.rollback()
        raise

def create_grille(connexion, id_partie, taille, contraintes):
    try:
        with connexion.cursor() as cursor:
            # Création des lignes/colonnes de contraintes
            for i in range(taille):
                niveau = contraintes[i] if i < len(contraintes) else 'facile'
                cursor.execute(
                    "INSERT INTO Grille (idGrille, num_ligne, num_colonne, type_cellule, niveau) "
                    "VALUES (%s, %s, 0, 'contrainte', %s)",
                    (id_partie, i, niveau)
                )
                cursor.execute(
                    "INSERT INTO Grille (idGrille, num_ligne, num_colonne, type_cellule, niveau) "
                    "VALUES (%s, 0, %s, 'contrainte', %s)",
                    (id_partie, i, niveau)
                )
            
            # Création des cellules de jeu
            for i in range(1, taille):
                for j in range(1, taille):
                    cursor.execute(
                        "INSERT INTO Grille (idGrille, num_ligne, num_colonne, type_cellule) "
                        "VALUES (%s, %s, %s, 'jeu')",
                        (id_partie, i, j)
                    )
            
            connexion.commit()
            return True
    except Exception as e:
        connexion.rollback()
        raise e

def create_pioche(connexion, id_partie, taille):
    try:
        with connexion.cursor() as cursor:
            # Récupération des tuiles disponibles
            cursor.execute("SELECT idT FROM Tuile WHERE typeT = 'jeu'")
            tuiles = [row[0] for row in cursor.fetchall()]
            
            # Création de la pioche avec 2*n tuiles de chaque type
            for tuile_id in tuiles:
                cursor.execute(
                    "INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) "
                    "VALUES (%s, %s, %s)",
                    (id_partie, tuile_id, 2 * taille)
                )
            
            connexion.commit()
            return True
    except Exception as e:
        connexion.rollback()
        raise e

def corriger_contraintes_partie(connexion, id_partie):
    print("[DEBUG MODEL] Correction contraintes pour id_partie:", id_partie)
    try:
        with connexion.cursor() as cursor:
            # Récupérer idGrille
            cursor.execute("SELECT idgrille FROM Partie WHERE idpartie = %s", (id_partie,))
            id_grille = cursor.fetchone()
            if not id_grille:
                print("[DEBUG MODEL] Partie non trouvée:", id_partie)
                return False
            id_grille = id_grille[0]

            # Trouver la taille
            cursor.execute("SELECT MAX(num_ligne) + 1 FROM Grille WHERE idgrille = %s", (id_grille,))
            taille = cursor.fetchone()[0]
            if not taille:
                print("[DEBUG MODEL] Grille non trouvée pour id_grille:", id_grille)
                return False
            print("[DEBUG MODEL] Taille grille:", taille)

            # Récupérer tuiles contraintes
            cursor.execute("SELECT idT FROM Tuile WHERE typeT = 'contrainte' AND idT BETWEEN 101 AND 164")
            tuiles_contraintes = [row[0] for row in cursor.fetchall()]
            if not tuiles_contraintes:
                print("[DEBUG MODEL] Aucune tuile contrainte disponible")
                return False
            random.shuffle(tuiles_contraintes)
            print("[DEBUG MODEL] Tuiles contraintes:", tuiles_contraintes)

            # Supprimer tuiles incorrectes dans ligne 0/colonne 0
            cursor.execute(
                """
                DELETE FROM Contient
                WHERE idgrille = %s AND (num_ligne = 0 OR num_colonne = 0)
                AND (idT IS NULL OR idT NOT BETWEEN 101 AND 164)
                """,
                (id_grille,)
            )
            print("[DEBUG MODEL] Tuiles incorrectes supprimées")

            # Insérer tuiles contraintes
            positions_contraintes = [(0, j) for j in range(taille)] + [(i, 0) for i in range(1, taille)]
            for idx, (i, j) in enumerate(positions_contraintes):
                id_tuile = tuiles_contraintes[idx % len(tuiles_contraintes)]
                cursor.execute(
                    """
                    INSERT INTO Contient (idgrille, num_ligne, num_colonne, idT)
                    VALUES (%s, %s, %s, %s)
                    ON CONFLICT (idgrille, num_ligne, num_colonne) DO UPDATE
                    SET idT = EXCLUDED.idT
                    """,
                    (id_grille, i, j, id_tuile)
                )
                print("[DEBUG MODEL] Tuile contrainte placée: idT=", id_tuile, "à", (i, j))

            connexion.commit()
            return True
    except Exception as e:
        print("[DEBUG MODEL] Erreur correction contraintes:", str(e))
        connexion.rollback()
        return False