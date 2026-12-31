#!/bin/bash
DB="database/ius_students.db"
while true; do
  echo "1. Cours et notes   2. Economat"
  echo "3. Modifier une note   4. Ajouter un paiement   5. Quitter"
  read -p "Choix : " choix || break
  case $choix in
    1) sqlite3 -header -column "$DB" "SELECT * FROM Cours_inscrit_noteobtenue;" ;;
    2) sqlite3 -header -column "$DB" "SELECT * FROM Rapport_Economat;" ;;
    3) read -p "Id_c : " id; read -p "Nouvelle note : " note
       if [[ $id =~ ^[0-9]+$ && $note =~ ^[0-9]+([.][0-9]+)?$ ]]; then
         sqlite3 "$DB" "UPDATE Cours_inscrit_noteobtenue SET Note_obtenue=$note WHERE Id_c=$id;"
       else echo "Valeur invalide"; fi ;;
    4) read -p "No etudiant (ex: IUS001) : " no; read -p "Montant : " m
       if [[ $no =~ ^IUS[0-9]+$ && $m =~ ^[0-9]+([.][0-9]+)?$ ]]; then
         sqlite3 "$DB" "UPDATE Rapport_Economat SET Balance_Payee=Balance_Payee+$m, Balance_due=Balance_due-$m WHERE No_etudiant='$no';"
       else echo "Valeur invalide"; fi ;;
    5) break ;;
    *) echo "Choix invalide" ;;
  esac
done