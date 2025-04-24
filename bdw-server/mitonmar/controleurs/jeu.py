from model.model_pg import get_partie, get_grille_by_partie, recharger_tuile,get_pioche_by_partie, get_classement, reinitialiser_grille
from controleurs.includes import add_message, get_static_path

print("[DEBUG] Début exécution jeu.py")

try:
    print("[DEBUG] SESSION initiale:", SESSION)
    if 'JOUEUR' not in SESSION or SESSION['JOUEUR'] is None:
        print("[DEBUG] Aucun joueur, redirection vers /")
        REQUEST_VARS['redirect'] = "/"
        add_message(SESSION, "danger", "Aucun joueur sélectionné.")
        REQUEST_VARS['partie'] = None
        REQUEST_VARS['grille'] = None
        REQUEST_VARS['pioche'] = None
    else:
        id_partie = SESSION.get('current_partie')
        print("[DEBUG] id_partie:", id_partie)

        if id_partie is None:
            print("[DEBUG] Aucune partie sélectionnée")
            add_message(SESSION, "danger", "Aucune partie sélectionnée.")
            REQUEST_VARS['redirect'] = "/parties"
            REQUEST_VARS['partie'] = None
            REQUEST_VARS['grille'] = None
            REQUEST_VARS['pioche'] = None
        else:
            # Gestion de l'arrêt temporaire
            if POST and 'arreter_partie' in POST:
                try:
                    print("[DEBUG] Arrêt temporaire de la partie:", id_partie)
                    arreter_partie(SESSION['CONNEXION'], id_partie)
                    SESSION['current_partie'] = None
                    add_message(SESSION, "success", "Partie arrêtée temporairement.")
                    REQUEST_VARS['redirect'] = "/"
                except Exception as e:
                    print("[DEBUG] Erreur arrêt partie:", str(e))
                    add_message(SESSION, "danger", f"Erreur lors de l'arrêt: {str(e)}")

            # Gestion de la réinitialisation de la grille (bouton "Rejouer")
            elif POST and 'reinitialiser_grille' in POST:
                try:
                    print("[DEBUG] Réinitialisation de la grille pour id_partie:", id_partie)
                    reinitialiser_grille(SESSION['CONNEXION'], id_partie)
                    add_message(SESSION, "success", "La grille a été réinitialisée. Vous pouvez rejouer !")
                    REQUEST_VARS['redirect'] = "/jeu"  # Rediriger pour recharger la partie
                except Exception as e:
                    print("[DEBUG] Erreur réinitialisation grille:", str(e))
                    add_message(SESSION, "danger", f"Erreur lors de la réinitialisation: {str(e)}")
                    REQUEST_VARS['redirect'] = "/parties"

            # Gestion du placement de tuile via drag-and-drop
            elif POST and 'placer_tuile' in POST:
                try:
                    # Récupérer les données du formulaire
                    dimension_idx = POST.get('dimension_idx')
                    index_tuile = POST.get('index_tuile')
                    pioche_idx = POST.get('pioche_idx')

                    # Si les valeurs sont des listes, prendre le premier élément
                    if isinstance(dimension_idx, list):
                        dimension_idx = dimension_idx[0]
                    if isinstance(index_tuile, list):
                        index_tuile = index_tuile[0]
                    if isinstance(pioche_idx, list):
                        pioche_idx = pioche_idx[0]

                    # Validation des entrées
                    if not dimension_idx or not index_tuile or not pioche_idx:
                        raise ValueError("Données du formulaire manquantes.")

                    dimension_idx = int(dimension_idx)
                    index_tuile = int(index_tuile)
                    pioche_idx = int(pioche_idx)

                    print("[DEBUG] Placement tuile: dimension_idx=", dimension_idx, "index_tuile=", index_tuile, "pioche_idx=", pioche_idx)

                    # Récupérer la taille de la grille pour calculer ligne et colonne
                    partie = get_partie(SESSION['CONNEXION'], id_partie)
                    if not partie:
                        raise ValueError("Partie introuvable.")
                    taille = partie['n']
                    print("[DEBUG] Taille de la grille:", taille)

                    # Calculer ligne et colonne à partir de dimension_idx
                    ligne = (dimension_idx // taille) + 1
                    colonne = (dimension_idx % taille) + 1
                    print("[DEBUG] Calcul ligne/colonne: ligne=", ligne, "colonne=", colonne)

                    # Vérifier que la position est dans la grille jouable
                    if ligne < 1 or colonne < 1 or ligne > taille or colonne > taille:
                        raise ValueError(f"Position invalide: ligne={ligne}, colonne={colonne} (taille={taille})")

                    # Placer la tuile et recharger la pioche
                    print("[DEBUG] Appel à recharger_tuile")
                    result = recharger_tuile(SESSION['CONNEXION'], id_partie, ligne, colonne, index_tuile, pioche_idx)

                    # Traiter le résultat
                    if result.get('no_tiles_available'):
                        print("[DEBUG] Aucune tuile disponible pour remplacement")
                        add_message(SESSION, "warning", "Aucune tuile disponible pour remplacer dans la pioche.")
                    elif result.get('complete'):
                        print("[DEBUG] Partie terminée avec score:", result.get('score'))
                        add_message(SESSION, "success", f"Félicitations ! Partie terminée avec un score de {result['score']} !")
                        REQUEST_VARS['score_final'] = result.get('score', 0)
                        REQUEST_VARS['validations'] = result.get('validations', {'lignes': {}, 'colonnes': {}})
                        print("[DEBUG] Validations transmises:", REQUEST_VARS['validations'])
                        classement = get_classement(SESSION['CONNEXION'], SESSION['partie']['n'], SESSION['partie']['difficulte'])
                        rang = next((i + 1 for i, r in enumerate(classement['scores']) if r['idjoueur'] == SESSION['JOUEUR']['idjoueur']), classement['total_joueurs'] + 1)
                        REQUEST_VARS['classement'] = {'rang': rang, 'total_joueurs': classement['total_joueurs']}
                        # Ne pas réinitialiser SESSION['current_partie'] ici pour permettre "Rejouer"
                        # SESSION['current_partie'] = None  # Commenté
                    else:
                        print("[DEBUG] Tuile placée avec succès")
                        add_message(SESSION, "success", "Tuile placée avec succès.")
                except ValueError as e:
                    print("[DEBUG] Erreur placement tuile (ValueError):", str(e))
                    add_message(SESSION, "danger", f"Erreur: {str(e)}")
                except Exception as e:
                    print("[DEBUG] Erreur placement tuile (Exception):", str(e))
                    add_message(SESSION, "danger", f"Erreur inattendue: {str(e)}")

            # Chargement de la partie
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
                    REQUEST_VARS['pioche'] = None
                else:
                    # Vérifier que le joueur de la partie correspond au joueur actuel
                    if partie['idjoueur'] != SESSION['JOUEUR']['idjoueur']:
                        print("[DEBUG] Joueur non autorisé pour la partie:", id_partie)
                        SESSION['current_partie'] = None
                        add_message(SESSION, "danger", "Vous n'êtes pas autorisé à jouer cette partie.")
                        REQUEST_VARS['redirect'] = "/parties"
                    else:
                        SESSION['partie'] = partie
                        REQUEST_VARS['partie'] = partie
                        # Chargement de la grille
                        try:
                            print("[DEBUG] Chargement grille idgrille:", partie['idgrille'])
                            grille = get_grille_by_partie(SESSION['CONNEXION'], partie['idgrille'])
                            print("[DEBUG] Grille brute:", grille)
                            if grille:
                                taille = grille[0]['taille']
                                expected_cells = (taille + 1) * (taille + 1)  # Inclut les contraintes
                                actual_cells = len(grille)
                                print("[DEBUG] Taille grille:", taille, "Cellules attendues:", expected_cells, "Cellules reçues:", actual_cells)
                                if actual_cells != expected_cells:
                                    print("[DEBUG] Grille incomplète pour idgrille:", partie['idgrille'])
                                    add_message(SESSION, "warning", "Grille incomplète.")
                                # Ajouter les chemins d'images et validation visuelle
                                for cellule in grille:
                                    if cellule['idc'] is not None:
                                        id_tuile = cellule['idc']
                                        if 1 <= id_tuile <= 63:
                                            filename = f"tj{id_tuile:02d}.png"
                                        elif 101 <= id_tuile <= 164:
                                            filename = f"tc{id_tuile:03d}.png"
                                        else:
                                            filename = None
                                            print("[DEBUG] idc invalide:", id_tuile)
                                        cellule['image'] = get_static_path(filename) if filename else None
                                        # Ajouter indicateur pour contraintes validées
                                        if 'validations' in REQUEST_VARS and REQUEST_VARS['validations']:
                                            if cellule['num_ligne'] == 0 and cellule['num_colonne'] > 0:
                                                # Contrainte de colonne
                                                col_idx = cellule['num_colonne'] - 1
                                                validation_info = REQUEST_VARS['validations']['colonnes'].get(col_idx, {})
                                                cellule['valide'] = validation_info.get('valide', False)
                                                print(f"[DEBUG] Colonne {col_idx} validation: {cellule['valide']}")
                                            elif cellule['num_colonne'] == 0 and cellule['num_ligne'] > 0:
                                                # Contrainte de ligne
                                                ligne_idx = cellule['num_ligne'] - 1
                                                validation_info = REQUEST_VARS['validations']['lignes'].get(ligne_idx, {})
                                                cellule['valide'] = validation_info.get('valide', False)
                                                print(f"[DEBUG] Ligne {ligne_idx} validation: {cellule['valide']}")
                                            else:
                                                cellule['valide'] = None
                                        else:
                                            cellule['valide'] = None
                                    else:
                                        cellule['image'] = None
                                        cellule['valide'] = None
                                    # Calculer la dimension pour drag-and-drop
                                    if cellule['num_ligne'] > 0 and cellule['num_colonne'] > 0:
                                        cellule['dimension'] = (cellule['num_ligne'] - 1) * taille + (cellule['num_colonne'] - 1)
                                    else:
                                        cellule['dimension'] = None
                                    print("[DEBUG] Chemin image cellule [ligne={},col={}]: {}".format(
                                        cellule['num_ligne'], cellule['num_colonne'], cellule['image']
                                    ))
                            REQUEST_VARS['grille'] = grille
                        except Exception as e:
                            print("[DEBUG] Erreur grille:", str(e))
                            add_message(SESSION, "danger", f"Erreur grille: {str(e)}")
                            REQUEST_VARS['grille'] = None
                        # Chargement de la pioche
                        try:
                            print("[DEBUG] Chargement pioche id_partie:", id_partie)
                            pioche = get_pioche_by_partie(SESSION['CONNEXION'], id_partie)
                            # Ajouter chemins d'images pour pioche
                            for idx, tuile in enumerate(pioche):
                                tuile['image'] = get_static_path(f"tj{tuile['id']:02d}.png") if 1 <= tuile['id'] <= 63 else None
                                tuile['pioche_idx'] = idx + 1  # Identifiant de pioche (1 à 5)
                            print("[DEBUG] Pioche:", pioche)
                            REQUEST_VARS['pioche'] = pioche
                        except Exception as e:
                            print("[DEBUG] Erreur pioche:", str(e))
                            add_message(SESSION, "danger", f"Erreur pioche: {str(e)}")
                            REQUEST_VARS['pioche'] = None
            except Exception as e:
                print("[DEBUG] Erreur partie:", str(e))
                add_message(SESSION, "danger", f"Erreur partie: {str(e)}")
                REQUEST_VARS['partie'] = None
                REQUEST_VARS['grille'] = None
                REQUEST_VARS['pioche'] = None

except Exception as e:
    print("[DEBUG] Erreur globale:", str(e))
    add_message(SESSION, "danger", f"Erreur: {str(e)}")
    REQUEST_VARS['partie'] = None
    REQUEST_VARS['grille'] = None
    REQUEST_VARS['pioche'] = None

print("[DEBUG] Fin exécution jeu.py")