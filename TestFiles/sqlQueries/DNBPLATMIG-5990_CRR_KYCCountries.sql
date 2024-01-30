DECLARE
rowNo INTEGER;
BEGIN
  -- Check, if the table is empty
  SELECT COUNT(*) INTO rowNo FROM DNB_CRR_KYC_COUNTRIES where CODE='VZ';
  IF rowNo = 0 THEN
    -- Entering data if the table is empty 
    INSERT INTO DNB_CRR_KYC_COUNTRIES (CODE, COUNTRY_NAME, ORGUNIT_CODE, RISK_LEVEL_HR, RISK_SCORE_HR,RISK_LEVEL_TH, RISK_SCORE_TH, RISK_LEVEL_TH_DNB_LIST, RISK_LEVEL_CREG, DELETED) VALUES ('VZ', 'VZ', 'SHA', 'HIGH',85, 'HIGH', 80, 'HIGH','VERY HIGH', 'N');
    DBMS_OUTPUT.PUT_LINE('Entering data into dnb_crr_kyc_countries');
  ELSE
    DBMS_OUTPUT.PUT_LINE('Table is not empty. No data inserted');
  END IF;
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('SQL Error: ' || SQLERRM);
END;