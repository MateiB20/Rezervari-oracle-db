# Rezervari-oracle-db
Aplicația ajută la evitarea rezervărilor duble și managementul financiar al unui spațiu de coworking.
Se tratează cazuri de anulare sau prelungirea a unei rezervări.
În orice caz astfel de caz particular facturarea se face corect (ex. returnare completă a banilor, facturare cu restul de bani pentru o prelungire de un număr de zile).

Arhitectura celor 6 tabele:
MEMBRI: ID, nume, email, sold_portofel.
TIPURI_RESURSE: ID, denumire, pret_ora.
RESURSE: ID, nume, tip_id, status (Disponibil/Mentenanță/Casat).
REZERVARI: ID, membru_id, resursa_id, data_start, nr_zile, cost_total.
PLATI: ID, rezervare_id, data_plata, suma.
LOG_MENTENANTA: ID, resursa_id, descriere, data_log.
