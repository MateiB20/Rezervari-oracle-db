DECLARE
    v_sold_seb NUMBER;
    v_sold_mat NUMBER;
    v_id_rez_anulare NUMBER;
BEGIN
    DELETE FROM Plati;
    DELETE FROM Rezervari;
    DELETE FROM Membri;
    DELETE FROM Resurse;
    DELETE FROM Tipuri_resurse;

    INSERT INTO Tipuri_resurse (id, denumire, pret_ora) VALUES (1, 'Sala Conferinte Premium', 25.00);
    INSERT INTO Resurse (id, nume, status, tip_id) VALUES (500, 'Sala Inovatie', 'Disponibil', 1);
    INSERT INTO Membri (id, nume, email, sold_portofel) VALUES (10, 'Sebastian', 'seb@test.com', 3000.00);
    INSERT INTO Membri (id, nume, email, sold_portofel) VALUES (11, 'Matei', 'matei@test.com', 3000.00);

    DBMS_OUTPUT.PUT_LINE('INCEPERE SCENARIU');
    logica_business_rezervari.flux(p_membru_id  => 10, p_resursa_id => 500,p_data_start => TO_DATE('2026-05-25', 'YYYY-MM-DD'),p_nr_zile=> 5);
    select sold_portofel into v_sold_seb FROM Membri where id = 10;
    DBMS_OUTPUT.PUT_LINE('Sold curent Sebastian: ' || v_sold_seb || ' RON');

    BEGIN
        SAVEPOINT t_matei_blocat;
        logica_business_rezervari.flux(p_membru_id  => 11, p_resursa_id => 500, p_data_start => TO_DATE('2026-05-27', 'YYYY-MM-DD'), p_nr_zile    => 3);
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK TO t_matei_blocat;
            DBMS_OUTPUT.PUT_LINE(SUBSTR(SQLERRM, 1, 90));
    END;

    logica_business_rezervari.flux(p_membru_id =>11,p_resursa_id=>500,p_data_start=>TO_DATE('2026-06-01', 'YYYY-MM-DD'),p_nr_zile => 2);
    select sold_portofel into v_sold_mat from Membri where id = 11;
    DBMS_OUTPUT.PUT_LINE('Sold Matei: ' || v_sold_mat || ' RON');

    SELECT MAX(id) INTO v_id_rez_anulare FROM Rezervari WHERE membru_id = 11 AND resursa_id = 500;
    package_rezervari.delete_rezervare(v_id_rez_anulare);
    SELECT sold_portofel INTO v_sold_mat FROM Membri WHERE id = 11;
    DBMS_OUTPUT.PUT_LINE('Matei - Sold dupa anulare: ' || v_sold_mat || ' RON');
END