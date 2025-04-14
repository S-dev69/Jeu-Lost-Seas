from datetime import datetime
from os.path import isfile
from os import access, R_OK

def add_activity(session_histo, activity):
    d = datetime.now()
    session_histo[d] = activity
    print(f"[DEBUG] Activité ajoutée: {activity}")
    
def add_message(session, type_message, contenu):
    if 'MESSAGES' not in session:
        session['MESSAGES'] = []
    session['MESSAGES'].append({'type': type_message, 'contenu': contenu})
    print(f"[DEBUG] Message ajouté: {type_message} - {contenu}")

def set_current_joueur(session, joueur_data):
    session['JOUEUR'] = joueur_data
    print(f"[DEBUG] Joueur défini dans session: {joueur_data}")

def get_current_joueur(session):
    joueur = session.get('JOUEUR')
    print(f"[DEBUG] Joueur récupéré de session: {joueur}")
    return joueur

def format_message(message, message_class="alert-info"):
    return {"message": message, "message_class": message_class}

def check_file_access(filepath):
    return isfile(filepath) and access(filepath, R_OK)

def get_static_path(filename):
    return f"ressources_grahiques/{filename}"

def redirect(url):
    global RESPONSE
    RESPONSE = {
        'status': '302 Found',
        'headers': {'Location': url},
        'body': ''
    }
    print(f"[DEBUG] Redirection vers: {url}")
    return RESPONSE

