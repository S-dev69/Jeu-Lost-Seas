from datetime import datetime
from os import path
import logging

logging.basicConfig(level=logging.DEBUG)
logger = logging.getLogger(__name__)

logger.debug("Exécution de init.py")
SESSION['APP'] = "Lost Seas"
SESSION['DIR_HISTORIQUE'] = path.join(SESSION['DIRECTORY'], "historiques")
SESSION['HISTORIQUE'] = dict()
SESSION['CURRENT_YEAR'] = datetime.now().year
SESSION['JOUEUR'] = None
SESSION['current_partie'] = None
SESSION['CLASSEMENT'] = None  # Nouvelle variable pour le classement choisi
logger.debug(f"SESSION initialisée: {SESSION}")