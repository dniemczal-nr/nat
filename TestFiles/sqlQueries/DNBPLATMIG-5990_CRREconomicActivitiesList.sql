DECLARE
rowNo INTEGER;
BEGIN
  -- Check, if the table is empty
  SELECT COUNT(*) INTO rowNo FROM DNB_CRR_ECONOMIC_ACTIVITIES_LIST where rtrim(ltrim(CODE)) ='Unknown';
  IF rowNo = 0 THEN
    -- Entering data if the table is empty 
    INSERT INTO DNB_CRR_ECONOMIC_ACTIVITIES_LIST (CODE, DESCRIPTION, RISK_INDUSTRIES, SEGMENT, ORGUNIT_CODE, RISK_LEVEL, RISK_SCORE, DELETED) VALUES ('Unknown','Description of code Unknown', 'Unknown', 'Unknown', 'SHA', 'HIGH', 85, 'N');
    DBMS_OUTPUT.PUT_LINE('Entering data into DNB_CRR_ECONOMIC_ACTIVITIES_LIST');
  ELSE
    DBMS_OUTPUT.PUT_LINE('Table is not empty. No data inserted');
  END IF;
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('SQL Error: ' || SQLERRM);
END;