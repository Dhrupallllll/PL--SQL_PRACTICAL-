SET SERVEROUTPUT ON;

CREATE TABLE STAFF_BACKUP AS
SELECT * FROM STAFF WHERE 1 = 2;

DECLARE
    V_DNO NUMBER := 10;
    V_COUNT NUMBER := 0;

    CURSOR C_STAFF IS
        SELECT *
        FROM STAFF
        WHERE Dno = V_DNO;

    DEPT_NOT_AVAILABLE EXCEPTION;
BEGIN
    FOR S IN C_STAFF
    LOOP
        INSERT INTO STAFF_BACKUP
        VALUES (S.SID, S.SName, S.Dno, S.Dname, S.Gender, S.Age, S.BasicPay);

        V_COUNT := V_COUNT + 1;
    END LOOP;

    IF V_COUNT = 0 THEN
        RAISE DEPT_NOT_AVAILABLE;
    END IF;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Staff records copied successfully.');

EXCEPTION
    WHEN DEPT_NOT_AVAILABLE THEN
        DBMS_OUTPUT.PUT_LINE('Department not available for DNO: ' || V_DNO);
END;
/