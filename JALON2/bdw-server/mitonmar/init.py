
from datetime import datetime
from os import path

SESSION['APP'] = "Lost Seas"
SESSION['BASELINE'] = "Jeu de stratégie maritime"
SESSION['DIR_HISTORIQUE'] = path.join(SESSION['DIRECTORY'], "historiques")
SESSION['HISTORIQUE'] = dict()
SESSION['CURRENT_YEAR'] = datetime.now().year