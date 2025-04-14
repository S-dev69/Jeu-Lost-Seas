from model.model_pg import execute_select_query, get_partie
import logging

logging.basicConfig(level=logging.DEBUG)
logger = logging.getLogger(__name__)

def c_jeu(GET, POST, SESSION, REQUEST_VARS):
    logger.debug("Entrée dans c_jeu")
    logger.debug(f"GET: {GET}")
    logger.debug(f"SESSION: {SESSION}")

    if 'JOUEUR' not in SESSION or SESSION['JOUEUR'] is None:
        logger.warning("Aucun joueur sélectionné, redirection vers /")
        REQUEST_VARS['redirect'] = "/"
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': 'Aucun joueur sélectionné.'}
        return 'accueil.html'

    id_partie = SESSION.get('current_partie')
    logger.debug(f"id_partie: {id_partie}")

    if id_partie is None:
        logger.warning("Aucune partie sélectionnée")
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': 'Aucune partie sélectionnée.'}
        return 'parties.html'

    partie = get_partie(SESSION['CONNEXION'], id_partie)
    logger.debug(f"Partie: {partie}")

    if not partie:
        logger.error(f"Partie {id_partie} introuvable")
        SESSION['current_partie'] = None
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': f'Partie #{id_partie} introuvable.'}
        return 'parties.html'

    REQUEST_VARS['partie'] = partie
    logger.debug("Rendu de jeu.html")
    return 'jeu.html'