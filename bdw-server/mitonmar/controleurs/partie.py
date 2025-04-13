from model.model_pg import execute_select_query, create_partie
import logging

logging.basicConfig(level=logging.DEBUG)
logger = logging.getLogger(__name__)

def c_parties(GET, POST, SESSION, REQUEST_VARS):
    logger.debug("Entrée dans c_parties")
    logger.debug(f"SESSION: {SESSION}")
    logger.debug(f"GET: {GET}")
    logger.debug(f"POST: {POST}")

    # Vérifier le joueur
    if 'JOUEUR' not in SESSION or SESSION['JOUEUR'] is None:
        logger.warning("Aucun joueur sélectionné, redirection vers /")
        REQUEST_VARS['redirect'] = "/"
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': 'Aucun joueur sélectionné.'}
        return 'accueil.html'

    id_joueur = SESSION['JOUEUR']['idJoueur']
    logger.debug(f"id_joueur: {id_joueur}")

    # Récupérer les parties
    REQUEST_VARS['parties'] = []
    try:
        query = "SELECT idPartie, date_Debut, etat, score FROM Partie WHERE idJoueur = %s"
        REQUEST_VARS['parties'] = execute_select_query(SESSION['CONNEXION'], query, (id_joueur,))
        logger.debug(f"Parties récupérées: {REQUEST_VARS['parties']}")
    except Exception as e:
        logger.error(f"Erreur récupération parties : {str(e)}")
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': f"Erreur récupération parties : {str(e)}"}

    # Sélection d'une partie
    if 'idpartie' in GET:
        id_partie = GET['idpartie'][0] if isinstance(GET['idpartie'], list) else GET['idpartie']
        logger.debug(f"idpartie reçu: {id_partie}")
        if id_partie and id_partie.isdigit():
            try:
                query = "SELECT idPartie, date_Debut, etat, score FROM Partie WHERE idPartie = %s AND idJoueur = %s"
                partie = execute_select_query(SESSION['CONNEXION'], query, (int(id_partie), id_joueur))
                if partie:
                    SESSION['current_partie'] = int(id_partie)
                    REQUEST_VARS['selection_message'] = f"Partie #{id_partie} sélectionnée."
                    REQUEST_VARS['current_partie'] = partie[0]
                else:
                    REQUEST_VARS['error_message'] = "Partie non trouvée."
                    logger.warning(f"Partie non trouvée: {id_partie}")
            except Exception as e:
                logger.error(f"Erreur sélection partie : {str(e)}")
                REQUEST_VARS['error_message'] = f"Erreur sélection partie : {str(e)}"
        else:
            REQUEST_VARS['error_message'] = "Partie invalide."
            logger.warning(f"idpartie invalide: {id_partie}")

    # Création d'une nouvelle partie
    if POST and 'bouton_creer' in POST:
        logger.debug("Tentative de création d'une nouvelle partie")
        try:
            n = int(POST['n']) if 'n' in POST and POST['n'].isdigit() else 4
            difficulte = POST.get('difficulte', 'Facile')
            niveau_contraintes = [difficulte.lower()] * (2 * n)
            logger.debug(f"Paramètres: n={n}, difficulte={difficulte}")

            id_partie = create_partie(SESSION['CONNEXION'], id_joueur, difficulte, n, niveau_contraintes)
            logger.debug(f"Partie créée: id_partie={id_partie}")

            SESSION['current_partie'] = id_partie
            REQUEST_VARS['selection_message'] = f"Partie #{id_partie} créée."
            REQUEST_VARS['current_partie'] = {'idPartie': id_partie, 'etat': 'En cours', 'score': 0}
            REQUEST_VARS['redirect'] = "/jeu"
            logger.debug("Redirection vers /jeu")
        except Exception as e:
            logger.error(f"Erreur création partie : {str(e)}", exc_info=True)
            REQUEST_VARS['error_message'] = f"Erreur création partie : {str(e)}"
            REQUEST_VARS['redirect'] = None

    logger.debug("Rendu de parties.html")
    return 'parties.html'