SET SERVEROUTPUT ON;

CREATE TABLE STUDENT_MARKS (
    Stud_ID NUMBER(5) PRIMARY KEY,
    Stud_Name VARCHAR2(30),
    M1 NUMBER(3),
    M2 NUMBER(3),
    M3 NUMBER(3),
    M4 NUMBER(3),
    M5 NUMBER(3),
    Total NUMBER(5),
    Percentage NUMBER(5,2),
    Grade VARCHAR2(2)
);

INSERT INTO STUDENT_MARKS VALUES (1, 'Rahul', 80, 75, 90, 85, 70, NULL, NULL, NULL);
INSERT INTO STUDENT_MARKS VALUES (2, 'Neha', 65, 70, 60, 75, 80, NULL, NULL, NULL);
INSERT INTO STUDENT_MARKS VALUES (3, 'Amit', 40, 45, 50, 55, 60, NULL, NULL, NULL);

COMMIT;

DECLARE
    V_ID STUDENT_MARKS.Stud_ID%TYPE := 1;
    V_NAME STUDENT_MARKS.Stud_Name%TYPE;
    V_M1 NUMBER;
    V_M2 NUMBER;
    V_M3 NUMBER;
    V_M4 NUMBER;
    V_M5 NUMBER;
    V_TOTAL NUMBER;
    V_PERCENTAGE NUMBER(5,2);
    V_GRADE VARCHAR2(2);
BEGIN
    SELECT Stud_Name, M1, M2, M3, M4, M5
    INTO V_NAME, V_M1, V_M2, V_M3, V_M4, V_M5
    FROM STUDENT_MARKS
    WHERE Stud_ID = V_ID;

    V_TOTAL := V_M1 + V_M2 + V_M3 + V_M4 + V_M5;
    V_PERCENTAGE := V_TOTAL / 5;

    IF V_PERCENTAGE >= 90 THEN
        V_GRADE := 'A';
    ELSIF V_PERCENTAGE >= 75 THEN
        V_GRADE := 'B';
    ELSIF V_PERCENTAGE >= 60 THEN
        V_GRADE := 'C';
    ELSIF V_PERCENTAGE >= 40 THEN
        V_GRADE := 'D';
    ELSE
        V_GRADE := 'F';
    END IF;

    UPDATE STUDENT_MARKS
    SET Total = V_TOTAL,
        Percentage = V_PERCENTAGE,
        Grade = V_GRADE
    WHERE Stud_ID = V_ID;

    DBMS_OUTPUT.PUT_LINE('Student ID: ' || V_ID);
    DBMS_OUTPUT.PUT_LINE('Student Name: ' || V_NAME);
    DBMS_OUTPUT.PUT_LINE('Total Marks: ' || V_TOTAL);
    DBMS_OUTPUT.PUT_LINE('Percentage: ' || V_PERCENTAGE || '%');
    DBMS_OUTPUT.PUT_LINE('Grade: ' || V_GRADE);

END;
/