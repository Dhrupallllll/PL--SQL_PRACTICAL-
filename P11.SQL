SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE INCREASE_SALARY (
    P_DNO IN NUMBER,
    P_PERCENT IN NUMBER
)
AS
BEGIN
    UPDATE STAFF
    SET BasicPay = BasicPay + (BasicPay * P_PERCENT / 100)
    WHERE Dno = P_DNO;

    IF SQL%ROWCOUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Basic pay increased by ' || P_PERCENT || '% for department ' || P_DNO);
    ELSE
        DBMS_OUTPUT.PUT_LINE('No staff members found in department ' || P_DNO);
    END IF;

    COMMIT;
END;
/

BEGIN
    INCREASE_SALARY(10, 20);
END;
/