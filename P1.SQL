SET SERVEROUTPUT ON;

DECLARE
    loan_amount NUMBER(10,2) := 50000;
    annual_rate NUMBER(5,2) := 8;
    years NUMBER(5) := 3;
    simple_interest NUMBER(10,2);
BEGIN
    simple_interest := (loan_amount * annual_rate * years) / 100;

    DBMS_OUTPUT.PUT_LINE('Loan Amount: ' || loan_amount);
    DBMS_OUTPUT.PUT_LINE('Annual Rate: ' || annual_rate || '%');
    DBMS_OUTPUT.PUT_LINE('Number of Years: ' || years);
    DBMS_OUTPUT.PUT_LINE('Simple Interest: ' || simple_interest);
END;
/