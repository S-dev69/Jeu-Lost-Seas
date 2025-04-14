from datetime import datetime
from os import path
import logging

logger = logging.getLogger(__name__)
logger.setLevel(logging.DEBUG)
try:
    file_handler = logging.FileHandler('mitonmar_debug.log')
    file_handler.setFormatter(logging.Formatter('[%(levelname)s %(asctime)s %(name)s:%(lineno)d] %(message)s'))
    logger.addHandler(file_handler)
    logger.debug("Logger configuré dans init.py")
except Exception as e:
    print(f"Erreur création mitonmar_debug.log dans init.py : {str(e)}")

logger.debug("Exécution de init.py")
SESSION['APP'] = "Lost Seas"
SESSION['DIR_HISTORIQUE'] = path.join(SESSION['DIRECTORY'], "historiques")
SESSION['HISTORIQUE'] = dict()
SESSION['CURRENT_YEAR'] = datetime.now().year
SESSION['JOUEUR'] = None
SESSION['current_partie'] = None
logger.debug(f"SESSION initialisée: {SESSION}")