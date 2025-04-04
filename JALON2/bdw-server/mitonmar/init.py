"""
Ficher initialisation (eg, constantes chargées au démarrage dans la session)
"""
"""
from datetime import datetime
from os import path

SESSION['APP'] = "Mitonmar"
SESSION['BASELINE'] = "Jeu Lost Seas"
SESSION['DIR_HISTORIQUE'] = path.join(SESSION['DIRECTORY'], "historiques")
SESSION['HISTORIQUE'] = dict()
SESSION['CURRENT_YEAR'] = datetime.now().year"""
"""
Fichier initialisation (eg, constantes chargées au démarrage dans la session)
"""
from datetime import datetime
from os import path

SESSION['APP'] = "Lost Seas"
SESSION['BASELINE'] = "Jeu de stratégie maritime"
SESSION['DIR_HISTORIQUE'] = path.join(SESSION['DIRECTORY'], "historiques")
SESSION['HISTORIQUE'] = dict()
SESSION['CURRENT_YEAR'] = datetime.now().year