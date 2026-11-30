SET SERVEROUTPUT ON;

CREATE TABLE STAFF (
    SID NUMBER(5) PRIMARY KEY,
    SName VARCHAR2(30),
    Dno NUMBER(5),
    Dname VARCHAR2(30),
    Gender VARCHAR2(10),
    Age NUMBER(3),
    BasicPay NUMBER(10,2)
);

INSERT INTO STAFF VALUES (1, 'Rahul', 10, 'IT', 'Male', 25, 20000);
INSERT INTO STAFF VALUES (2, 'Neha', 20, 'HR', 'Female', 28, 30000);
INSERT INTO STAFF VALUES (3, 'Amit', 30, 'Sales', 'Male', 30, 25000);

COMMIT;

DECLARE
    V_SID STAFF.SID%TYPE := 1;
    V_NAME STAFF.SName%TYPE;
    V_BASIC STAFF.BasicPay%TYPE;
    V_HRA NUMBER(10,2);
    V_DA NUMBER(10,2);
    V_MEDICAL NUMBER(10,2);
    V_PF NUMBER(10,2);
    V_GROSS NUMBER(10,2);
BEGIN
    SELECT SName, BasicPay
    INTO V_NAME, V_BASIC
    FROM STAFF
    WHERE SID = V_SID;

    V_HRA := V_BASIC * 15 / 100;
    V_DA := V_BASIC * 50 / 100;
    V_MEDICAL := 500;
    V_PF := V_BASIC * 10 / 100;

    V_GROSS := V_BASIC + V_DA + V_HRA + V_MEDICAL - V_PF;

    DBMS_OUTPUT.PUT_LINE('Staff ID: ' || V_SID);
    DBMS_OUTPUT.PUT_LINE('Staff Name: ' || V_NAME);
    DBMS_OUTPUT.PUT_LINE('Basic Pay: ' || V_BASIC);
    DBMS_OUTPUT.PUT_LINE('HRA: ' || V_HRA);
    DBMS_OUTPUT.PUT_LINE('DA: ' || V_DA);
    DBMS_OUTPUT.PUT_LINE('Medical: ' || V_MEDICAL);
    DBMS_OUTPUT.PUT_LINE('PF: ' || V_PF);
    DBMS_OUTPUT.PUT_LINE('Gross Pay: ' || V_GROSS);
END;
/