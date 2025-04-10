"""
Fichier includes chargé avant chaque requête (ex, fonctions utilisées par différents contrôleurs)
"""

from datetime import datetime
from os.path import isfile
from os import access, R_OK

def add_activity(session_histo, activity):
    """
    Ajoute l'activité activity dans l'historique de session avec la date courante (comme clé)
    """
    d = datetime.now()
    session_histo[d] = activity
    
def add_message(session, type_message, contenu):
    """
    Ajoute un message à la session pour affichage dans les templates
    """
    if 'MESSAGES' not in session:
        session['MESSAGES'] = []
    session['MESSAGES'].append({'type': type_message, 'contenu': contenu})

def format_message(message, message_class="alert-info"):
    """
    Formate un message avec une classe CSS pour affichage dans les templates
    """
    return {"message": message, "message_class": message_class}

def check_file_access(filepath):
    """
    Vérifie si un fichier existe et est lisible
    """
    return isfile(filepath) and access(filepath, R_OK)

def get_static_path(filename):
    """
    Retourne le chemin statique pour un fichier donné.
    """
    return f"ressources_grahiques/{filename}"

def redirect(url):
    """
    Définit une réponse de redirection vers l'URL spécifiée et retourne la réponse.
    """
    global RESPONSE
    RESPONSE = {
        'status': '302 Found',
        'headers': {'Location': url},
        'body': ''
    }
    return RESPONSE  # Retourne la réponse au lieu de lever une exception

# Supprimer la définition redondante de redirect