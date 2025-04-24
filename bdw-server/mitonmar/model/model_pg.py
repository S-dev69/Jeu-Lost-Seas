import random
import psycopg
from psycopg import sql
from psycopg.rows import dict_row
from logzero import logger
from datetime import datetime

# Fonctions utilitaires pour les requêtes SQL
def execute_select_query(connexion, query, params=None):
    try:
        with connexion.cursor() as cursor:
            cursor.execute(query, params)
            columns = [desc[0] for desc in cursor.description]
            return [dict(zip(columns, row)) for row in cursor.fetchall()]
    except psycopg.Error as e:
        logger.error(f"Erreur lors de l'exécution de la requête SELECT: {str(e)}")
        return []

def execute_insert_query(connexion, query, params=None):
    try:
        with connexion.cursor() as cursor:
            cursor.execute(query, params)
            if "RETURNING" in query.upper():
                columns = [desc[0] for desc in cursor.description]
                return [dict(zip(columns, row)) for row in cursor.fetchall()]
            connexion.commit()
            return True
    except psycopg.Error as e:
        connexion.rollback()
        logger.error(f"Erreur lors de l'exécution de la requête INSERT: {str(e)}")
        raise e

def execute_other_query(connexion, query, params=None):
    try:
        with connexion.cursor() as cursor:
            cursor.execute(query, params)
            result = cursor.rowcount
            connexion.commit()
            return result
    except psycopg.Error as e:
        logger.error(f"Erreur lors de l'exécution de la requête: {str(e)}")
        return None

def incrementeId(connexion, nom_id, table):
    try:
        with connexion.cursor() as cur:
            requete = f"SELECT MAX({nom_id}) FROM {table}"
            cur.execute(requete)
            id = cur.fetchone()[0]
            if id is None:
                id = 1
            else:
                id += 1
            return id
    except Exception as e:
        print(f"Erreur lors de l'incrémentation de l'id : {e}")
        return None

# Fonctions pour la page d'accueil
def get_joueur(connexion, id_joueur):
    query = "SELECT idjoueur AS idJoueur, nom, prenom, pseudo FROM Joueur WHERE idjoueur = %s"
    result = execute_select_query(connexion, query, (id_joueur,))
    print(f"[DEBUG MODEL] Résultat get_joueur pour id {id_joueur}: {result}")
    return result[0] if result else None

def get_instances(connexion, nom_table):
    if nom_table.lower() == 'joueur':
        query = "SELECT idjoueur AS idJoueur, nom, prenom, pseudo FROM Joueur"
    else:
        query = f"SELECT * FROM {nom_table}"
    return execute_select_query(connexion, query)

def count_instances(connexion, nom_table):
    query = f"SELECT COUNT(*) AS nb FROM {nom_table}"
    result = execute_select_query(connexion, query)
    return result[0]['nb'] if result else 0

def get_dernières_parties(connexion):
    query = """
        SELECT p.idPartie, p.score, j.pseudo, g.dimension AS taille_grille, g.niveau AS difficulte
        FROM Partie p
        JOIN Joueur j ON p.idJoueur = j.idJoueur
        JOIN Grille g ON p.idgrille = g.idgrille
        WHERE p.etat = 'Terminée'
        ORDER BY p.date_debut DESC
        LIMIT 10
    """
    return execute_select_query(connexion, query)

def count_parties_en_cours(connexion):
    query = "SELECT COUNT(*) AS nb FROM Partie WHERE etat = 'En cours'"
    result = execute_select_query(connexion, query)
    return result[0]['nb'] if result else 0

# Fonctions pour la page des règles
def get_grid_size(connexion, id_grille):
    query = """
        SELECT dimension
        FROM Grille
        WHERE idGrille = %s
    """
    result = execute_select_query(connexion, query, (id_grille,))
    if result and result[0]['dimension']:
        return result[0]['dimension']
    logger.warning(f"Aucune grille trouvée pour idGrille={id_grille}")
    return None

def get_random_tiles(connexion):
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
    query = """
        SELECT idCl, nom, taille_grille_associee, niveau
        FROM Classement
        ORDER BY nom
    """
    try:
        result = execute_select_query(connexion, query)
        logger.debug(f"[DEBUG] get_all_classements: {len(result)} classements récupérés")
        return result
    except Exception as e:
        logger.error(f"[ERROR] get_all_classements failed: {str(e)}")
        return []

def get_classement_details(connexion, id_classement):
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
    query = """
        SELECT 
            j.idJoueur,
            j.nom, 
            j.prenom, 
            j.pseudo, 
            p.score, 
            p.date_debut AS date_fin,
            RANK() OVER (ORDER BY p.score DESC, p.date_debut ASC) AS rang
        FROM Partie p
        JOIN Joueur j ON p.idJoueur = j.idJoueur
        JOIN Classement c ON c.taille_grille_associee = p.n AND c.niveau = p.difficulte
        WHERE p.etat = 'Terminée' AND c.idCl = %s
        ORDER BY p.score DESC, p.date_debut ASC
    """
    try:
        result = execute_select_query(connexion, query, (id_classement,))
        logger.debug(f"[DEBUG] get_joueurs_by_classement idCl={id_classement}: {len(result)} joueurs récupérés")
        return result
    except Exception as e:
        logger.error(f"Erreur get_joueurs_by_classement idCl={id_classement}: {str(e)}")
        return []

def get_classements_summary(connexion):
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
    query = """
        SELECT j.idJoueur, j.nom, j.prenom, j.pseudo, p.idPartie, p.score
        FROM Joueur j
        JOIN Partie p ON j.idJoueur = p.idJoueur
        LEFT JOIN Contient ct ON ct.idGrille = p.idGrille
        LEFT JOIN A_Pour_Element ape ON ape.idT = ct.idT
        LEFT JOIN Concerne cc ON cc.idE = ape.idE
        WHERE p.etat = 'Terminée'
        GROUP BY j.idJoueur, j.nom, j.prenom, j.pseudo, p.idPartie, p.score
        HAVING COUNT(CASE WHEN cc.nb_instances_element > 0 THEN 1 END) = 0
    """
    return execute_select_query(connexion, query)

def get_avg_score_par_difficulte(connexion):
    query = """
        SELECT g.niveau AS niveau, COALESCE(AVG(p.score), 0) AS avg_score
        FROM Partie p
        JOIN Grille g ON p.idgrille = g.idgrille
        WHERE p.etat = 'Terminée'
        GROUP BY g.niveau
        ORDER BY g.niveau
    """
    try:
        result = execute_select_query(connexion, query)
        return result if result else []
    except psycopg.Error as e:
        logger.error(f"Colonne introuvable dans la table Partie: {str(e)}")
        return []

#partie
def create_partie(connexion, id_joueur, difficulte, taille_grille):
    print("[DEBUG MODEL] Entrée dans create_partie: id_joueur=", id_joueur, "difficulte=", difficulte, "taille_grille=", taille_grille)
    try:
        # Valider les entrées
        if not isinstance(taille_grille, int) or taille_grille < 2 or taille_grille > 10:
            raise ValueError("Taille de grille invalide. Doit être entre 2 et 10.")
        if difficulte not in ['Facile', 'Difficile']:
            raise ValueError("Difficulté invalide. Doit être 'Facile' ou 'Difficile'.")

        # Générer idGrille
        id_grille = incrementeId(connexion, 'idgrille', 'Grille')
        if id_grille is None:
            raise ValueError("Échec de la génération de l'ID de grille.")
        print("[DEBUG MODEL] idGrille généré:", id_grille)

        # Insérer Grille
        grille_query = """
            INSERT INTO Grille (idgrille, dimension, niveau)
            VALUES (%s, %s, %s)
        """
        execute_insert_query(connexion, grille_query, (id_grille, taille_grille, difficulte.lower()))
        print("[DEBUG MODEL] Grille insérée: idGrille=", id_grille)

        # Sélectionner les tuiles de contrainte correspondant au niveau de difficulté
        with connexion.cursor() as cursor:
            cursor.execute(
                """
                SELECT t.idT 
                FROM Tuile t
                JOIN Tuile_Contrainte tc ON t.idT = tc.idT
                WHERE t.typeT = 'contrainte' AND t.idT BETWEEN 101 AND 164 AND tc.niveau = %s
                """,
                (difficulte,)
            )
            tuiles_contraintes = [row[0] for row in cursor.fetchall()]
            print("[DEBUG MODEL] Difficulté passée à la requête:", difficulte)
            print("[DEBUG MODEL] Tuiles contraintes récupérées (niveau {}): {}".format(difficulte, tuiles_contraintes))

            # Vérifier si assez de tuiles
            if len(tuiles_contraintes) < taille_grille * 2:
                raise ValueError(f"Pas assez de tuiles contraintes disponibles pour le niveau {difficulte}: {len(tuiles_contraintes)} trouvées, {taille_grille * 2} requises")
            
            # Sélectionner aléatoirement les tuiles nécessaires
            tuiles_selectionnees = random.sample(tuiles_contraintes, taille_grille * 2)
            random.shuffle(tuiles_selectionnees)
            print("[DEBUG MODEL] Tuiles contraintes sélectionnées:", tuiles_selectionnees)

            # Placer les tuiles de contrainte
            for idx in range(taille_grille):
                id_tuile = tuiles_selectionnees[idx]
                dimension_idx = idx
                cursor.execute(
                    """
                    INSERT INTO Contient (idgrille, idT, dimension)
                    VALUES (%s, %s, %s)
                    """,
                    (id_grille, id_tuile, dimension_idx)
                )
                print("[DEBUG MODEL] Tuile contrainte placée (colonne): idT=", id_tuile, "à dimension=", dimension_idx)
            
            for idx in range(taille_grille):
                id_tuile = tuiles_selectionnees[taille_grille + idx]
                dimension_idx = taille_grille + idx
                cursor.execute(
                    """
                    INSERT INTO Contient (idgrille, idT, dimension)
                    VALUES (%s, %s, %s)
                    """,
                    (id_grille, id_tuile, dimension_idx)
                )
                print("[DEBUG MODEL] Tuile contrainte placée (ligne): idT=", id_tuile, "à dimension=", dimension_idx)

        # Créer Partie
        now = datetime.now()
        date_partie = now.strftime("%Y-%m-%d")
        id_partie = incrementeId(connexion, 'idpartie', 'Partie')
        if id_partie is None:
            raise ValueError("Échec de la génération de l'ID de partie.")
        partie_query = """
            INSERT INTO Partie (idpartie, date_debut, etat, score, idgrille, idjoueur)
            VALUES (%s, %s, %s, %s, %s, %s)
            RETURNING idpartie
        """
        result = execute_insert_query(connexion, partie_query, (
            id_partie, date_partie, 'En cours', 0, id_grille, id_joueur
        ))
        id_partie = result[0]['idpartie'] if result else None
        if id_partie is None:
            raise ValueError("Échec de la création de la partie.")
        print("[DEBUG MODEL] Partie créée: id_partie=", id_partie)

        # Créer pioche
        create_pioche(connexion, id_partie, taille_grille)

        return id_partie
    except Exception as e:
        print("[DEBUG MODEL] Erreur création partie:", str(e))
        connexion.rollback()
        raise

def get_parties_en_cours(connexion, id_joueur):
    query = """
        SELECT p.idPartie, p.score, p.etat
        FROM Partie p
        WHERE p.idJoueur = %s AND p.etat = 'En cours'
    """
    return execute_select_query(connexion, query, (id_joueur,))

#jeu  
'''def create_grille(connexion, id_grille, taille, difficulte):
    try:
        grille_query = """
            INSERT INTO Grille (idgrille, dimension, niveau)
            VALUES (%s, %s, %s)
        """
        execute_insert_query(connexion, grille_query, (id_grille, taille, difficulte.lower()))
        print("[DEBUG MODEL] Grille créée: idGrille=", id_grille)
        return True
    except Exception as e:
        logger.error(f"Erreur lors de la création de la grille: {str(e)}")
        connexion.rollback()
        raise e

def create_pioche(connexion, id_partie, taille):
    try:
        with connexion.cursor() as cursor:
            # Générer un idP unique pour la table Pioche
            id_pioche = incrementeId(connexion, 'idP', 'Pioche')
            if id_pioche is None:
                raise ValueError("Échec de la génération de l'ID de pioche.")
            print("[DEBUG MODEL] idP généré:", id_pioche)

            # Insérer une entrée dans la table Pioche associée à id_partie
            pioche_query = """
                INSERT INTO Pioche (idP, idPartie)
                VALUES (%s, %s)
            """
            cursor.execute(pioche_query, (id_pioche, id_partie))
            print("[DEBUG MODEL] Pioche insérée: idP=", id_pioche, "idPartie=", id_partie)

            # Récupérer toutes les tuiles de jeu
            cursor.execute(
                "SELECT idT FROM Tuile WHERE typeT = 'jeu' AND idT BETWEEN 1 AND 63"
            )
            tuiles_jeu = [row[0] for row in cursor.fetchall()]
            print("[DEBUG MODEL] Tuiles de jeu récupérées:", len(tuiles_jeu))

            # Sélectionner aléatoirement 5 tuiles
            tuiles_selectionnees = random.sample(tuiles_jeu, 5)
            print("[DEBUG MODEL] Tuiles sélectionnées aléatoirement:", tuiles_selectionnees)

            # Insérer chaque tuile sélectionnée dans A_Pioche avec l'idP généré
            for tuile_id in tuiles_selectionnees:
                cursor.execute(
                    """
                    INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte)
                    VALUES (%s, %s, %s)
                    """,
                    (id_pioche, tuile_id, 1)  # Chaque tuile a une quantité de 1
                )
                print("[DEBUG MODEL] Tuile insérée dans A_Pioche: idP=", id_pioche, "idT=", tuile_id)

            print("[DEBUG MODEL] Pioche créée pour idPartie=", id_partie)
            connexion.commit()
            return True
    except Exception as e:
        logger.error(f"Erreur lors de la création de la pioche: {str(e)}")
        connexion.rollback()
        raise e

def corriger_contraintes_partie(connexion, id_partie):
    print("[DEBUG MODEL] Correction contraintes pour id_partie:", id_partie)
    try:
        with connexion.cursor() as cursor:
            # Retrieve idGrille and difficulte
            cursor.execute("SELECT idgrille, difficulte FROM Partie WHERE idpartie = %s", (id_partie,))
            result = cursor.fetchone()
            if not result:
                print("[DEBUG MODEL] Partie non trouvée:", id_partie)
                return False
            id_grille, difficulte = result

            # Retrieve dimension
            cursor.execute("SELECT dimension FROM Grille WHERE idgrille = %s", (id_grille,))
            taille = cursor.fetchone()[0]
            if not taille:
                print("[DEBUG MODEL] Grille non trouvée pour id_grille:", id_grille)
                return False
            print("[DEBUG MODEL] Taille grille:", taille)

            # Retrieve constraint tiles
            cursor.execute(
                "SELECT idT FROM Tuile WHERE typeT = 'contrainte' AND idT BETWEEN 101 AND 164"
            )
            tuiles_contraintes = [row[0] for row in cursor.fetchall()]
            if not tuiles_contraintes:
                print("[DEBUG MODEL] Aucune tuile contrainte disponible")
                return False
            random.shuffle(tuiles_contraintes)
            print("[DEBUG MODEL] Tuiles contraintes:", tuiles_contraintes)

            # Delete existing constraint tiles (where dimension indicates constraints)
            cursor.execute(
                """
                DELETE FROM Contient
                WHERE idgrille = %s AND dimension < %s
                """,
                (id_grille, taille * 2)  # Constraints have dimension < 2 * taille
            )
            print("[DEBUG MODEL] Tuiles contraintes supprimées")

            # Insert new constraint tiles
            for idx in range(taille):
                id_tuile = tuiles_contraintes[idx]
                dimension_idx = idx  # Index pour les colonnes
                cursor.execute(
                    """
                    INSERT INTO Contient (idgrille, idT, dimension)
                    VALUES (%s, %s, %s)
                    """,
                    (id_grille, id_tuile, dimension_idx)
                )
                print("[DEBUG MODEL] Tuile contrainte placée (colonne): idT=", id_tuile, "à dimension=", dimension_idx)
            
            for idx in range(taille):
                id_tuile = tuiles_contraintes[taille + idx]
                dimension_idx = taille + idx  # Index pour les lignes
                cursor.execute(
                    """
                    INSERT INTO Contient (idgrille, idT, dimension)
                    VALUES (%s, %s, %s)
                    """,
                    (id_grille, id_tuile, dimension_idx)
                )
                print("[DEBUG MODEL] Tuile contrainte placée (ligne): idT=", id_tuile, "à dimension=", dimension_idx)

            connexion.commit()
            return True
    except Exception as e:
        print("[DEBUG MODEL] Erreur correction contraintes:", str(e))
        connexion.rollback()
        return False

def get_grille_by_partie(connexion, id_grille):
    print("[DEBUG MODEL] Chargement grille pour id_grille:", id_grille)
    try:
        with connexion.cursor() as cursor:
            # Récupérer la dimension
            cursor.execute(
                "SELECT dimension FROM Grille WHERE idgrille = %s",
                (id_grille,)
            )
            result = cursor.fetchone()
            if not result or result[0] is None:
                print("[DEBUG MODEL] Grille non trouvée pour id_grille:", id_grille)
                return []
            taille = result[0]
            print("[DEBUG MODEL] Dimension de la grille:", taille)

            # Récupérer les tuiles
            cursor.execute(
                """
                SELECT c.idT AS idc, c.dimension
                FROM Contient c
                WHERE c.idGrille = %s
                """,
                (id_grille,)
            )
            tuiles = cursor.fetchall()

            # Construire la grille complète (y compris les contraintes)
            grille = []
            for i in range(taille + 1):  # Inclure ligne 0 pour contraintes
                for j in range(taille + 1):  # Inclure colonne 0 pour contraintes
                    cellule = {
                        'idgrille': id_grille,
                        'num_ligne': i,
                        'num_colonne': j,
                        'idc': None,
                        'taille': taille
                    }
                    # Chercher une tuile correspondant à cette position
                    for tuile in tuiles:
                        dimension_idx = tuile[1]
                        # Contraintes de colonnes (dimension < taille)
                        if i == 0 and j > 0 and dimension_idx == (j - 1):
                            cellule['idc'] = tuile[0]
                            break
                        # Contraintes de lignes (dimension entre taille et 2*taille)
                        elif j == 0 and i > 0 and dimension_idx == (taille + i - 1):
                            cellule['idc'] = tuile[0]
                            break
                        # Cellules de jeu (dimension >= 2*taille)
                        elif i > 0 and j > 0:
                            expected_dimension = (2 * taille) + ((i - 1) * taille) + (j - 1)
                            if dimension_idx == expected_dimension:
                                cellule['idc'] = tuile[0]
                                break
                    grille.append(cellule)
            print("[DEBUG MODEL] Grille retournée:", grille)
            return grille
    except Exception as e:
        print("[DEBUG MODEL] Erreur chargement grille:", str(e))
        raise

def get_pioche_by_partie(connexion, id_partie):
    query = """
        SELECT ap.idT AS id, ap.nb_tuiles_decouverte AS nb
        FROM A_Pioche ap
        JOIN Pioche p ON ap.idP = p.idP
        WHERE p.idPartie = %s
    """
    result = execute_select_query(connexion, query, (id_partie,))
    return result if result else []

def placer_tuile(connexion, id_partie, ligne, colonne, index_tuile):
    try:
        with connexion.cursor() as cursor:
            cursor.execute(
                """
                SELECT p.idgrille, g.dimension AS n
                FROM Partie p
                JOIN Grille g ON p.idgrille = g.idgrille
                WHERE p.idpartie = %s
                """,
                (id_partie,)
            )
            result = cursor.fetchone()
            if not result:
                raise ValueError("Partie introuvable.")
            id_grille, taille = result

            cursor.execute(
                """
                SELECT idP FROM Pioche WHERE idPartie = %s
                """,
                (id_partie,)
            )
            result = cursor.fetchone()
            if not result:
                raise ValueError("Pioche introuvable pour cette partie.")
            id_pioche = result[0]

            cursor.execute(
                """
                SELECT nb_tuiles_decouverte
                FROM A_Pioche
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, index_tuile)
            )
            result = cursor.fetchone()
            if not result or result[0] <= 0:
                raise ValueError("Tuile non disponible dans la pioche.")

            dimension_idx = (2 * taille) + ((ligne - 1) * taille) + (colonne - 1)

            cursor.execute(
                """
                SELECT idT FROM Contient
                WHERE idGrille = %s AND dimension = %s
                """,
                (id_grille, dimension_idx)
            )
            if cursor.fetchone():
                raise ValueError("Cellule déjà occupée.")

            if ligne == 0 or colonne == 0:
                raise ValueError("Impossible de placer une tuile sur une contrainte.")

            cursor.execute(
                """
                INSERT INTO Contient (idgrille, idT, dimension)
                VALUES (%s, %s, %s)
                """,
                (id_grille, index_tuile, dimension_idx)
            )

            cursor.execute(
                """
                SELECT COUNT(*) FROM Contient
                WHERE idGrille = %s AND dimension >= %s AND dimension < %s
                """,
                (id_grille, 2 * taille, (2 * taille) + (taille * taille))
            )
            tuiles_jeu = cursor.fetchone()[0]
            if tuiles_jeu >= (taille * taille):
                print("[DEBUG MODEL] Grille pleine, déclenchement clôture")
                score, validations = cloturer_partie(connexion, id_partie, id_grille, taille)
                return {'complete': True, 'score': score, 'validations': validations}
            
            connexion.commit()
            return {'complete': False}
    except Exception as e:
        logger.error(f"Erreur lors du placement de la tuile: {str(e)}")
        connexion.rollback()
        raise

def remplacer_tuile_pioche(connexion, id_partie, id_tuile_utilisee, pioche_idx):
    """
    Remplace une tuile utilisée dans la pioche par une nouvelle tuile aléatoire.
    - id_partie : ID de la partie
    - id_tuile_utilisee : ID de la tuile qui a été placée
    - pioche_idx : Index de la tuile dans la pioche (1 à 5)
    """
    try:
        with connexion.cursor() as cursor:
            # Récupérer idP à partir de la table Pioche
            cursor.execute(
                """
                SELECT idP FROM Pioche WHERE idPartie = %s
                """,
                (id_partie,)
            )
            result = cursor.fetchone()
            if not result:
                raise ValueError("Pioche introuvable pour cette partie.")
            id_pioche = result[0]

            # Décrémenter la quantité de la tuile utilisée
            cursor.execute(
                """
                UPDATE A_Pioche
                SET nb_tuiles_decouverte = nb_tuiles_decouverte - 1
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, id_tuile_utilisee)
            )

            # Vérifier si la tuile est épuisée (nb_tuiles_decouverte = 0)
            cursor.execute(
                """
                SELECT nb_tuiles_decouverte
                FROM A_Pioche
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, id_tuile_utilisee)
            )
            nb_tuiles = cursor.fetchone()[0]
            if nb_tuiles == 0:
                # Supprimer la tuile de la pioche
                cursor.execute(
                    """
                    DELETE FROM A_Pioche
                    WHERE idP = %s AND idT = %s
                    """,
                    (id_pioche, id_tuile_utilisee)
                )

                # Récupérer toutes les tuiles de jeu disponibles
                cursor.execute(
                    """
                    SELECT idT FROM Tuile
                    WHERE typeT = 'jeu' AND idT BETWEEN 1 AND 63
                    AND idT NOT IN (
                        SELECT idT FROM A_Pioche WHERE idP = %s
                    )
                    """,
                    (id_pioche,)
                )
                tuiles_disponibles = [row[0] for row in cursor.fetchall()]
                if not tuiles_disponibles:
                    print("[DEBUG MODEL] Aucune tuile disponible pour remplacement")
                    return False  # Plus de tuiles disponibles

                # Sélectionner une nouvelle tuile aléatoire
                nouvelle_tuile = random.choice(tuiles_disponibles)
                print("[DEBUG MODEL] Nouvelle tuile sélectionnée:", nouvelle_tuile)

                # Insérer la nouvelle tuile à la même position (pioche_idx)
                cursor.execute(
                    """
                    INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte)
                    VALUES (%s, %s, %s)
                    """,
                    (id_pioche, nouvelle_tuile, 1)
                )
                print("[DEBUG MODEL] Tuile remplacée: idT=", nouvelle_tuile, "à pioche_idx=", pioche_idx)

            connexion.commit()
            return True
    except Exception as e:
        print("[DEBUG MODEL] Erreur remplacement tuile pioche:", str(e))
        connexion.rollback()
        raise

def recharger_tuile(connexion, id_partie, ligne, colonne, index_tuile, pioche_idx):
    """
    Place une tuile de la pioche sur la grille et remplace la tuile utilisée dans la pioche
    par une nouvelle tuile de jeu aléatoire, différente des autres tuiles dans la pioche.
    - id_partie : ID de la partie
    - ligne : Numéro de ligne dans la grille (1 à taille)
    - colonne : Numéro de colonne dans la grille (1 à taille)
    - index_tuile : ID de la tuile à placer
    - pioche_idx : Index de la tuile dans la pioche (1 à 5)
    """
    try:
        with connexion.cursor() as cursor:
            # Récupérer idGrille et taille
            cursor.execute(
                """
                SELECT p.idgrille, g.dimension AS n
                FROM Partie p
                JOIN Grille g ON p.idgrille = g.idgrille
                WHERE p.idpartie = %s
                """,
                (id_partie,)
            )
            result = cursor.fetchone()
            if not result:
                raise ValueError("Partie introuvable.")
            id_grille, taille = result
            print("[DEBUG MODEL] idGrille:", id_grille, "Taille:", taille)

            # Récupérer idP à partir de la table Pioche
            cursor.execute(
                """
                SELECT idP FROM Pioche WHERE idPartie = %s
                """,
                (id_partie,)
            )
            result = cursor.fetchone()
            if not result:
                raise ValueError("Pioche introuvable pour cette partie.")
            id_pioche = result[0]
            print("[DEBUG MODEL] idP:", id_pioche)

            # Vérifier que la tuile est disponible dans la pioche
            cursor.execute(
                """
                SELECT nb_tuiles_decouverte
                FROM A_Pioche
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, index_tuile)
            )
            result = cursor.fetchone()
            if not result or result[0] <= 0:
                raise ValueError("Tuile non disponible dans la pioche.")
            print("[DEBUG MODEL] Tuile disponible: idT=", index_tuile)

            # Vérifier que la position est valide
            if ligne < 1 or ligne > taille or colonne < 1 or colonne > taille:
                raise ValueError(f"Position invalide: ligne={ligne}, colonne={colonne}")
            if ligne == 0 or colonne == 0:
                raise ValueError("Impossible de placer une tuile sur une contrainte.")

            # Calculer l'index de dimension pour la grille
            dimension_idx = (2 * taille) + ((ligne - 1) * taille) + (colonne - 1)
            print("[DEBUG MODEL] Dimension_idx calculé:", dimension_idx)

            # Vérifier si la cellule est vide
            cursor.execute(
                """
                SELECT idT FROM Contient
                WHERE idGrille = %s AND dimension = %s
                """,
                (id_grille, dimension_idx)
            )
            if cursor.fetchone():
                raise ValueError("Cellule déjà occupée.")

            # Placer la tuile sur la grille
            cursor.execute(
                """
                INSERT INTO Contient (idgrille, idT, dimension)
                VALUES (%s, %s, %s)
                """,
                (id_grille, index_tuile, dimension_idx)
            )
            print("[DEBUG MODEL] Tuile placée: idT=", index_tuile, "à dimension=", dimension_idx)

            # Décrémenter la quantité de la tuile utilisée dans la pioche
            cursor.execute(
                """
                UPDATE A_Pioche
                SET nb_tuiles_decouverte = nb_tuiles_decouverte - 1
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, index_tuile)
            )

            # Vérifier si la tuile est épuisée
            cursor.execute(
                """
                SELECT nb_tuiles_decouverte
                FROM A_Pioche
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, index_tuile)
            )
            nb_tuiles = cursor.fetchone()[0]
            if nb_tuiles == 0:
                # Supprimer la tuile de la pioche
                cursor.execute(
                    """
                    DELETE FROM A_Pioche
                    WHERE idP = %s AND idT = %s
                    """,
                    (id_pioche, index_tuile)
                )
                print("[DEBUG MODEL] Tuile supprimée de la pioche: idT=", index_tuile)

                # Récupérer les tuiles de jeu disponibles (exclure celles déjà dans la pioche)
                cursor.execute(
                    """
                    SELECT idT FROM Tuile
                    WHERE typeT = 'jeu' AND idT BETWEEN 1 AND 63
                    AND idT NOT IN (
                        SELECT idT FROM A_Pioche WHERE idP = %s
                    )
                    """,
                    (id_pioche,)
                )
                tuiles_disponibles = [row[0] for row in cursor.fetchall()]
                if not tuiles_disponibles:
                    print("[DEBUG MODEL] Aucune tuile disponible pour remplacement")
                    return {'complete': False, 'no_tiles_available': True}

                # Sélectionner une nouvelle tuile aléatoire
                nouvelle_tuile = random.choice(tuiles_disponibles)
                print("[DEBUG MODEL] Nouvelle tuile sélectionnée:", nouvelle_tuile)

                # Insérer la nouvelle tuile dans la pioche
                cursor.execute(
                    """
                    INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte)
                    VALUES (%s, %s, %s)
                    """,
                    (id_pioche, nouvelle_tuile, 1)
                )
                print("[DEBUG MODEL] Nouvelle tuile insérée: idT=", nouvelle_tuile, "à pioche_idx=", pioche_idx)

            # Vérifier si la grille est pleine
            cursor.execute(
                """
                SELECT COUNT(*) FROM Contient
                WHERE idGrille = %s AND dimension >= %s AND dimension < %s
                """,
                (id_grille, 2 * taille, (2 * taille) + (taille * taille))
            )
            tuiles_jeu = cursor.fetchone()[0]
            if tuiles_jeu >= (taille * taille):
                print("[DEBUG MODEL] Grille pleine, déclenchement clôture")
                score, validations = cloturer_partie(connexion, id_partie, id_grille, taille)
                return {'complete': True, 'score': score, 'validations': validations}

            connexion.commit()
            return {'complete': False}
    except Exception as e:
        print("[DEBUG MODEL] Erreur recharger_tuile:", str(e))
        connexion.rollback()
        raise

def arreter_partie(connexion, id_partie):
    query = """
        UPDATE Partie SET etat = 'Arrêtée' WHERE idPartie = %s
    """
    execute_insert_query(connexion, query, (id_partie,))

def cloturer_partie(connexion, id_partie, id_grille, taille):
    print("[DEBUG MODEL] Clôture partie id_partie:", id_partie)
    try:
        with connexion.cursor() as cursor:
            # Retrieve constraint tiles
            cursor.execute(
                """
                SELECT idT, dimension
                FROM Contient
                WHERE idGrille = %s AND dimension < %s
                """,
                (id_grille, taille * 2)  # Constraints have dimension < 2 * taille
            )
            contraintes = cursor.fetchall()
            validations = {'lignes': {}, 'colonnes': {}}
            score = 0

            # Validate constraints
            for c in contraintes:
                id_tuile, dimension_idx = c
                if dimension_idx < taille:  # Contraintes de colonnes
                    colonne = dimension_idx
                    validations['colonnes'][colonne] = {'idT': id_tuile, 'valide': False}
                    # Calculer les dimensions correspondant à cette colonne
                    dimension_start = (2 * taille) + (taille * colonne)
                    dimension_end = dimension_start + taille
                    cursor.execute(
                        """
                        SELECT COUNT(*) FROM Contient
                        WHERE idGrille = %s AND dimension >= %s AND dimension < %s AND idT IN (
                            SELECT idT FROM A_Pour_Element WHERE idE IN (
                                SELECT idE FROM Concerne WHERE idT = %s
                            )
                        )
                        """,
                        (id_grille, dimension_start, dimension_end, id_tuile)
                    )
                    if cursor.fetchone()[0] >= 1:
                        validations['colonnes'][colonne]['valide'] = True
                        score += 1
                else:  # Contraintes de lignes
                    ligne = dimension_idx - taille
                    validations['lignes'][ligne] = {'idT': id_tuile, 'valide': False}
                    # Calculer les dimensions correspondant à cette ligne
                    dimension_positions = [(2 * taille) + (i * taille) + ligne for i in range(taille)]
                    cursor.execute(
                        """
                        SELECT COUNT(*) FROM Contient
                        WHERE idGrille = %s AND dimension = ANY(%s) AND idT IN (
                            SELECT idT FROM A_Pour_Element WHERE idE IN (
                                SELECT idE FROM Concerne WHERE idT = %s
                            )
                        )
                        """,
                        (id_grille, dimension_positions, id_tuile)
                    )
                    if cursor.fetchone()[0] >= 1:
                        validations['lignes'][ligne]['valide'] = True
                        score += 1

            # Update Partie
            cursor.execute(
                """
                UPDATE Partie
                SET etat = 'Terminée', score = %s
                WHERE idPartie = %s
                """,
                (score, id_partie)
            )

            # Update Classement
            cursor.execute(
                """
                SELECT g.dimension, g.niveau
                FROM Partie p
                JOIN Grille g ON p.idgrille = g.idgrille
                WHERE p.idPartie = %s
                """,
                (id_partie,)
            )
            taille_grille, difficulte = cursor.fetchone()
            cursor.execute(
                """
                INSERT INTO Classement (nom, taille_grille_associee, niveau)
                VALUES (%s, %s, %s)
                ON CONFLICT DO NOTHING
                """,
                (f"Classement_{taille_grille}_{difficulte}", taille_grille, difficulte)
            )
            connexion.commit()
            return score, validations
    except Exception as e:
        print("[DEBUG MODEL] Erreur clôture partie:", str(e))
        connexion.rollback()
        raise

def get_classement(connexion, taille, difficulte):
    query = """
        SELECT p.idJoueur, p.score
        FROM Partie p
        JOIN Grille g ON p.idgrille = g.idgrille
        WHERE p.etat = 'Terminée' AND g.dimension = %s AND g.niveau = %s
        ORDER BY p.score DESC
    """
    result = execute_select_query(connexion, query, (taille, difficulte.lower()))
    total_joueurs = len(set(r['idjoueur'] for r in result))
    return {'total_joueurs': total_joueurs, 'scores': result}

def get_partie(connexion, id_partie):
    query = """
        SELECT 
            p.idpartie AS idPartie, 
            p.date_debut, 
            p.etat, 
            p.score, 
            p.idjoueur AS idJoueur, 
            p.idgrille AS idGrille, 
            g.dimension AS n, 
            g.niveau AS difficulte,
            g.dimension,
            g.niveau
        FROM Partie p
        JOIN Grille g ON p.idgrille = g.idgrille
        WHERE p.idpartie = %s
    """
    try:
        result = execute_select_query(connexion, query, (id_partie,))
        if result:
            grille_query = """
                SELECT c.idt AS idTuile, c.dimension
                FROM Contient c
                WHERE c.idgrille = %s
            """
            grille_result = execute_select_query(connexion, grille_query, (result[0]['idgrille'],))
            result[0]['grille'] = grille_result
            return result[0]
        return None
    except Exception as e:
        logger.error(f"Erreur get_partie: {str(e)}")
        return None'''

#jeu  
def create_grille(connexion, id_grille, taille, difficulte):
    try:
        grille_query = """
            INSERT INTO Grille (idgrille, dimension, niveau)
            VALUES (%s, %s, %s)
        """
        execute_insert_query(connexion, grille_query, (id_grille, taille, difficulte.lower()))
        print("[DEBUG MODEL] Grille créée: idGrille=", id_grille)
        return True
    except Exception as e:
        logger.error(f"Erreur lors de la création de la grille: {str(e)}")
        connexion.rollback()
        raise e

def create_pioche(connexion, id_partie, taille):
    try:
        with connexion.cursor() as cursor:
            # Générer un idP unique pour la table Pioche
            id_pioche = incrementeId(connexion, 'idP', 'Pioche')
            if id_pioche is None:
                raise ValueError("Échec de la génération de l'ID de pioche.")
            print("[DEBUG MODEL] idP généré:", id_pioche)

            # Insérer une entrée dans la table Pioche associée à id_partie
            pioche_query = """
                INSERT INTO Pioche (idP, idPartie)
                VALUES (%s, %s)
            """
            cursor.execute(pioche_query, (id_pioche, id_partie))
            print("[DEBUG MODEL] Pioche insérée: idP=", id_pioche, "idPartie=", id_partie)

            # Récupérer toutes les tuiles de jeu
            cursor.execute(
                "SELECT idT FROM Tuile WHERE typeT = 'jeu' AND idT BETWEEN 1 AND 63"
            )
            tuiles_jeu = [row[0] for row in cursor.fetchall()]
            print("[DEBUG MODEL] Tuiles de jeu récupérées:", len(tuiles_jeu))

            # Sélectionner aléatoirement 5 tuiles
            tuiles_selectionnees = random.sample(tuiles_jeu, 5)
            print("[DEBUG MODEL] Tuiles sélectionnées aléatoirement:", tuiles_selectionnees)

            # Insérer chaque tuile sélectionnée dans A_Pioche avec l'idP généré
            for tuile_id in tuiles_selectionnees:
                cursor.execute(
                    """
                    INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte)
                    VALUES (%s, %s, %s)
                    """,
                    (id_pioche, tuile_id, 1)  # Chaque tuile a une quantité de 1
                )
                print("[DEBUG MODEL] Tuile insérée dans A_Pioche: idP=", id_pioche, "idT=", tuile_id)

            print("[DEBUG MODEL] Pioche créée pour idPartie=", id_partie)
            connexion.commit()
            return True
    except Exception as e:
        logger.error(f"Erreur lors de la création de la pioche: {str(e)}")
        connexion.rollback()
        raise e

def corriger_contraintes_partie(connexion, id_partie):
    print("[DEBUG MODEL] Correction contraintes pour id_partie:", id_partie)
    try:
        with connexion.cursor() as cursor:
            # Retrieve idGrille and difficulte
            cursor.execute("SELECT idgrille, difficulte FROM Partie WHERE idpartie = %s", (id_partie,))
            result = cursor.fetchone()
            if not result:
                print("[DEBUG MODEL] Partie non trouvée:", id_partie)
                return False
            id_grille, difficulte = result

            # Retrieve dimension
            cursor.execute("SELECT dimension FROM Grille WHERE idgrille = %s", (id_grille,))
            taille = cursor.fetchone()[0]
            if not taille:
                print("[DEBUG MODEL] Grille non trouvée pour id_grille:", id_grille)
                return False
            print("[DEBUG MODEL] Taille grille:", taille)

            # Retrieve constraint tiles
            cursor.execute(
                "SELECT idT FROM Tuile WHERE typeT = 'contrainte' AND idT BETWEEN 101 AND 164"
            )
            tuiles_contraintes = [row[0] for row in cursor.fetchall()]
            if not tuiles_contraintes:
                print("[DEBUG MODEL] Aucune tuile contrainte disponible")
                return False
            random.shuffle(tuiles_contraintes)
            print("[DEBUG MODEL] Tuiles contraintes:", tuiles_contraintes)

            # Delete existing constraint tiles (where dimension indicates constraints)
            cursor.execute(
                """
                DELETE FROM Contient
                WHERE idgrille = %s AND dimension < %s
                """,
                (id_grille, taille * 2)  # Constraints have dimension < 2 * taille
            )
            print("[DEBUG MODEL] Tuiles contraintes supprimées")

            # Insert new constraint tiles
            for idx in range(taille):
                id_tuile = tuiles_contraintes[idx]
                dimension_idx = idx  # Index pour les colonnes
                cursor.execute(
                    """
                    INSERT INTO Contient (idgrille, idT, dimension)
                    VALUES (%s, %s, %s)
                    """,
                    (id_grille, id_tuile, dimension_idx)
                )
                print("[DEBUG MODEL] Tuile contrainte placée (colonne): idT=", id_tuile, "à dimension=", dimension_idx)
            
            for idx in range(taille):
                id_tuile = tuiles_contraintes[taille + idx]
                dimension_idx = taille + idx  # Index pour les lignes
                cursor.execute(
                    """
                    INSERT INTO Contient (idgrille, idT, dimension)
                    VALUES (%s, %s, %s)
                    """,
                    (id_grille, id_tuile, dimension_idx)
                )
                print("[DEBUG MODEL] Tuile contrainte placée (ligne): idT=", id_tuile, "à dimension=", dimension_idx)

            connexion.commit()
            return True
    except Exception as e:
        print("[DEBUG MODEL] Erreur correction contraintes:", str(e))
        connexion.rollback()
        return False

def get_grille_by_partie(connexion, id_grille):
    print("[DEBUG MODEL] Chargement grille pour id_grille:", id_grille)
    try:
        with connexion.cursor() as cursor:
            cursor.execute(
                "SELECT dimension FROM Grille WHERE idgrille = %s",
                (id_grille,)
            )
            result = cursor.fetchone()
            if not result or result[0] is None:
                print("[DEBUG MODEL] Grille non trouvée pour id_grille:", id_grille)
                return []
            taille = result[0]
            print("[DEBUG MODEL] Dimension de la grille:", taille)

            cursor.execute(
                """
                SELECT c.idT AS idc, c.dimension
                FROM Contient c
                WHERE c.idGrille = %s
                """,
                (id_grille,)
            )
            tuiles = cursor.fetchall()
            print("[DEBUG MODEL] Tuiles récupérées pour la grille:", tuiles)

            grille = []
            for i in range(taille + 1):
                for j in range(taille + 1):
                    cellule = {
                        'idgrille': id_grille,
                        'num_ligne': i,
                        'num_colonne': j,
                        'idc': None,
                        'taille': taille
                    }
                    for tuile in tuiles:
                        dimension_idx = tuile[1]
                        if i == 0 and j > 0 and dimension_idx == (j - 1):
                            cellule['idc'] = tuile[0]
                            print("[DEBUG MODEL] Contrainte colonne: idT=", tuile[0], "dimension=", dimension_idx)
                            break
                        elif j == 0 and i > 0 and dimension_idx == (taille + i - 1):
                            cellule['idc'] = tuile[0]
                            print("[DEBUG MODEL] Contrainte ligne: idT=", tuile[0], "dimension=", dimension_idx)
                            break
                        elif i > 0 and j > 0:
                            expected_dimension = (2 * taille) + ((i - 1) * taille) + (j - 1)
                            if dimension_idx == expected_dimension:
                                cellule['idc'] = tuile[0]
                                print("[DEBUG MODEL] Tuile jeu: idT=", tuile[0], "dimension=", dimension_idx)
                                break
                    grille.append(cellule)
            print("[DEBUG MODEL] Grille retournée:", grille)
            return grille
    except Exception as e:
        print("[DEBUG MODEL] Erreur chargement grille:", str(e))
        raise

def get_pioche_by_partie(connexion, id_partie):
    query = """
        SELECT ap.idT AS id, ap.nb_tuiles_decouverte AS nb
        FROM A_Pioche ap
        JOIN Pioche p ON ap.idP = p.idP
        WHERE p.idPartie = %s
    """
    result = execute_select_query(connexion, query, (id_partie,))
    return result if result else []

def placer_tuile(connexion, id_partie, ligne, colonne, index_tuile):
    try:
        with connexion.cursor() as cursor:
            cursor.execute(
                """
                SELECT p.idgrille, g.dimension AS n
                FROM Partie p
                JOIN Grille g ON p.idgrille = g.idgrille
                WHERE p.idpartie = %s
                """,
                (id_partie,)
            )
            result = cursor.fetchone()
            if not result:
                raise ValueError("Partie introuvable.")
            id_grille, taille = result

            cursor.execute(
                """
                SELECT idP FROM Pioche WHERE idPartie = %s
                """,
                (id_partie,)
            )
            result = cursor.fetchone()
            if not result:
                raise ValueError("Pioche introuvable pour cette partie.")
            id_pioche = result[0]

            cursor.execute(
                """
                SELECT nb_tuiles_decouverte
                FROM A_Pioche
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, index_tuile)
            )
            result = cursor.fetchone()
            if not result or result[0] <= 0:
                raise ValueError("Tuile non disponible dans la pioche.")

            dimension_idx = (2 * taille) + ((ligne - 1) * taille) + (colonne - 1)

            cursor.execute(
                """
                SELECT idT FROM Contient
                WHERE idGrille = %s AND dimension = %s
                """,
                (id_grille, dimension_idx)
            )
            if cursor.fetchone():
                raise ValueError("Cellule déjà occupée.")

            if ligne == 0 or colonne == 0:
                raise ValueError("Impossible de placer une tuile sur une contrainte.")

            cursor.execute(
                """
                INSERT INTO Contient (idgrille, idT, dimension)
                VALUES (%s, %s, %s)
                """,
                (id_grille, index_tuile, dimension_idx)
            )

            cursor.execute(
                """
                SELECT COUNT(*) FROM Contient
                WHERE idGrille = %s AND dimension >= %s AND dimension < %s
                """,
                (id_grille, 2 * taille, (2 * taille) + (taille * taille))
            )
            tuiles_jeu = cursor.fetchone()[0]
            if tuiles_jeu >= (taille * taille):
                print("[DEBUG MODEL] Grille pleine, déclenchement clôture")
                score, validations = cloturer_partie(connexion, id_partie, id_grille, taille)
                return {'complete': True, 'score': score, 'validations': validations}
            
            connexion.commit()
            return {'complete': False}
    except Exception as e:
        logger.error(f"Erreur lors du placement de la tuile: {str(e)}")
        connexion.rollback()
        raise

def remplacer_tuile_pioche(connexion, id_partie, id_tuile_utilisee, pioche_idx):
    """
    Remplace une tuile utilisée dans la pioche par une nouvelle tuile aléatoire.
    - id_partie : ID de la partie
    - id_tuile_utilisee : ID de la tuile qui a été placée
    - pioche_idx : Index de la tuile dans la pioche (1 à 5)
    """
    try:
        with connexion.cursor() as cursor:
            # Récupérer idP à partir de la table Pioche
            cursor.execute(
                """
                SELECT idP FROM Pioche WHERE idPartie = %s
                """,
                (id_partie,)
            )
            result = cursor.fetchone()
            if not result:
                raise ValueError("Pioche introuvable pour cette partie.")
            id_pioche = result[0]

            # Décrémenter la quantité de la tuile utilisée
            cursor.execute(
                """
                UPDATE A_Pioche
                SET nb_tuiles_decouverte = nb_tuiles_decouverte - 1
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, id_tuile_utilisee)
            )

            # Vérifier si la tuile est épuisée (nb_tuiles_decouverte = 0)
            cursor.execute(
                """
                SELECT nb_tuiles_decouverte
                FROM A_Pioche
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, id_tuile_utilisee)
            )
            nb_tuiles = cursor.fetchone()[0]
            if nb_tuiles == 0:
                # Supprimer la tuile de la pioche
                cursor.execute(
                    """
                    DELETE FROM A_Pioche
                    WHERE idP = %s AND idT = %s
                    """,
                    (id_pioche, id_tuile_utilisee)
                )

                # Récupérer toutes les tuiles de jeu disponibles
                cursor.execute(
                    """
                    SELECT idT FROM Tuile
                    WHERE typeT = 'jeu' AND idT BETWEEN 1 AND 63
                    AND idT NOT IN (
                        SELECT idT FROM A_Pioche WHERE idP = %s
                    )
                    """,
                    (id_pioche,)
                )
                tuiles_disponibles = [row[0] for row in cursor.fetchall()]
                if not tuiles_disponibles:
                    print("[DEBUG MODEL] Aucune tuile disponible pour remplacement")
                    return False  # Plus de tuiles disponibles

                # Sélectionner une nouvelle tuile aléatoire
                nouvelle_tuile = random.choice(tuiles_disponibles)
                print("[DEBUG MODEL] Nouvelle tuile sélectionnée:", nouvelle_tuile)

                # Insérer la nouvelle tuile à la même position (pioche_idx)
                cursor.execute(
                    """
                    INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte)
                    VALUES (%s, %s, %s)
                    """,
                    (id_pioche, nouvelle_tuile, 1)
                )
                print("[DEBUG MODEL] Tuile remplacée: idT=", nouvelle_tuile, "à pioche_idx=", pioche_idx)

            connexion.commit()
            return True
    except Exception as e:
        print("[DEBUG MODEL] Erreur remplacement tuile pioche:", str(e))
        connexion.rollback()
        raise

def recharger_tuile(connexion, id_partie, ligne, colonne, index_tuile, pioche_idx):
    """
    Place une tuile de la pioche sur la grille et remplace la tuile utilisée dans la pioche
    par une nouvelle tuile de jeu aléatoire, différente des autres tuiles dans la pioche.
    - id_partie : ID de la partie
    - ligne : Numéro de ligne dans la grille (1 à taille)
    - colonne : Numéro de colonne dans la grille (1 à taille)
    - index_tuile : ID de la tuile à placer
    - pioche_idx : Index de la tuile dans la pioche (1 à 5)
    """
    try:
        with connexion.cursor() as cursor:
            # Récupérer idGrille et taille
            cursor.execute(
                """
                SELECT p.idgrille, g.dimension AS n
                FROM Partie p
                JOIN Grille g ON p.idgrille = g.idgrille
                WHERE p.idpartie = %s
                """,
                (id_partie,)
            )
            result = cursor.fetchone()
            if not result:
                raise ValueError("Partie introuvable.")
            id_grille, taille = result
            print("[DEBUG MODEL] idGrille:", id_grille, "Taille:", taille)

            # Récupérer idP à partir de la table Pioche
            cursor.execute(
                """
                SELECT idP FROM Pioche WHERE idPartie = %s
                """,
                (id_partie,)
            )
            result = cursor.fetchone()
            if not result:
                raise ValueError("Pioche introuvable pour cette partie.")
            id_pioche = result[0]
            print("[DEBUG MODEL] idP:", id_pioche)

            # Vérifier que la tuile est disponible dans la pioche
            cursor.execute(
                """
                SELECT nb_tuiles_decouverte
                FROM A_Pioche
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, index_tuile)
            )
            result = cursor.fetchone()
            if not result or result[0] <= 0:
                raise ValueError("Tuile non disponible dans la pioche.")
            print("[DEBUG MODEL] Tuile disponible: idT=", index_tuile)

            # Vérifier que la position est valide
            if ligne < 1 or ligne > taille or colonne < 1 or colonne > taille:
                raise ValueError(f"Position invalide: ligne={ligne}, colonne={colonne}")
            if ligne == 0 or colonne == 0:
                raise ValueError("Impossible de placer une tuile sur une contrainte.")

            # Calculer l'index de dimension pour la grille
            dimension_idx = (2 * taille) + ((ligne - 1) * taille) + (colonne - 1)
            print("[DEBUG MODEL] Dimension_idx calculé:", dimension_idx)

            # Vérifier si la cellule est vide
            cursor.execute(
                """
                SELECT idT FROM Contient
                WHERE idGrille = %s AND dimension = %s
                """,
                (id_grille, dimension_idx)
            )
            if cursor.fetchone():
                raise ValueError("Cellule déjà occupée.")

            # Placer la tuile sur la grille
            cursor.execute(
                """
                INSERT INTO Contient (idgrille, idT, dimension)
                VALUES (%s, %s, %s)
                """,
                (id_grille, index_tuile, dimension_idx)
            )
            print("[DEBUG MODEL] Tuile placée: idT=", index_tuile, "à dimension=", dimension_idx)

            # Insérer dans la table Tour
            cursor.execute(
                """
                SELECT COUNT(*) FROM Tour WHERE idPartie = %s
                """,
                (id_partie,)
            )
            num_tour = cursor.fetchone()[0] + 1
            print("[DEBUG MODEL] Numéro de tour:", num_tour)

            try:
                cursor.execute(
                    """
                    INSERT INTO Tour (idPartie, num_tour, dimension_grille, idT)
                    VALUES (%s, %s, %s, %s)
                    """,
                    (id_partie, num_tour, dimension_idx, index_tuile)
                )
                print("[DEBUG MODEL] Tour inséré: idPartie=", id_partie, "num_tour=", num_tour, "dimension_grille=", dimension_idx, "idT=", index_tuile)
            except psycopg.Error as e:
                print("[DEBUG MODEL] Erreur insertion Tour:", str(e))
                connexion.rollback()
                raise

            # Décrémenter la quantité de la tuile utilisée dans la pioche
            cursor.execute(
                """
                UPDATE A_Pioche
                SET nb_tuiles_decouverte = nb_tuiles_decouverte - 1
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, index_tuile)
            )

            # Vérifier si la tuile est épuisée
            cursor.execute(
                """
                SELECT nb_tuiles_decouverte
                FROM A_Pioche
                WHERE idP = %s AND idT = %s
                """,
                (id_pioche, index_tuile)
            )
            nb_tuiles = cursor.fetchone()[0]
            if nb_tuiles == 0:
                # Supprimer la tuile de la pioche
                cursor.execute(
                    """
                    DELETE FROM A_Pioche
                    WHERE idP = %s AND idT = %s
                    """,
                    (id_pioche, index_tuile)
                )
                print("[DEBUG MODEL] Tuile supprimée de la pioche: idT=", index_tuile)

                # Récupérer les tuiles de jeu disponibles (exclure celles déjà dans la pioche)
                cursor.execute(
                    """
                    SELECT idT FROM Tuile
                    WHERE typeT = 'jeu' AND idT BETWEEN 1 AND 63
                    AND idT NOT IN (
                        SELECT idT FROM A_Pioche WHERE idP = %s
                    )
                    """,
                    (id_pioche,)
                )
                tuiles_disponibles = [row[0] for row in cursor.fetchall()]
                if not tuiles_disponibles:
                    print("[DEBUG MODEL] Aucune tuile disponible pour remplacement")
                    return {'complete': False, 'no_tiles_available': True}

                # Sélectionner une nouvelle tuile aléatoire
                nouvelle_tuile = random.choice(tuiles_disponibles)
                print("[DEBUG MODEL] Nouvelle tuile sélectionnée:", nouvelle_tuile)

                # Insérer la nouvelle tuile dans la pioche
                cursor.execute(
                    """
                    INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte)
                    VALUES (%s, %s, %s)
                    """,
                    (id_pioche, nouvelle_tuile, 1)
                )
                print("[DEBUG MODEL] Nouvelle tuile insérée: idT=", nouvelle_tuile, "à pioche_idx=", pioche_idx)

            # Vérifier si la grille est pleine
            cursor.execute(
                """
                SELECT COUNT(*) FROM Contient
                WHERE idGrille = %s AND dimension >= %s AND dimension < %s
                """,
                (id_grille, 2 * taille, (2 * taille) + (taille * taille))
            )
            tuiles_jeu = cursor.fetchone()[0]
            if tuiles_jeu >= (taille * taille):
                print("[DEBUG MODEL] Grille pleine, déclenchement clôture")
                score, validations = cloturer_partie(connexion, id_partie, id_grille, taille)
                return {'complete': True, 'score': score, 'validations': validations}

            connexion.commit()
            return {'complete': False}
    except Exception as e:
        print("[DEBUG MODEL] Erreur recharger_tuile:", str(e))
        connexion.rollback()
        raise

def arreter_partie(connexion, id_partie):
    query = """
        UPDATE Partie SET etat = 'Arrêtée' WHERE idPartie = %s
    """
    execute_insert_query(connexion, query, (id_partie,))


def get_classement(connexion, taille, difficulte):
    query = """
        SELECT p.idJoueur, p.score
        FROM Partie p
        JOIN Grille g ON p.idgrille = g.idgrille
        WHERE p.etat = 'Terminée' AND g.dimension = %s AND g.niveau = %s
        ORDER BY p.score DESC
    """
    result = execute_select_query(connexion, query, (taille, difficulte.lower()))
    total_joueurs = len(set(r['idjoueur'] for r in result))
    return {'total_joueurs': total_joueurs, 'scores': result}

def get_partie(connexion, id_partie):
    query = """
        SELECT 
            p.idpartie AS idPartie, 
            p.date_debut, 
            p.etat, 
            p.score, 
            p.idjoueur AS idJoueur, 
            p.idgrille AS idGrille, 
            g.dimension AS n, 
            g.niveau AS difficulte,
            g.dimension,
            g.niveau
        FROM Partie p
        JOIN Grille g ON p.idgrille = g.idgrille
        WHERE p.idpartie = %s
    """
    try:
        result = execute_select_query(connexion, query, (id_partie,))
        if result:
            grille_query = """
                SELECT c.idt AS idTuile, c.dimension
                FROM Contient c
                WHERE c.idgrille = %s
            """
            grille_result = execute_select_query(connexion, grille_query, (result[0]['idgrille'],))
            result[0]['grille'] = grille_result
            return result[0]
        return None
    except Exception as e:
        logger.error(f"Erreur get_partie: {str(e)}")
        return None

#calculer le score
# Définir le dictionnaire elements au niveau global (basé sur la table Element)
elements = {
    1: 'Kraken',
    2: 'Dragon',
    3: 'Maelstrom',
    4: 'Epave',
    5: 'Sable',
    6: 'Rocher'
}

# Prédicats pour les contraintes (inchangés)
def contrainte_elements_presents_absents(contrainte_dict, distribution):
    """
    Vérifie la présence ou l'absence d'éléments selon le nombre d'instances spécifié.
    contrainte_dict : {élément: nb_instances_attendu, ...}
    distribution : {élément: nb_instances_réel, ...}
    """
    for element, nb_attendu in contrainte_dict.items():
        nb_reel = distribution.get(element, 0)
        if nb_attendu == 0 and nb_reel > 0:
            print(f"[DEBUG] Échec: {element} interdit mais présent ({nb_reel})")
            return False
        elif nb_attendu > 0 and nb_reel != nb_attendu:  # On vérifie l'égalité exacte
            print(f"[DEBUG] Échec: {element} requis exactement {nb_attendu} fois, mais trouvé {nb_reel}")
            return False
    print(f"[DEBUG] Présence/Absence validée: attentes={contrainte_dict}, distribution={distribution}")
    return True

def contrainte_element_majoritaire(contrainte_dict, distribution):
    """
    Vérifie si un élément est strictement majoritaire.
    contrainte_dict : {élément: None}
    distribution : {élément: nb_instances, ...}
    """
    element = list(contrainte_dict.keys())[0]
    if element not in distribution or distribution[element] == 0:
        print(f"[DEBUG] Échec: {element} majoritaire requis mais absent")
        return False
    count_element = distribution[element]
    for el, count in distribution.items():
        if el != element and count >= count_element:
            print(f"[DEBUG] Échec: {element} ({count_element}) n'est pas majoritaire, {el} a {count}")
            return False
    print(f"[DEBUG] {element} est majoritaire ({count_element})")
    return True

def contrainte_nb_elts_exact(contrainte_dict, distribution):
    """
    Vérifie le nombre total d'éléments (indépendamment du type).
    contrainte_dict : {'Nb_Elts_Exact': nombre}
    distribution : {élément: nb_instances, ...}
    """
    required_count = contrainte_dict['Nb_Elts_Exact']
    total_count = sum(distribution.values())
    print(f"[DEBUG] Vérification Nb_Elts_Exact: requis={required_count}, total={total_count}")
    return total_count == required_count

def contrainte_nb_diff_elts(contrainte_dict, distribution):
    """
    Vérifie le nombre d'éléments distincts présents.
    contrainte_dict : {'Nb_Diff_Elts': nombre}
    distribution : {élément: nb_instances, ...}
    """
    required_distinct = contrainte_dict['Nb_Diff_Elts']
    distinct_count = len([el for el, count in distribution.items() if count > 0])
    print(f"[DEBUG] Vérification Nb_Diff_Elts: requis={required_distinct}, distinct={distinct_count}")
    return distinct_count == required_distinct

def contrainte_nb_elt_fix_exact(contrainte_dict, distribution):
    """
    Vérifie si au moins un élément apparaît un nombre exact de fois.
    contrainte_dict : {'Nb_Elt_Fix_Exact': nombre}
    distribution : {élément: nb_instances, ...}
    """
    required_count = contrainte_dict['Nb_Elt_Fix_Exact']
    for element, count in distribution.items():
        if count == required_count:
            print(f"[DEBUG] Nb_Elt_Fix_Exact validé: {element} a exactement {required_count}")
            return True
    print(f"[DEBUG] Échec Nb_Elt_Fix_Exact: aucun élément n'a exactement {required_count}")
    return False

# Fonction principale pour clôturer la partie
def cloturer_partie(connexion, id_partie, id_grille, taille):
    print(f"[DEBUG] Début clôture partie pour id_partie={id_partie}, id_grille={id_grille}, taille={taille}")
    try:
        with connexion.cursor() as cursor:
            # 1. Récupérer les contraintes pour les colonnes (dimension < taille)
            cursor.execute("""
                SELECT c.idT, c.dimension, tc.nb_points, tc.idContrainte, 
                       cn.typeCN, cn.nb_elements, cn.libelle
                FROM Contient c
                JOIN Tuile_Contrainte tc ON c.idT = tc.idT
                LEFT JOIN Contrainte_Nombre cn ON tc.idContrainte = cn.idContrainte
                WHERE c.idGrille = %s AND c.dimension < %s
                ORDER BY c.dimension
            """, (id_grille, taille))
            contraintes_colonnes = cursor.fetchall()
            print(f"[DEBUG] Contraintes colonnes récupérées (total: {len(contraintes_colonnes)}):")
            for c in contraintes_colonnes:
                print(f"[DEBUG] Colonne {c[1]}: idT={c[0]}, nb_points={c[2]}, type={c[4] or 'Élément'}, libelle={c[6]}")

            # 2. Récupérer les contraintes pour les lignes (dimension >= taille et < 2*taille)
            cursor.execute("""
                SELECT c.idT, c.dimension, tc.nb_points, tc.idContrainte, 
                       cn.typeCN, cn.nb_elements, cn.libelle
                FROM Contient c
                JOIN Tuile_Contrainte tc ON c.idT = tc.idT
                LEFT JOIN Contrainte_Nombre cn ON tc.idContrainte = cn.idContrainte
                WHERE c.idGrille = %s AND c.dimension >= %s AND c.dimension < %s
                ORDER BY c.dimension
            """, (id_grille, taille, 2 * taille))
            contraintes_lignes = cursor.fetchall()
            print(f"[DEBUG] Contraintes lignes récupérées (total: {len(contraintes_lignes)}):")
            for c in contraintes_lignes:
                print(f"[DEBUG] Ligne {c[1]-taille}: idT={c[0]}, nb_points={c[2]}, type={c[4] or 'Élément'}, libelle={c[6]}")

            # 3. Récupérer toutes les tuiles "jeu" placées dans la grille et construire leur dictionnaire
            cursor.execute("""
                SELECT dimension, idT 
                FROM Contient 
                WHERE idGrille = %s AND dimension >= %s
                ORDER BY dimension
            """, (id_grille, 2 * taille))
            tuiles_placees = cursor.fetchall()
            print(f"[DEBUG] Tuiles 'jeu' placées dans la grille (total: {len(tuiles_placees)}):")
            tuiles_dict = {}  # Dictionnaire pour stocker les éléments de chaque tuile
            for t in tuiles_placees:
                dim = t[0]
                idT = t[1]
                ligne = (dim - 2 * taille) // taille
                col = (dim - 2 * taille) % taille
                print(f"[DEBUG] Position [ligne={ligne}, col={col}]: idT={idT}")
                # Récupérer les éléments de cette tuile
                cursor.execute("""
                    SELECT idE, nb_instances 
                    FROM A_Pour_Element 
                    WHERE idT = %s
                """, (idT,))
                elements_tuile = cursor.fetchall()
                elements_dict = {elements[idE]: nb for idE, nb in elements_tuile}
                tuiles_dict[(ligne, col)] = elements_dict
                print(f"[DEBUG] Éléments de la tuile idT={idT}: {elements_dict}")

            validations = {'lignes': {}, 'colonnes': {}}
            score = 0

            # Fonction pour calculer la distribution des éléments pour une ligne ou colonne
            def get_distribution(is_column, index):
                distribution = {'Kraken': 0, 'Dragon': 0, 'Maelstrom': 0, 'Epave': 0, 'Sable': 0, 'Rocher': 0}
                if is_column:
                    # Parcourir les tuiles de la colonne index
                    for ligne in range(taille):
                        if (ligne, index) in tuiles_dict:
                            for element, count in tuiles_dict[(ligne, index)].items():
                                distribution[element] += count
                else:
                    # Parcourir les tuiles de la ligne index
                    for col in range(taille):
                        if (index, col) in tuiles_dict:
                            for element, count in tuiles_dict[(index, col)].items():
                                distribution[element] += count
                print(f"[DEBUG] Distribution (is_column={is_column}, index={index}): {distribution}")
                return distribution

            # 4. Valider les contraintes des colonnes
            validated_count = 0
            for contrainte in contraintes_colonnes:
                idT, dim, points, idContrainte, typeCN, nb, libelle = contrainte
                print(f"\n[DEBUG] Vérification colonne {dim} (idT={idT}, nb_points={points}): {libelle or typeCN}")
                
                # Lister les tuiles "jeu" de cette colonne
                print(f"[DEBUG] Tuiles 'jeu' dans la colonne {dim}:")
                for ligne in range(taille):
                    if (ligne, dim) in tuiles_dict:
                        print(f"[DEBUG] Ligne {ligne}: {tuiles_dict[(ligne, dim)]}")

                # Calculer la distribution
                distribution = get_distribution(True, dim)

                # Construire le dictionnaire de contrainte
                if typeCN == 'NB_Elts_Exact':
                    contrainte_dict = {'Nb_Elts_Exact': nb}
                    valide = contrainte_nb_elts_exact(contrainte_dict, distribution)
                elif typeCN == 'NB_Diff_Elts':
                    contrainte_dict = {'Nb_Diff_Elts': nb}
                    valide = contrainte_nb_diff_elts(contrainte_dict, distribution)
                elif typeCN == 'NB_Elt_Fix_Exact':
                    contrainte_dict = {'Nb_Elt_Fix_Exact': nb}
                    valide = contrainte_nb_elt_fix_exact(contrainte_dict, distribution)
                else:  # Contrainte 'élément'
                    cursor.execute("""
                        SELECT idE, nb_instances_element 
                        FROM Concerne 
                        WHERE idContrainte = %s
                    """, (idContrainte,))
                    attentes = {elements[row[0]]: row[1] for row in cursor.fetchall()}
                    print(f"[STATS] Attentes colonne {dim}: {attentes}")
                    if not attentes:  # Majoritaire
                        cursor.execute("""
                            SELECT libelle 
                            FROM Contrainte_Nombre 
                            WHERE idContrainte = %s
                        """, (idContrainte,))
                        libelle_result = cursor.fetchone()
                        if libelle_result and 'majoritaire' in libelle_result[0].lower():
                            element_majoritaire = libelle_result[0].split()[-1]  # Ex: "Rocher majoritaire" -> "Rocher"
                            attentes = {element_majoritaire: None}
                        else:
                            attentes = {'Kraken': None}  # Fallback, à ajuster
                        valide = contrainte_element_majoritaire(attentes, distribution)
                    else:
                        valide = contrainte_elements_presents_absents(attentes, distribution)

                if valide:
                    score += points
                    validated_count += 1
                    print(f"[SCORE] +{points} points pour colonne {dim} (total: {score}, contraintes validées: {validated_count})")
                else:
                    print(f"[DEBUG] Colonne {dim} non validée")
                validations['colonnes'][dim] = {'idT': idT, 'valide': valide, 'points': points if valide else 0}

            # 5. Valider les contraintes des lignes
            for contrainte in contraintes_lignes:
                idT, dim, points, idContrainte, typeCN, nb, libelle = contrainte
                ligne_index = dim - taille
                print(f"\n[DEBUG] Vérification ligne {ligne_index} (idT={idT}, nb_points={points}): {libelle or typeCN}")
                
                # Lister les tuiles "jeu" de cette ligne
                print(f"[DEBUG] Tuiles 'jeu' dans la ligne {ligne_index}:")
                for col in range(taille):
                    if (ligne_index, col) in tuiles_dict:
                        print(f"[DEBUG] Colonne {col}: {tuiles_dict[(ligne_index, col)]}")

                # Calculer la distribution
                distribution = get_distribution(False, ligne_index)

                # Construire le dictionnaire de contrainte
                if typeCN == 'NB_Elts_Exact':
                    contrainte_dict = {'Nb_Elts_Exact': nb}
                    valide = contrainte_nb_elts_exact(contrainte_dict, distribution)
                elif typeCN == 'NB_Diff_Elts':
                    contrainte_dict = {'Nb_Diff_Elts': nb}
                    valide = contrainte_nb_diff_elts(contrainte_dict, distribution)
                elif typeCN == 'NB_Elt_Fix_Exact':
                    contrainte_dict = {'Nb_Elt_Fix_Exact': nb}
                    valide = contrainte_nb_elt_fix_exact(contrainte_dict, distribution)
                else:  # Contrainte 'élément'
                    cursor.execute("""
                        SELECT idE, nb_instances_element 
                        FROM Concerne 
                        WHERE idContrainte = %s
                    """, (idContrainte,))
                    attentes = {elements[row[0]]: row[1] for row in cursor.fetchall()}
                    print(f"[STATS] Attentes ligne {ligne_index}: {attentes}")
                    if not attentes:  # Majoritaire
                        cursor.execute("""
                            SELECT libelle 
                            FROM Contrainte_Nombre 
                            WHERE idContrainte = %s
                        """, (idContrainte,))
                        libelle_result = cursor.fetchone()
                        if libelle_result and 'majoritaire' in libelle_result[0].lower():
                            element_majoritaire = libelle_result[0].split()[-1]
                            attentes = {element_majoritaire: None}
                        else:
                            attentes = {'Kraken': None}  # Fallback
                        valide = contrainte_element_majoritaire(attentes, distribution)
                    else:
                        valide = contrainte_elements_presents_absents(attentes, distribution)

                if valide:
                    score += points
                    validated_count += 1
                    print(f"[SCORE] +{points} points pour ligne {ligne_index} (total: {score}, contraintes validées: {validated_count})")
                else:
                    print(f"[DEBUG] Ligne {ligne_index} non validée")
                validations['lignes'][ligne_index] = {'idT': idT, 'valide': valide, 'points': points if valide else 0}

            # 6. Mettre à jour la base de données
            cursor.execute("""
                UPDATE Partie 
                SET etat = 'Terminée', score = %s 
                WHERE idPartie = %s
            """, (score, id_partie))
            connexion.commit()
            print(f"[RESULTAT] Score final: {score} points, total contraintes validées: {validated_count}")
            return score, validations

    except Exception as e:
        print("[ERREUR] clôture partie:", str(e))
        connexion.rollback()
        raise