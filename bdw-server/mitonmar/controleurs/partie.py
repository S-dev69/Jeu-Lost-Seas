from model.model_pg import execute_select_query, create_partie
import logging

logging.basicConfig(level=logging.DEBUG)
logger = logging.getLogger(__name__)

def c_parties(GET, POST, SESSION, REQUEST_VARS):
    logger.debug("Entrée dans c_parties")
    logger.debug(f"SESSION: {SESSION}")
    logger.debug(f"POST: {POST}")

    if 'JOUEUR' not in SESSION or SESSION['JOUEUR'] is None:
        logger.warning("Aucun joueur sélectionné, redirection vers /")
        REQUEST_VARS['redirect'] = "/"
        REQUEST_VARS['message'] = {'type': 'error', 'contenu': 'Aucun joueur sélectionné.'}
        return 'accueil.html'

    id_joueur = SESSION['JOUEUR']['idJoueur']
    logger.debug(f"id_joueur: {id_joueur}")

    # Liste des parties en cours
    query = "SELECT idPartie, score, etat FROM Partie WHERE idJoueur = %s AND etat = 'En cours'"
    REQUEST_VARS['parties_en_cours'] = execute_select_query(SESSION['CONNEXION'], query, (id_joueur,))
    logger.debug(f"Parties en cours: {REQUEST_VARS['parties_en_cours']}")

    # Création d'une nouvelle partie
    if POST and 'bouton_creer' in POST:
        try:
            n = int(POST['n']) if 'n' in POST and POST['n'].isdigit() else 4
            difficulte = POST.get('difficulte', 'Facile')
            niveau_contraintes = [difficulte.lower()] * (2 * n)
            logger.debug(f"Création partie: n={n}, difficulte={difficulte}, niveau_contraintes={niveau_contraintes}")

            id_partie = create_partie(SESSION['CONNEXION'], id_joueur, difficulte, n, niveau_contraintes)
            logger.debug(f"Partie créée: id_partie={id_partie}")

            SESSION['current_partie'] = id_partie
            REQUEST_VARS['message'] = {'type': 'success', 'contenu': f'Partie #{id_partie} créée !'}
            REQUEST_VARS['redirect'] = "/jeu"
            logger.debug("Redirection vers /jeu")
        except Exception as e:
            logger.error(f"Erreur création partie : {str(e)}", exc_info=True)
            REQUEST_VARS['message'] = {'type': 'error', 'contenu': f"Erreur création partie : {str(e)}"}
            REQUEST_VARS['redirect'] = None

    logger.debug("Rendu de parties.html")
    return 'parties.html'