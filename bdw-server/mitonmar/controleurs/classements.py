from model.model_pg import (
    get_classements_summary,
    get_classement_details,
    get_joueurs_by_classement,
    get_parties_by_joueur
)
from controleurs.includes import add_activity, add_message, get_current_joueur

print("[DEBUG] Début exécution classements.py")

# Enregistrer l'accès à la page
add_activity(SESSION['HISTORIQUE'], "Accès à la page des classements")

# Initialiser les variables de rendu
REQUEST_VARS['classements'] = []
REQUEST_VARS['classement_selected'] = None
REQUEST_VARS['joueurs_classement'] = []
REQUEST_VARS['selection_message'] = None
REQUEST_VARS['error_message'] = None

# 1. Récupérer le joueur connecté
current_joueur = get_current_joueur(SESSION)
if not current_joueur:
    add_message(SESSION, "danger", "Utilisateur non connecté.")
    REQUEST_VARS['classements'] = []
    print("[DEBUG] Aucun joueur connecté.")
else:
    id_joueur = current_joueur.get('idjoueur')
    print("[DEBUG] Joueur connecté:", id_joueur)

    # 2. Récupérer les parties jouées par ce joueur
    try:
        parties = get_parties_by_joueur(SESSION['CONNEXION'], id_joueur)
        if not parties:
            add_message(SESSION, "info", "Aucune partie jouée trouvée.")
            REQUEST_VARS['classements'] = []
            print("[DEBUG] Aucune partie jouée pour id_joueur:", id_joueur)
        else:
            # 3. Extraire les id_classement des parties jouées
            id_classements = list(set(partie['id_classement'] for partie in parties))
            print("[DEBUG] Classements associés aux parties:", id_classements)

            # 4. Récupérer les détails des classements correspondants
            classements = []
            for id_cl in id_classements:
                try:
                    classement = get_classement_details(SESSION['CONNEXION'], id_cl)
                    if classement:
                        classements.append(classement)
                except Exception as e:
                    print("[DEBUG] Erreur récupération classement", id_cl, ":", str(e))
            
            REQUEST_VARS['classements'] = classements if classements else []
            print("[DEBUG] Classements filtrés pour le joueur:", classements)
            
    except Exception as e:
        add_message(SESSION, "danger", f"Erreur chargement parties jouées: {str(e)}")
        REQUEST_VARS['classements'] = []
        print("[DEBUG] Erreur parties jouées:", str(e))

# 5. Gestion du classement sélectionné
if 'idCl' in GET:
    # Gérer le cas où GET['idCl'] est une liste ou une chaîne
    id_classement = GET['idCl'][0] if isinstance(GET['idCl'], list) else GET['idCl']
    print("[DEBUG] idCl reçu:", id_classement)
    
    if id_classement and id_classement.strip() and id_classement.isdigit():
        try:
            id_classement = int(id_classement)
            classement_data = get_classement_details(SESSION['CONNEXION'], id_classement)
            print("[DEBUG] Données classement récupérées:", classement_data)
            if classement_data:
                # Stocker le classement dans la session
                SESSION['CLASSEMENT'] = classement_data
                REQUEST_VARS['classement_selected'] = classement_data
                REQUEST_VARS['selection_message'] = (
                    f"Le classement choisi est {classement_data['nom']} "
                    f"(Taille: {classement_data['taille_grille_associee']}, "
                    f"Niveau: {classement_data['niveau']})."
                )
                print("[DEBUG] Message de sélection défini:", REQUEST_VARS['selection_message'])
                print("[DEBUG] SESSION['CLASSEMENT'] mis à jour:", SESSION['CLASSEMENT'])
                
                # Récupérer les joueurs pour ce classement
                try:
                    joueurs = get_joueurs_by_classement(SESSION['CONNEXION'], id_classement)
                    current_joueur = get_current_joueur(SESSION)
                    # Ajouter un indicateur pour le joueur connecté
                    for joueur in joueurs:
                        joueur['is_current'] = (current_joueur and joueur['idjoueur'] == current_joueur.get('idjoueur'))
                    REQUEST_VARS['joueurs_classement'] = joueurs
                    if not joueurs:
                        add_message(SESSION, "info", "Aucun joueur trouvé pour ce classement.")
                        print("[DEBUG] Aucun joueur pour idCl:", id_classement)
                    else:
                        print("[DEBUG] Joueurs du classement:", joueurs)
                except Exception as e:
                    add_message(SESSION, "danger", f"Erreur chargement joueurs du classement: {str(e)}")
                    REQUEST_VARS['joueurs_classement'] = []
                    print("[DEBUG] Erreur joueurs classement:", str(e))
            else:
                add_message(SESSION, "danger", "Classement non trouvé.")
                REQUEST_VARS['error_message'] = "Classement non trouvé."
                SESSION['CLASSEMENT'] = None
                print("[DEBUG] Classement non trouvé pour id:", id_classement)
        except Exception as e:
            add_message(SESSION, "danger", f"Erreur lors de la sélection: {str(e)}")
            REQUEST_VARS['error_message'] = f"Erreur lors de la sélection: {str(e)}"
            SESSION['CLASSEMENT'] = None
            print("[DEBUG] Erreur sélection:", str(e))
    else:
        add_message(SESSION, "warning", "Veuillez sélectionner un classement valide.")
        REQUEST_VARS['error_message'] = "Veuillez sélectionner un classement valide."
        SESSION['CLASSEMENT'] = None
        print("[DEBUG] idCl vide ou invalide:", id_classement)
else:
    # Si aucun idCl, utiliser le classement de la session s'il existe
    if SESSION.get('CLASSEMENT'):
        REQUEST_VARS['classement_selected'] = SESSION['CLASSEMENT']
        REQUEST_VARS['selection_message'] = (
            f"Le classement choisi est {SESSION['CLASSEMENT']['nom']} "
            f"(Taille: {SESSION['CLASSEMENT']['taille_grille_associee']}, "
            f"Niveau: {SESSION['CLASSEMENT']['niveau']})."
        )
        try:
            joueurs = get_joueurs_by_classement(SESSION['CONNEXION'], SESSION['CLASSEMENT']['idcl'])
            current_joueur = get_current_joueur(SESSION)
            for joueur in joueurs:
                joueur['is_current'] = (current_joueur and joueur['idjoueur'] == current_joueur.get('idjoueur'))
            REQUEST_VARS['joueurs_classement'] = joueurs
            if not joueurs:
                add_message(SESSION, "info", "Aucun joueur trouvé pour ce classement.")
                print("[DEBUG] Aucun joueur pour idCl depuis SESSION:", SESSION['CLASSEMENT']['idcl'])
            else:
                print("[DEBUG] Joueurs du classement depuis SESSION:", joueurs)
        except Exception as e:
            add_message(SESSION, "danger", f"Erreur chargement joueurs du classement: {str(e)}")
            REQUEST_VARS['joueurs_classement'] = []
            print("[DEBUG] Erreur joueurs classement depuis SESSION:", str(e))

print("[DEBUG] Fin exécution classements.py")