from model.model_pg import execute_select_query, get_partie, get_grille_by_partie, get_pioche_by_partie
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

    id_partie = None
    if 'current_partie' in SESSION and SESSION['current_partie'] is not None:
        id_partie = SESSION['current_partie']
        logger.debug(f"id_partie from SESSION: {id_partie}")
    else:
        logger.warning("Aucune partie sélectionnée")
        REQUEST_VARS['redirect'] = "/parties"
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': 'Aucune partie sélectionnée.'}
        return 'parties.html'

    logger.debug(f"Tentative de récupération de la partie {id_partie}")
    partie = get_partie(SESSION['CONNEXION'], id_partie)
    logger.debug(f"Résultat get_partie: {partie}")
    if not partie:
        logger.error(f"Partie {id_partie} introuvable")
        SESSION['current_partie'] = None
        REQUEST_VARS['redirect'] = "/parties"
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': f'Partie #{id_partie} introuvable.'}
        return 'parties.html'

    REQUEST_VARS['partie'] = partie
    logger.debug(f"Partie chargée: {partie}")

    try:
        grille = get_grille_by_partie(SESSION['CONNEXION'], id_partie)
        pioche = get_pioche_by_partie(SESSION['CONNEXION'], id_partie)
        REQUEST_VARS['grille'] = grille if grille else []
        REQUEST_VARS['pioche'] = pioche if pioche else []
        logger.debug(f"Grille: {grille}")
        logger.debug(f"Pioche: {pioche}")
    except Exception as e:
        logger.error(f"Erreur grille/pioche : {str(e)}")
        REQUEST_VARS['grille'] = []
        REQUEST_VARS['pioche'] = []
        REQUEST_VARS['message'] = {'type': 'warning', 'contenu': f"Erreur grille/pioche : {str(e)}"}

    logger.debug("Rendu de jeu.html")
    return 'jeu.html'