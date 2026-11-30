SET SERVEROUTPUT ON;

BEGIN
    UPDATE STAFF
    SET BasicPay = BasicPay + (BasicPay * 10 / 100)
    WHERE Dno = 10;

    IF SQL%ROWCOUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' staff member(s) salary increased by 10%.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('No staff members found in department 10.');
    END IF;

    COMMIT;
END;
/