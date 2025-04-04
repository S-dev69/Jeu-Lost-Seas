"""
ce fichier est vide, il faudra y mettre du code (question TP5)
"""



# ceci est un commentaire uniligne avant une ligne de code
ma_variable = 2025    # ceci est un autre commentaire en bout de ligne de code


'''
Première ligne de commentaire
Seconde ligne de commentaire
'''


# Quelques variables
ue_avec_projet = True      # False sinon
année_courante = 2025 
nombre_moyen_étudiants_par_TD =  36.5
ue = 'BDW'     # ou "BDW" 
nom_enseignant = "LUMINEAU"  # ou 'LUMINEAU' 
moyenne_finale_ue = None



a = 10
b = 2
c = a - b + 3 * (2 - a / b) 
d = a % 2
e = (b > 1) and ( ( d == 0 ) or ( c != 1 ) ) 


s_1 = 'BD'
s_2 =  'Prog. Web'
s_3 = s_1 + "/" + s_2

bdw = "Bases de Données et Programmation Web"
apo = "INF2028L"
print( bdw + "(BDW) : " + apo )


bdw = "Bases de Données et Programmation Web"
apo = "INF2028L"
print(f"{bdw} (BDW) :  {apo}" )


un_tuple_vide = tuple()
un_tuple = (0 , 'Faux' , False)
un_autre_tuple = ('BDW' , 6 , 'INF2028L' , True )



un_tuple[1]         # l'évaluation retourne : 'Faux'  
un_autre_tuple[0:3] # l'évaluation retourne : 'BDW' , 6 , 'INF2028L' 


'Faux' in un_tuple            # l'évaluation retourne : True 
'BDW' not in  un_autre_tuple  # l'évaluation retourne : False






