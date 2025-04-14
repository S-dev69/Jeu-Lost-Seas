from model.model_pg import get_partie, get_grille_by_partie, corriger_contraintes_partie
from controleurs.includes import add_message, get_static_path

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
                    # 4. Corriger les contraintes
                    try:
                        print("[DEBUG] Correction contraintes pour id_partie:", id_partie)
                        if not corriger_contraintes_partie(SESSION['CONNEXION'], id_partie):
                            print("[DEBUG] Échec correction contraintes")
                            add_message(SESSION, "warning", "Impossible de corriger les contraintes de la grille.")
                    except Exception as e:
                        print("[DEBUG] Erreur correction contraintes:", str(e))
                        add_message(SESSION, "danger", f"Erreur correction: {str(e)}")
                    # 5. Chargement grille
                    try:
                        print("[DEBUG] Chargement grille idgrille:", partie['idgrille'])
                        grille = get_grille_by_partie(SESSION['CONNEXION'], partie['idgrille'])
                        print("[DEBUG] Grille brute:", grille)
                        # Vérifier la grille
                        if grille:
                            taille = grille[0]['taille']
                            expected_cells = taille * taille
                            actual_cells = len(grille)
                            print("[DEBUG] Taille grille:", taille, "Cellules attendues:", expected_cells, "Cellules reçues:", actual_cells)
                            if actual_cells != expected_cells:
                                print("[DEBUG] Grille incomplète pour idgrille:", partie['idgrille'])
                            # Vérifier les tuiles contraintes
                            contraintes_positions = [(0, j) for j in range(taille)] + [(i, 0) for i in range(1, taille)]
                            for cellule in grille:
                                pos = (cellule['num_ligne'], cellule['num_colonne'])
                                if pos in contraintes_positions and cellule['idc'] is None:
                                    print("[DEBUG] Aucune tuile à position contrainte [ligne={},col={}]".format(*pos))
                        else:
                            print("[DEBUG] Grille vide pour idgrille:", partie['idgrille'])
                        # Ajouter le chemin de l'image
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
                            else:
                                cellule['image'] = None
                            print("[DEBUG] Chemin image cellule [ligne={},col={}]: {}".format(
                                cellule['num_ligne'], cellule['num_colonne'], cellule['image']
                            ))
                        print("[DEBUG] Grille avec images:", grille)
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