from model.model_pg import get_partie, get_grille_by_partie
from controleurs.includes import add_message

print("[DEBUG] Début exécution jeu.py")

# 1. Vérification joueur
try:
    print("[DEBUG] SESSION initiale:", SESSION)
    if 'JOUEUR' not in SESSION or SESSION['JOUEUR'] is None:
        print("[DEBUG] Aucun joueur, redirection vers /")
        REQUEST_VARS['redirect'] = "/"
        add_message(SESSION, "danger", "Aucun joueur sélectionné.")
        REQUEST_VARS['partie'] = None
        REQUEST_VARS['grille'] = None
    else:
        # 2. Vérification partie
        id_partie = SESSION.get('current_partie')
        print("[DEBUG] id_partie:", id_partie)

        if id_partie is None:
            print("[DEBUG] Aucune partie sélectionnée")
            add_message(SESSION, "danger", "Aucune partie sélectionnée.")
            REQUEST_VARS['redirect'] = "/parties"
            REQUEST_VARS['partie'] = None
            REQUEST_VARS['grille'] = None
        else:
            # 3. Chargement partie
            try:
                print("[DEBUG] Chargement partie id_partie:", id_partie)
                partie = get_partie(SESSION['CONNEXION'], id_partie)
                print("[DEBUG] Partie:", partie)
                if not partie:
                    print("[DEBUG] Partie introuvable:", id_partie)
                    SESSION['current_partie'] = None
                    add_message(SESSION, "danger", f"Partie #{id_partie} introuvable.")
                    REQUEST_VARS['redirect'] = "/parties"
                    REQUEST_VARS['partie'] = None
                    REQUEST_VARS['grille'] = None
                else:
                    REQUEST_VARS['partie'] = partie
                    # 4. Chargement grille
                    try:
                        print("[DEBUG] Chargement grille idgrille:", partie['idgrille'])
                        grille = get_grille_by_partie(SESSION['CONNEXION'], partie['idgrille'])
                        print("[DEBUG] Grille:", grille)
                        REQUEST_VARS['grille'] = grille
                    except Exception as e:
                        print("[DEBUG] Erreur grille:", str(e))
                        add_message(SESSION, "danger", f"Erreur grille: {str(e)}")
                        REQUEST_VARS['grille'] = None
            except Exception as e:
                print("[DEBUG] Erreur partie:", str(e))
                add_message(SESSION, "danger", f"Erreur partie: {str(e)}")
                REQUEST_VARS['partie'] = None
                REQUEST_VARS['grille'] = None

except Exception as e:
    print("[DEBUG] Erreur globale:", str(e))
    add_message(SESSION, "danger", f"Erreur: {str(e)}")
    REQUEST_VARS['partie'] = None
    REQUEST_VARS['grille'] = None

print("[DEBUG] Fin exécution jeu.py")