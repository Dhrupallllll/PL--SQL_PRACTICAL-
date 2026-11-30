SET SERVEROUTPUT ON;

DECLARE
    CURSOR C_STAFF(P_DNO NUMBER) IS
        SELECT SID, SName, BasicPay
        FROM STAFF
        WHERE Dno = P_DNO;

    V_HRA NUMBER(10,2);
    V_DA NUMBER(10,2);
    V_MEDICAL NUMBER(10,2);
    V_PF NUMBER(10,2);
    V_GROSS NUMBER(10,2);
    V_TOTAL_GROSS NUMBER(10,2);
BEGIN
    FOR D IN (SELECT DISTINCT Dno, Dname FROM STAFF ORDER BY Dno)
    LOOP
        V_TOTAL_GROSS := 0;

        DBMS_OUTPUT.PUT_LINE('Department: ' || D.Dname);
        DBMS_OUTPUT.PUT_LINE('---------------------------');

        FOR S IN C_STAFF(D.Dno)
        LOOP
            V_HRA := S.BasicPay * 15 / 100;
            V_DA := S.BasicPay * 50 / 100;
            V_MEDICAL := 500;
            V_PF := S.BasicPay * 10 / 100;

            V_GROSS := S.BasicPay + V_DA + V_HRA + V_MEDICAL - V_PF;

            V_TOTAL_GROSS := V_TOTAL_GROSS + V_GROSS;

            DBMS_OUTPUT.PUT_LINE('Staff Name: ' || S.SName);
            DBMS_OUTPUT.PUT_LINE('Basic Pay: ' || S.BasicPay);
            DBMS_OUTPUT.PUT_LINE('Gross Pay: ' || V_GROSS);
        END LOOP;

        DBMS_OUTPUT.PUT_LINE('Department Total Gross Pay: ' || V_TOTAL_GROSS);
        DBMS_OUTPUT.PUT_LINE('===========================');
    END LOOP;
END;
/