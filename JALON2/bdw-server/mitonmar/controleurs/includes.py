"""
Fichier includes chargé avant chaque requête (ex, fonctions utilisées par différents contrôleurs)
"""
''''
from datetime import datetime

def add_activity(session_histo, activity):
    """
    Ajoute l'activité activity dans l'historique de session avec la date courante (comme clé)
    """
    d = datetime.now()
    session_histo[d] = activity

def format_message(message, message_class="alert-info"):
    """
    Formate un message avec une classe CSS pour affichage dans les templates
    """
    return {"message": message, "message_class": message_class}

def check_file_access(filepath):
    """
    Vérifie si un fichier existe et est lisible
    """
    from os.path import isfile
    from os import access, R_OK
    return isfile(filepath) and access(filepath, R_OK)
'''
"""
Fichier includes chargé avant chaque requête (ex, fonctions utilisées par différents contrôleurs)
"""

"""
Fichier includes chargé avant chaque requête (ex, fonctions utilisées par différents contrôleurs)
"""

from datetime import datetime

def add_activity(session_histo, activity):
    """
    Ajoute l'activité activity dans l'historique de session avec la date courante (comme clé)
    """
    d = datetime.now()
    session_histo[d] = activity
    
def add_message(type_message, contenu):
    if 'MESSAGES' not in SESSION:
        SESSION['MESSAGES'] = []
    SESSION['MESSAGES'].append({'type': type_message, 'contenu': contenu})


def format_message(message, message_class="alert-info"):
    """
    Formate un message avec une classe CSS pour affichage dans les templates
    """
    return {"message": message, "message_class": message_class}

def check_file_access(filepath):
    """
    Vérifie si un fichier existe et est lisible
    """
    from os.path import isfile
    from os import access, R_OK
    return isfile(filepath) and access(filepath, R_OK)

def get_static_path(filename):
    """
    Retourne le chemin statique pour un fichier donné.
    """
    return f"ressources_grahiques/{filename}"