import uuid
from BatchFeed import BatchFeed as BF

"""
Feed Type: Customers
Write test cases using genai, use following convention
Provide up-to-date BASE_BATCH_ROW with all fields populated with valid values. Then create test cases by modifying one or more fields to create specific scenarios.

Use the following prompt:
```
You are a senior QA / Test Automation engineer with strong experience in
financial batch feeds, AML data, and fixed-format / delimited interfaces.

I will paste a batch feed specification below.
Your task is to generate a COMPREHENSIVE and HIGH-QUALITY set of test cases
for this feed.

REQUIREMENTS (VERY IMPORTANT):

1. Output MUST be a valid Python dictionary named TEST_CASES
2. The format MUST be EXACTLY:

TEST_CASES = {
    "TC01_VALID_BASELINE": {
        "description": "Valid baseline record",
        "changes": []
    },
    "TC02_SOME_CASE": {
        "description": "...",
        "changes": [
            ("FIELD_NAME", "NEW_VALUE"),
            ...
        ]
    }
}

3. Each test case represents changes relative to a valid baseline record.
   - "changes" MUST be a list of tuples: (field_name, new_value)
   - Field names MUST exactly match the batch specification field names
   - Use strings for all values (even numbers)

4. Coverage expectations:
   Generate HIGH-QUALITY coverage including (where applicable):
   - Valid baseline
   - Mandatory field violations (missing / empty)
   - Length violations (min / max / overflow)
   - Invalid domain values (e.g. flags not Y/N)
   - Numeric edge cases (negative, zero, very large)
   - Default value behavior
   - Cross-field inconsistencies (e.g. REGION vs CONTINENT, EU flags vs EU region)
   - Regulatory / risk-relevant combinations
   - Boundary-value edge cases
   - At least one realistic but complex multi-field scenario

5. DO NOT:
   - Explain the test cases
   - Add prose outside the dictionary
   - Add comments
   - Add helper functions
   - Change the required format
   - Use placeholders like "..." or "TBD"

6. Naming conventions:
   - Test case IDs must be sequential (TC01, TC02, …)
   - Test case names must be descriptive, concise, and readable
   - Descriptions must be clear and test-focused (1 sentence)

7. Assume the tests will be:
   - Used to generate pipe-delimited batch rows
   - Executed via automated test code (no manual testing assumptions)

OUTPUT ONLY THE TEST_CASES DICTIONARY — NOTHING ELSE.

Here is the batch feed specification:

(you paste the feed specification after this line)
```
"""
BASE_BATCH_ROW = "20200531000000|PB1_TC_REYL_01|11|PB1_TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|Poland|Open within REYL & CIE offices|Y|Other|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y"

TEST_CASES = {
    # ============================================================
    # BASELINE
    # ============================================================
    "TC01_VALID_BASELINE": {
        "description": "Valid baseline record with all fields populated correctly",
        "changes": []
    },

    # ============================================================
    # 1. RUN_TIMESTAMP (TIMESTAMP, REQUIRED, 14)
    # ============================================================
    "TC02_RUN_TIMESTAMP_VALID": {
        "description": "Accept valid RUN_TIMESTAMP",
        "changes": [("RUN_TIMESTAMP", "20260506152309")]
    },
    "TC03_RUN_TIMESTAMP_MISSING": {
        "description": "Reject when RUN_TIMESTAMP is missing",
        "changes": [("RUN_TIMESTAMP", "")]
    },
    "TC04_RUN_TIMESTAMP_INVALID_FORMAT": {
        "description": "Reject RUN_TIMESTAMP with invalid format",
        "changes": [("RUN_TIMESTAMP", "2026-05-06 15:23:09")]
    },
    "TC05_RUN_TIMESTAMP_INVALID_DATE": {
        "description": "Reject RUN_TIMESTAMP with invalid date",
        "changes": [("RUN_TIMESTAMP", "20260230235959")]
    },

    # ============================================================
    # 2. CUSTOMER_SOURCE_UNIQUE_ID (STRING 32, REQUIRED, PK)
    # ============================================================
    "TC06_CUST_UID_VALID": {
        "description": "Accept valid CUSTOMER_SOURCE_UNIQUE_ID",
        "changes": [("CUSTOMER_SOURCE_UNIQUE_ID", "CUST-PL-00000000000001")]
    },
    "TC07_CUST_UID_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_SOURCE_UNIQUE_ID with exact max size",
        "changes": [("CUSTOMER_SOURCE_UNIQUE_ID", "A" * 32)]
    },
    "TC08_CUST_UID_MISSING": {
        "description": "Reject missing CUSTOMER_SOURCE_UNIQUE_ID",
        "changes": [("CUSTOMER_SOURCE_UNIQUE_ID", "")]
    },
    "TC09_CUST_UID_OVERFLOW": {
        "description": "Reject CUSTOMER_SOURCE_UNIQUE_ID overflow",
        "changes": [("CUSTOMER_SOURCE_UNIQUE_ID", "A" * 33)]
    },

    # ============================================================
    # 3. ORGUNIT_CODE (STRING 10, REQUIRED)
    # ============================================================
    "TC10_ORGUNIT_VALID": {
        "description": "Accept valid ORGUNIT_CODE",
        "changes": [("ORGUNIT_CODE", "11")]
    },
    "TC11_ORGUNIT_MAX_SIZE_EXACT": {
        "description": "Accept ORGUNIT_CODE with exact max size",
        "changes": [("ORGUNIT_CODE", "ORGUNIT10")]
    },
    "TC12_ORGUNIT_MISSING": {
        "description": "Reject missing ORGUNIT_CODE",
        "changes": [("ORGUNIT_CODE", "")]
    },
    "TC13_ORGUNIT_OVERFLOW": {
        "description": "Reject ORGUNIT_CODE overflow",
        "changes": [("ORGUNIT_CODE", "ORGUNITCODE1")]
    },

    # ============================================================
    # 4. CUSTOMER_SOURCE_REF_ID (STRING 32, REQUIRED)
    # ============================================================
    "TC14_CUST_REF_VALID": {
        "description": "Accept valid CUSTOMER_SOURCE_REF_ID",
        "changes": [("CUSTOMER_SOURCE_REF_ID", "REF-PL-12345")]
    },
    "TC15_CUST_REF_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_SOURCE_REF_ID with exact max size",
        "changes": [("CUSTOMER_SOURCE_REF_ID", "R" * 32)]
    },
    "TC16_CUST_REF_MISSING": {
        "description": "Reject missing CUSTOMER_SOURCE_REF_ID",
        "changes": [("CUSTOMER_SOURCE_REF_ID", "")]
    },
    "TC17_CUST_REF_OVERFLOW": {
        "description": "Reject CUSTOMER_SOURCE_REF_ID overflow",
        "changes": [("CUSTOMER_SOURCE_REF_ID", "R" * 33)]
    },

    # ============================================================
    # 5. PERSON_TITLE (STRING 50)
    # ============================================================
    "TC18_PERSON_TITLE_VALID": {
        "description": "Accept valid PERSON_TITLE",
        "changes": [("PERSON_TITLE", "Mr")]
    },
    "TC19_PERSON_TITLE_MAX_SIZE_EXACT": {
        "description": "Accept PERSON_TITLE with exact max size",
        "changes": [("PERSON_TITLE", "T" * 50)]
    },
    "TC20_PERSON_TITLE_OVERFLOW": {
        "description": "Reject PERSON_TITLE overflow",
        "changes": [("PERSON_TITLE", "T" * 51)]
    },

    # ============================================================
    # 6. FIRST_NAME (STRING 150)
    # ============================================================
    "TC21_FIRST_NAME_VALID": {
        "description": "Accept valid FIRST_NAME",
        "changes": [("FIRST_NAME", "Jan")]
    },
    "TC22_FIRST_NAME_MAX_SIZE_EXACT": {
        "description": "Accept FIRST_NAME with exact max size",
        "changes": [("FIRST_NAME", "F" * 150)]
    },
    "TC23_FIRST_NAME_OVERFLOW": {
        "description": "Reject FIRST_NAME overflow",
        "changes": [("FIRST_NAME", "F" * 151)]
    },

    # ============================================================
    # 7. MIDDLE_NAMES (STRING 700)
    # ============================================================
    "TC24_MIDDLE_NAMES_VALID": {
        "description": "Accept valid MIDDLE_NAMES",
        "changes": [("MIDDLE_NAMES", "Pawel Adam")]
    },
    "TC25_MIDDLE_NAMES_MAX_SIZE_EXACT": {
        "description": "Accept MIDDLE_NAMES exact max size",
        "changes": [("MIDDLE_NAMES", "M" * 700)]
    },
    "TC26_MIDDLE_NAMES_OVERFLOW": {
        "description": "Reject MIDDLE_NAMES overflow",
        "changes": [("MIDDLE_NAMES", "M" * 701)]
    },

    # ============================================================
    # 8. LAST_NAME (STRING 100)
    # ============================================================
    "TC27_LAST_NAME_VALID": {
        "description": "Accept valid LAST_NAME",
        "changes": [("LAST_NAME", "Kowalski")]
    },
    "TC28_LAST_NAME_MAX_SIZE_EXACT": {
        "description": "Accept LAST_NAME exact max size",
        "changes": [("LAST_NAME", "L" * 100)]
    },
    "TC29_LAST_NAME_OVERFLOW": {
        "description": "Reject LAST_NAME overflow",
        "changes": [("LAST_NAME", "L" * 101)]
    },

    # ============================================================
    # 9. SUFFIX (STRING 50)
    # ============================================================
    "TC30_SUFFIX_VALID": {
        "description": "Accept valid SUFFIX",
        "changes": [("SUFFIX", "Jr")]
    },
    "TC31_SUFFIX_MAX_SIZE_EXACT": {
        "description": "Accept SUFFIX exact max size",
        "changes": [("SUFFIX", "S" * 50)]
    },
    "TC32_SUFFIX_OVERFLOW": {
        "description": "Reject SUFFIX overflow",
        "changes": [("SUFFIX", "S" * 51)]
    },

    # ============================================================
    # 10. CUSTOMER_NAME (STRING 1000, REQUIRED)
    # ============================================================
    "TC33_CUSTOMER_NAME_VALID": {
        "description": "Accept valid CUSTOMER_NAME",
        "changes": [("CUSTOMER_NAME", "Jan Pawel Kowalski")]
    },
    "TC34_CUSTOMER_NAME_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_NAME exact max size",
        "changes": [("CUSTOMER_NAME", "C" * 1000)]
    },
    "TC35_CUSTOMER_NAME_MISSING": {
        "description": "Reject missing CUSTOMER_NAME",
        "changes": [("CUSTOMER_NAME", "")]
    },
    "TC36_CUSTOMER_NAME_OVERFLOW": {
        "description": "Reject CUSTOMER_NAME overflow",
        "changes": [("CUSTOMER_NAME", "C" * 1001)]
    },

    # ============================================================
    # 11. COMPANY_NAME (STRING 1000)
    # ============================================================
    "TC37_COMPANY_NAME_VALID": {
        "description": "Accept valid COMPANY_NAME",
        "changes": [("COMPANY_NAME", "ABC Sp. z o.o.")]
    },
    "TC38_COMPANY_NAME_MAX_SIZE_EXACT": {
        "description": "Accept COMPANY_NAME exact max size",
        "changes": [("COMPANY_NAME", "C" * 1000)]
    },
    "TC39_COMPANY_NAME_OVERFLOW": {
        "description": "Reject COMPANY_NAME overflow",
        "changes": [("COMPANY_NAME", "C" * 1001)]
    },

    # ============================================================
    # 12. COMPANY_FORM (STRING 40)
    # ============================================================
    "TC40_COMPANY_FORM_VALID": {
        "description": "Accept valid COMPANY_FORM",
        "changes": [("COMPANY_FORM", "Limited Liability Company")]
    },
    "TC41_COMPANY_FORM_MAX_SIZE_EXACT": {
        "description": "Accept COMPANY_FORM exact max size",
        "changes": [("COMPANY_FORM", "F" * 40)]
    },
    "TC42_COMPANY_FORM_OVERFLOW": {
        "description": "Reject COMPANY_FORM overflow",
        "changes": [("COMPANY_FORM", "F" * 41)]
    },

    # ============================================================
    # 13. REGISTERED_NUMBER (STRING 30)
    # ============================================================
    "TC43_REGISTERED_NUMBER_VALID": {
        "description": "Accept valid REGISTERED_NUMBER",
        "changes": [("REGISTERED_NUMBER", "KRS0000123456")]
    },
    "TC44_REGISTERED_NUMBER_MAX_SIZE_EXACT": {
        "description": "Accept REGISTERED_NUMBER exact max size",
        "changes": [("REGISTERED_NUMBER", "R" * 30)]
    },
    "TC45_REGISTERED_NUMBER_OVERFLOW": {
        "description": "Reject REGISTERED_NUMBER overflow",
        "changes": [("REGISTERED_NUMBER", "R" * 31)]
    },

    # ============================================================
    # 14. INCORPORATION_DATE (DATE)
    # ============================================================
    "TC46_INCORP_DATE_VALID": {
        "description": "Accept valid INCORPORATION_DATE",
        "changes": [("INCORPORATION_DATE", "20100517")]
    },
    "TC47_INCORP_DATE_INVALID": {
        "description": "Reject invalid INCORPORATION_DATE",
        "changes": [("INCORPORATION_DATE", "20250230")]
    },
    "TC48_INCORP_DATE_FUTURE": {
        "description": "Reject future INCORPORATION_DATE",
        "changes": [("INCORPORATION_DATE", "20991231")]
    },

    # ============================================================
    # 15. INCORPORATION_COUNTRY_CODE (STRING 3)
    # ============================================================
    "TC49_COUNTRY_CODE_VALID": {
        "description": "Accept valid INCORPORATION_COUNTRY_CODE",
        "changes": [("INCORPORATION_COUNTRY_CODE", "PL")]
    },
    "TC50_COUNTRY_CODE_MAX_SIZE_EXACT": {
        "description": "Accept INCORPORATION_COUNTRY_CODE exact max size",
        "changes": [("INCORPORATION_COUNTRY_CODE", "POL")]
    },
    "TC51_COUNTRY_CODE_OVERFLOW": {
        "description": "Reject INCORPORATION_COUNTRY_CODE overflow",
        "changes": [("INCORPORATION_COUNTRY_CODE", "POLL")]
    },

    # ============================================================
    # 16–18. BUSINESS FIELDS
    # ============================================================
    "TC52_BUSINESS_TYPE_MAX_SIZE_EXACT": {
        "description": "Accept BUSINESS_TYPE exact max size",
        "changes": [("BUSINESS_TYPE", "B" * 100)]
    },
    "TC52a_BUSINESS_SEGMENT_1_MAX_SIZE_EXACT": {
        "description": "Accept BUSINESS_SEGMENT_1 exact max size",
        "changes": [("BUSINESS_SEGMENT_1", "B" * 60)]
    },
    "TC52b_BUSINESS_SEGMENT_2_MAX_SIZE_EXACT": {
        "description": "Accept BUSINESS_SEGMENT_2 exact max size",
        "changes": [("BUSINESS_SEGMENT_2", "B" * 60)]
    },
    "TC53_BUSINESS_TYPE_OVERFLOW": {
        "description": "Reject BUSINESS_TYPE overflow",
        "changes": [("BUSINESS_TYPE", "B" * 101)]
    },
    "TC54_BUSINESS_SEGMENT_1_OVERFLOW": {
        "description": "Reject BUSINESS_SEGMENT_1 overflow",
        "changes": [("BUSINESS_SEGMENT_1", "S" * 61)]
    },
    "TC55_BUSINESS_SEGMENT_2_OVERFLOW": {
        "description": "Reject BUSINESS_SEGMENT_2 overflow",
        "changes": [("BUSINESS_SEGMENT_2", "S" * 61)]
    },

    # ============================================================
    # 19. INITIALS (STRING 5)
    # ============================================================
    "TC56_INITIALS_VALID": {
        "description": "Accept valid INITIALS",
        "changes": [("INITIALS", "JPK")]
    },
    "TC57_INITIALS_MAX_SIZE_EXACT": {
        "description": "Accept INITIALS exact max size",
        "changes": [("INITIALS", "ABCDE")]
    },
    "TC58_INITIALS_OVERFLOW": {
        "description": "Reject INITIALS overflow",
        "changes": [("INITIALS", "ABCDEF")]
    },

    # ============================================================
    # 20. DATE_OF_BIRTH (DATE)
    # ============================================================
    "TC59_DOB_VALID": {
        "description": "Accept valid DATE_OF_BIRTH",
        "changes": [("DATE_OF_BIRTH", "19850421")]
    },
    "TC60_DOB_INVALID": {
        "description": "Reject invalid DATE_OF_BIRTH",
        "changes": [("DATE_OF_BIRTH", "19850230")]
    },
    "TC61_DOB_FUTURE": {
        "description": "Reject future DATE_OF_BIRTH",
        "changes": [("DATE_OF_BIRTH", "20991231")]
    },
    # ============================================================
    # 21. NAME_OF_BIRTH (STRING 100)
    # ============================================================
    "TC62_NAME_OF_BIRTH_VALID": {
        "description": "Accept valid NAME_OF_BIRTH",
        "changes": [("NAME_OF_BIRTH", "Nowak")]
    },
    "TC63_NAME_OF_BIRTH_MAX_SIZE_EXACT": {
        "description": "Accept NAME_OF_BIRTH with exact max size",
        "changes": [("NAME_OF_BIRTH", "N" * 100)]
    },
    "TC64_NAME_OF_BIRTH_OVERFLOW": {
        "description": "Reject NAME_OF_BIRTH overflow",
        "changes": [("NAME_OF_BIRTH", "N" * 101)]
    },

    # ============================================================
    # 22. ADDRESS (STRING 400)
    # ============================================================
    "TC65_ADDRESS_VALID": {
        "description": "Accept valid ADDRESS",
        "changes": [("ADDRESS", "Main Street 1 Apt 10")]
    },
    "TC66_ADDRESS_MAX_SIZE_EXACT": {
        "description": "Accept ADDRESS exact max size",
        "changes": [("ADDRESS", "A" * 400)]
    },
    "TC67_ADDRESS_OVERFLOW": {
        "description": "Reject ADDRESS overflow",
        "changes": [("ADDRESS", "A" * 401)]
    },

    # ============================================================
    # 23. ZONE (STRING 100)
    # ============================================================
    "TC68_ZONE_VALID": {
        "description": "Accept valid ZONE",
        "changes": [("ZONE", "Wielkopolskie")]
    },
    "TC69_ZONE_MAX_SIZE_EXACT": {
        "description": "Accept ZONE exact max size",
        "changes": [("ZONE", "Z" * 100)]
    },
    "TC70_ZONE_OVERFLOW": {
        "description": "Reject ZONE overflow",
        "changes": [("ZONE", "Z" * 101)]
    },

    # ============================================================
    # 24. CITY (STRING 100)
    # ============================================================
    "TC71_CITY_VALID": {
        "description": "Accept valid CITY",
        "changes": [("CITY", "Poznan")]
    },
    "TC72_CITY_MAX_SIZE_EXACT": {
        "description": "Accept CITY exact max size",
        "changes": [("CITY", "C" * 100)]
    },
    "TC73_CITY_OVERFLOW": {
        "description": "Reject CITY overflow",
        "changes": [("CITY", "C" * 101)]
    },

    # ============================================================
    # 25. POSTAL_CODE (STRING 20)
    # ============================================================
    "TC74_POSTAL_CODE_VALID": {
        "description": "Accept valid POSTAL_CODE",
        "changes": [("POSTAL_CODE", "60-101")]
    },
    "TC75_POSTAL_CODE_MAX_SIZE_EXACT": {
        "description": "Accept POSTAL_CODE exact max size",
        "changes": [("POSTAL_CODE", "P" * 20)]
    },
    "TC76_POSTAL_CODE_OVERFLOW": {
        "description": "Reject POSTAL_CODE overflow",
        "changes": [("POSTAL_CODE", "P" * 21)]
    },

    # ============================================================
    # 26. COUNTRY_OF_RESIDENCE (STRING 14, REQUIRED)
    # ============================================================
    "TC77_COUNTRY_OF_RESIDENCE_VALID": {
        "description": "Accept valid COUNTRY_OF_RESIDENCE",
        "changes": [("COUNTRY_OF_RESIDENCE", "PL,DE")]
    },
    "TC78_COUNTRY_OF_RESIDENCE_MAX_SIZE_EXACT": {
        "description": "Accept COUNTRY_OF_RESIDENCE exact max size",
        "changes": [("COUNTRY_OF_RESIDENCE", "PL,DE,FR,IT")]
    },
    "TC79_COUNTRY_OF_RESIDENCE_MISSING": {
        "description": "Reject missing COUNTRY_OF_RESIDENCE",
        "changes": [("COUNTRY_OF_RESIDENCE", "")]
    },
    "TC80_COUNTRY_OF_RESIDENCE_OVERFLOW": {
        "description": "Reject COUNTRY_OF_RESIDENCE overflow",
        "changes": [("COUNTRY_OF_RESIDENCE", "PL,DE,FR,IT,ES,NL")]
    },

    # ============================================================
    # 27. COUNTRY_OF_ORIGIN (STRING 14, REQUIRED)
    # ============================================================
    "TC81_COUNTRY_OF_ORIGIN_VALID": {
        "description": "Accept valid COUNTRY_OF_ORIGIN",
        "changes": [("COUNTRY_OF_ORIGIN", "PL")]
    },
    "TC82_COUNTRY_OF_ORIGIN_MAX_SIZE_EXACT": {
        "description": "Accept COUNTRY_OF_ORIGIN exact max size",
        "changes": [("COUNTRY_OF_ORIGIN", "PL,DE,FR,IT")]
    },
    "TC83_COUNTRY_OF_ORIGIN_MISSING": {
        "description": "Reject missing COUNTRY_OF_ORIGIN",
        "changes": [("COUNTRY_OF_ORIGIN", "")]
    },
    "TC84_COUNTRY_OF_ORIGIN_OVERFLOW": {
        "description": "Reject COUNTRY_OF_ORIGIN overflow",
        "changes": [("COUNTRY_OF_ORIGIN", "PL,DE,FR,IT,ES,NL")]
    },

    # ============================================================
    # 28. NATIONALITY_CODE (STRING 14, REQUIRED)
    # ============================================================
    "TC85_NATIONALITY_CODE_VALID": {
        "description": "Accept valid NATIONALITY_CODE",
        "changes": [("NATIONALITY_CODE", "PL")]
    },
    "TC86_NATIONALITY_CODE_MAX_SIZE_EXACT": {
        "description": "Accept NATIONALITY_CODE exact max size",
        "changes": [("NATIONALITY_CODE", "PL,DE,FR,IT")]
    },
    "TC87_NATIONALITY_CODE_MISSING": {
        "description": "Reject missing NATIONALITY_CODE",
        "changes": [("NATIONALITY_CODE", "")]
    },
    "TC88_NATIONALITY_CODE_OVERFLOW": {
        "description": "Reject NATIONALITY_CODE overflow",
        "changes": [("NATIONALITY_CODE", "PL,DE,FR,IT,ES,NL")]
    },

    # ============================================================
    # 29. PLACE_OF_BIRTH (STRING 50)
    # ============================================================
    "TC89_PLACE_OF_BIRTH_VALID": {
        "description": "Accept valid PLACE_OF_BIRTH",
        "changes": [("PLACE_OF_BIRTH", "Poznan")]
    },
    "TC90_PLACE_OF_BIRTH_MAX_SIZE_EXACT": {
        "description": "Accept PLACE_OF_BIRTH exact max size",
        "changes": [("PLACE_OF_BIRTH", "P" * 50)]
    },
    "TC91_PLACE_OF_BIRTH_OVERFLOW": {
        "description": "Reject PLACE_OF_BIRTH overflow",
        "changes": [("PLACE_OF_BIRTH", "P" * 51)]
    },

    # ============================================================
    # 30. GENDER_CODE (LOOKUP)
    # ============================================================
    "TC92_GENDER_CODE_VALID": {
        "description": "Accept valid GENDER_CODE",
        "changes": [("GENDER_CODE", "GN0001")]
    },
    "TC93_GENDER_CODE_INVALID": {
        "description": "Reject invalid GENDER_CODE",
        "changes": [("GENDER_CODE", "INVALID")]
    },

    # ============================================================
    # 31. PRIME_BRANCH_ID (STRING 32)
    # ============================================================
    "TC94_PRIME_BRANCH_ID_VALID": {
        "description": "Accept valid PRIME_BRANCH_ID",
        "changes": [("PRIME_BRANCH_ID", "BRANCH0001")]
    },
    "TC95_PRIME_BRANCH_ID_OVERFLOW": {
        "description": "Reject PRIME_BRANCH_ID overflow",
        "changes": [("PRIME_BRANCH_ID", "B" * 33)]
    },

    # ============================================================
    # 32. RELATIONSHIP_MGR_ID (STRING 32)
    # ============================================================
    "TC96_RELATIONSHIP_MGR_ID_VALID": {
        "description": "Accept valid RELATIONSHIP_MGR_ID",
        "changes": [("RELATIONSHIP_MGR_ID", "EMP0001")]
    },
    "TC97_RELATIONSHIP_MGR_ID_OVERFLOW": {
        "description": "Reject RELATIONSHIP_MGR_ID overflow",
        "changes": [("RELATIONSHIP_MGR_ID", "E" * 33)]
    },

    # ============================================================
    # 33. EMPLOYEE_FLAG (STRING 1)  ✅ UPDATED RULE
    # ============================================================
    "TC98_EMPLOYEE_FLAG_VALID_Y": {
        "description": "Accept EMPLOYEE_FLAG Y",
        "changes": [("EMPLOYEE_FLAG", "Y")]
    },
    "TC99_EMPLOYEE_FLAG_VALID_OTHER_CHAR": {
        "description": "Accept EMPLOYEE_FLAG with any single character value",
        "changes": [("EMPLOYEE_FLAG", "X")]
    },
    "TC100_EMPLOYEE_FLAG_OVERFLOW": {
        "description": "Reject EMPLOYEE_FLAG when field size exceeded",
        "changes": [("EMPLOYEE_FLAG", "YN")]
    },

    # ============================================================
    # 34. EMPLOYEE_NUMBER (STRING 10)
    # ============================================================
    "TC101_EMPLOYEE_NUMBER_VALID": {
        "description": "Accept valid EMPLOYEE_NUMBER",
        "changes": [("EMPLOYEE_NUMBER", "EMP1234567")]
    },
    "TC102_EMPLOYEE_NUMBER_OVERFLOW": {
        "description": "Reject EMPLOYEE_NUMBER overflow",
        "changes": [("EMPLOYEE_NUMBER", "E" * 11)]
    },

    # ============================================================
    # 35. MARITAL_STATUS (LOOKUP)
    # ============================================================
    "TC103_MARITAL_STATUS_VALID": {
        "description": "Accept valid MARITAL_STATUS",
        "changes": [("MARITAL_STATUS", "MARRIED")]
    },
    "TC104_MARITAL_STATUS_INVALID": {
        "description": "Reject invalid MARITAL_STATUS",
        "changes": [("MARITAL_STATUS", "UNKNOWN")]
    },

    # ============================================================
    # 36. OCCUPATION (STRING 50)
    # ============================================================
    "TC105_OCCUPATION_VALID": {
        "description": "Accept valid OCCUPATION",
        "changes": [("OCCUPATION", "SoftwareEngineer")]
    },
    "TC106_OCCUPATION_OVERFLOW": {
        "description": "Reject OCCUPATION overflow",
        "changes": [("OCCUPATION", "O" * 51)]
    },

    # ============================================================
    # 37. EMPLOYMENT_STATUS (STRING 20)
    # ============================================================
    "TC107_EMPLOYMENT_STATUS_VALID": {
        "description": "Accept valid EMPLOYMENT_STATUS",
        "changes": [("EMPLOYMENT_STATUS", "FULL_TIME")]
    },
    "TC108_EMPLOYMENT_STATUS_OVERFLOW": {
        "description": "Reject EMPLOYMENT_STATUS overflow",
        "changes": [("EMPLOYMENT_STATUS", "E" * 21)]
    },

    # ============================================================
    # 38. ACQUISITION_DATE (DATE)
    # ============================================================
    "TC109_ACQUISITION_DATE_VALID": {
        "description": "Accept valid ACQUISITION_DATE",
        "changes": [("ACQUISITION_DATE", "20180101")]
    },
    "TC110_ACQUISITION_DATE_FUTURE": {
        "description": "Reject future ACQUISITION_DATE",
        "changes": [("ACQUISITION_DATE", "20991231")]
    },

    # ============================================================
    # 39. CANCELLED_DATE (DATE)
    # ============================================================
    "TC111_CANCELLED_DATE_VALID": {
        "description": "Accept valid CANCELLED_DATE",
        "changes": [("CANCELLED_DATE", "20240101")]
    },
    "TC112_CANCELLED_DATE_BEFORE_ACQUISITION": {
        "description": "Reject CANCELLED_DATE earlier than ACQUISITION_DATE",
        "changes": [("CANCELLED_DATE", "20000101")]
    },

    # ============================================================
    # 40. CUSTOMER_TYPE_CODE (STRING 20, REQUIRED)
    # ============================================================
    "TC113_CUSTOMER_TYPE_PERSONAL": {
        "description": "Accept CUSTOMER_TYPE_CODE P",
        "changes": [("CUSTOMER_TYPE_CODE", "P")]
    },
    "TC114_CUSTOMER_TYPE_CORPORATE": {
        "description": "Accept CUSTOMER_TYPE_CODE C",
        "changes": [("CUSTOMER_TYPE_CODE", "C")]
    },
    "TC115_CUSTOMER_TYPE_MANDATE": {
        "description": "Accept CUSTOMER_TYPE_CODE M",
        "changes": [("CUSTOMER_TYPE_CODE", "M")]
    },
    "TC116_CUSTOMER_TYPE_INVALID": {
        "description": "Reject invalid CUSTOMER_TYPE_CODE",
        "changes": [("CUSTOMER_TYPE_CODE", "X")]
    },

    # ============================================================
    # 41. CUSTOMER_STATUS_CODE (STRING 10, REQUIRED, LOOKUP)
    # ============================================================
    "TC117_CUSTOMER_STATUS_ACTIVE": {
        "description": "Accept CUSTOMER_STATUS_CODE ACTIVE",
        "changes": [("CUSTOMER_STATUS_CODE", "ACTIVE")]
    },
    "TC118_CUSTOMER_STATUS_CLOSED": {
        "description": "Accept CUSTOMER_STATUS_CODE CLOSED (inactive)",
        "changes": [("CUSTOMER_STATUS_CODE", "CLOSED")]
    },
    "TC119_CUSTOMER_STATUS_REJECTED": {
        "description": "Accept CUSTOMER_STATUS_CODE REJECTED (inactive)",
        "changes": [("CUSTOMER_STATUS_CODE", "REJECTED")]
    },
    "TC120_CUSTOMER_STATUS_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_STATUS_CODE with exact max size",
        "changes": [("CUSTOMER_STATUS_CODE", "A" * 10)]
    },
    "TC121_CUSTOMER_STATUS_MISSING": {
        "description": "Reject missing CUSTOMER_STATUS_CODE",
        "changes": [("CUSTOMER_STATUS_CODE", "")]
    },
    "TC122_CUSTOMER_STATUS_OVERFLOW": {
        "description": "Reject CUSTOMER_STATUS_CODE overflow",
        "changes": [("CUSTOMER_STATUS_CODE", "A" * 11)]
    },

    # ============================================================
    # 42. CUSTOMER_SEGMENT_1 (STRING 50, LOOKUP)
    # ============================================================
    "TC123_CUSTOMER_SEGMENT_1_VALID": {
        "description": "Accept valid CUSTOMER_SEGMENT_1",
        "changes": [("CUSTOMER_SEGMENT_1", "PERS")]
    },
    "TC124_CUSTOMER_SEGMENT_1_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_SEGMENT_1 exact max size",
        "changes": [("CUSTOMER_SEGMENT_1", "S" * 50)]
    },
    "TC125_CUSTOMER_SEGMENT_1_INVALID": {
        "description": "Reject invalid CUSTOMER_SEGMENT_1",
        "changes": [("CUSTOMER_SEGMENT_1", "INVALID")]
    },

    # ============================================================
    # 43. CUSTOMER_SEGMENT_2 (STRING 50)
    # ============================================================
    "TC126_CUSTOMER_SEGMENT_2_VALID": {
        "description": "Accept valid CUSTOMER_SEGMENT_2",
        "changes": [("CUSTOMER_SEGMENT_2", "SEGMENT2")]
    },
    "TC127_CUSTOMER_SEGMENT_2_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_SEGMENT_2 exact max size",
        "changes": [("CUSTOMER_SEGMENT_2", "S" * 50)]
    },
    "TC128_CUSTOMER_SEGMENT_2_OVERFLOW": {
        "description": "Reject CUSTOMER_SEGMENT_2 overflow",
        "changes": [("CUSTOMER_SEGMENT_2", "S" * 51)]
    },

    # ============================================================
    # 44. CUSTOMER_SEGMENT_3 (STRING 50)
    # ============================================================
    "TC129_CUSTOMER_SEGMENT_3_VALID": {
        "description": "Accept valid CUSTOMER_SEGMENT_3",
        "changes": [("CUSTOMER_SEGMENT_3", "SEGMENT3")]
    },
    "TC130_CUSTOMER_SEGMENT_3_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_SEGMENT_3 exact max size",
        "changes": [("CUSTOMER_SEGMENT_3", "S" * 50)]
    },
    "TC131_CUSTOMER_SEGMENT_3_OVERFLOW": {
        "description": "Reject CUSTOMER_SEGMENT_3 overflow",
        "changes": [("CUSTOMER_SEGMENT_3", "S" * 51)]
    },

    # ============================================================
    # 45. RESIDENCE_FLAG (STRING 1)
    # ============================================================
    "TC132_RESIDENCE_FLAG_VALID_Y": {
        "description": "Accept RESIDENCE_FLAG Y",
        "changes": [("RESIDENCE_FLAG", "Y")]
    },
    "TC133_RESIDENCE_FLAG_VALID_OTHER": {
        "description": "Accept RESIDENCE_FLAG any single character",
        "changes": [("RESIDENCE_FLAG", "X")]
    },
    "TC134_RESIDENCE_FLAG_OVERFLOW": {
        "description": "Reject RESIDENCE_FLAG overflow",
        "changes": [("RESIDENCE_FLAG", "YN")]
    },

    # ============================================================
    # 46. SPECIAL_ATTENTION_FLAG (STRING 1)
    # ============================================================
    "TC135_SPECIAL_ATTENTION_FLAG_VALID_Y": {
        "description": "Accept SPECIAL_ATTENTION_FLAG Y",
        "changes": [("SPECIAL_ATTENTION_FLAG", "Y")]
    },
    "TC136_SPECIAL_ATTENTION_FLAG_OVERFLOW": {
        "description": "Reject SPECIAL_ATTENTION_FLAG overflow",
        "changes": [("SPECIAL_ATTENTION_FLAG", "YY")]
    },

    # ============================================================
    # 47. DECEASED_FLAG (STRING 1)
    # ============================================================
    "TC137_DECEASED_FLAG_VALID_N": {
        "description": "Accept DECEASED_FLAG N",
        "changes": [("DECEASED_FLAG", "N")]
    },
    "TC138_DECEASED_FLAG_OVERFLOW": {
        "description": "Reject DECEASED_FLAG overflow",
        "changes": [("DECEASED_FLAG", "NN")]
    },

    # ============================================================
    # 48. DORMANT_OVERRIDE_DATE (DATE)
    # ============================================================
    "TC139_DORMANT_OVERRIDE_DATE_VALID": {
        "description": "Accept valid DORMANT_OVERRIDE_DATE",
        "changes": [("DORMANT_OVERRIDE_DATE", "20240101")]
    },
    "TC140_DORMANT_OVERRIDE_DATE_INVALID": {
        "description": "Reject invalid DORMANT_OVERRIDE_DATE",
        "changes": [("DORMANT_OVERRIDE_DATE", "20240230")]
    },

    # ============================================================
    # 49. RISK_SCORE (FLOAT)
    # ============================================================
    "TC141_RISK_SCORE_LOW": {
        "description": "Accept RISK_SCORE in Low range",
        "changes": [("RISK_SCORE", 20.0)]
    },
    "TC142_RISK_SCORE_MEDIUM": {
        "description": "Accept RISK_SCORE in Medium range",
        "changes": [("RISK_SCORE", 50.0)]
    },
    "TC143_RISK_SCORE_HIGH": {
        "description": "Accept RISK_SCORE in High range",
        "changes": [("RISK_SCORE", 85.0)]
    },
    "TC144_RISK_SCORE_NEGATIVE": {
        "description": "Reject negative RISK_SCORE",
        "changes": [("RISK_SCORE", -1.0)]
    },
    "TC145_RISK_SCORE_OVER_100": {
        "description": "Reject RISK_SCORE greater than 100",
        "changes": [("RISK_SCORE", 120.0)]
    },

    # ============================================================
    # 50. BANKRUPT_FLAG (STRING 1, LOOKUP)
    # ============================================================
    "TC146_BANKRUPT_FLAG_VALID_N": {
        "description": "Accept BANKRUPT_FLAG N",
        "changes": [("BANKRUPT_FLAG", "N")]
    },
    "TC147_BANKRUPT_FLAG_VALID_P": {
        "description": "Accept BANKRUPT_FLAG P",
        "changes": [("BANKRUPT_FLAG", "P")]
    },
    "TC148_BANKRUPT_FLAG_VALID_Y": {
        "description": "Accept BANKRUPT_FLAG Y",
        "changes": [("BANKRUPT_FLAG", "Y")]
    },
    "TC149_BANKRUPT_FLAG_OVERFLOW": {
        "description": "Reject BANKRUPT_FLAG overflow",
        "changes": [("BANKRUPT_FLAG", "YY")]
    },

    # ============================================================
    # 51. COMPENSATION_REQD_FLAG (STRING 1)
    # ============================================================
    "TC150_COMPENSATION_REQD_FLAG_VALID_Y": {
        "description": "Accept COMPENSATION_REQD_FLAG Y",
        "changes": [("COMPENSATION_REQD_FLAG", "Y")]
    },
    "TC151_COMPENSATION_REQD_FLAG_OVERFLOW": {
        "description": "Reject COMPENSATION_REQD_FLAG overflow",
        "changes": [("COMPENSATION_REQD_FLAG", "YY")]
    },

    # ============================================================
    # 52. CUSTOMER_COMPLAINT_FLAG (STRING 1)
    # ============================================================
    "TC152_CUSTOMER_COMPLAINT_FLAG_VALID_Y": {
        "description": "Accept CUSTOMER_COMPLAINT_FLAG Y",
        "changes": [("CUSTOMER_COMPLAINT_FLAG", "Y")]
    },
    "TC153_CUSTOMER_COMPLAINT_FLAG_OVERFLOW": {
        "description": "Reject CUSTOMER_COMPLAINT_FLAG overflow",
        "changes": [("CUSTOMER_COMPLAINT_FLAG", "NN")]
    },

    # ============================================================
    # 53. END_RELATIONSHIP_FLAG (STRING 1)
    # ============================================================
    "TC154_END_RELATIONSHIP_FLAG_VALID_Y": {
        "description": "Accept END_RELATIONSHIP_FLAG Y",
        "changes": [("END_RELATIONSHIP_FLAG", "Y")]
    },
    "TC155_END_RELATIONSHIP_FLAG_OVERFLOW": {
        "description": "Reject END_RELATIONSHIP_FLAG overflow",
        "changes": [("END_RELATIONSHIP_FLAG", "YN")]
    },

    # ============================================================
    # 54. MERCHANT_NUMBER (STRING 20)
    # ============================================================
    "TC156_MERCHANT_NUMBER_VALID": {
        "description": "Accept valid MERCHANT_NUMBER",
        "changes": [("MERCHANT_NUMBER", "MERCHANT12345")]
    },
    "TC157_MERCHANT_NUMBER_OVERFLOW": {
        "description": "Reject MERCHANT_NUMBER overflow",
        "changes": [("MERCHANT_NUMBER", "M" * 21)]
    },

    # ============================================================
    # 55. FACE_TO_FACE_FLAG (STRING 1)
    # ============================================================
    "TC158_FACE_TO_FACE_FLAG_VALID_Y": {
        "description": "Accept FACE_TO_FACE_FLAG Y",
        "changes": [("FACE_TO_FACE_FLAG", "Y")]
    },
    "TC159_FACE_TO_FACE_FLAG_OVERFLOW": {
        "description": "Reject FACE_TO_FACE_FLAG overflow",
        "changes": [("FACE_TO_FACE_FLAG", "YY")]
    },

    # ============================================================
    # 56. CHANNEL (STRING 40)
    # ============================================================
    "TC160_CHANNEL_VALID": {
        "description": "Accept valid CHANNEL",
        "changes": [("CHANNEL", "BRANCH")]
    },
    "TC161_CHANNEL_MAX_SIZE_EXACT": {
        "description": "Accept CHANNEL exact max size",
        "changes": [("CHANNEL", "C" * 40)]
    },
    "TC162_CHANNEL_OVERFLOW": {
        "description": "Reject CHANNEL overflow",
        "changes": [("CHANNEL", "C" * 41)]
    },

    # ============================================================
    # 57. AGE (NUMBER)
    # ============================================================
    "TC163_AGE_VALID": {
        "description": "Accept valid AGE",
        "changes": [("AGE", 45)]
    },
    "TC164_AGE_NEGATIVE": {
        "description": "Reject negative AGE",
        "changes": [("AGE", -5)]
    },

    # ============================================================
    # 58. NEAR_BORDER_FLAG (STRING 1)
    # ============================================================
    "TC165_NEAR_BORDER_FLAG_VALID_Y": {
        "description": "Accept NEAR_BORDER_FLAG Y",
        "changes": [("NEAR_BORDER_FLAG", "Y")]
    },
    "TC166_NEAR_BORDER_FLAG_OVERFLOW": {
        "description": "Reject NEAR_BORDER_FLAG overflow",
        "changes": [("NEAR_BORDER_FLAG", "YN")]
    },

    # ============================================================
    # 59. INTENDED_PRODUCT_USE (STRING 3)
    # ============================================================
    "TC167_INTENDED_PRODUCT_USE_VALID": {
        "description": "Accept INTENDED_PRODUCT_USE LOW",
        "changes": [("INTENDED_PRODUCT_USE", "LOW")]
    },
    "TC168_INTENDED_PRODUCT_USE_OVERFLOW": {
        "description": "Reject INTENDED_PRODUCT_USE overflow",
        "changes": [("INTENDED_PRODUCT_USE", "HIGH")]
    },

    # ============================================================
    # 60. SOURCE_OF_FUNDS (STRING 50, MULTIVALUE)
    # ============================================================
    "TC169_SOURCE_OF_FUNDS_VALID": {
        "description": "Accept valid SOURCE_OF_FUNDS multivalue",
        "changes": [("SOURCE_OF_FUNDS", "SALARY,SAVINGS")]
    },
    "TC170_SOURCE_OF_FUNDS_OVERFLOW": {
        "description": "Reject SOURCE_OF_FUNDS overflow",
        "changes": [("SOURCE_OF_FUNDS", "S" * 51)]
    },

    # ============================================================
    # 61. COMPLEX_STRUCTURE (STRING 1)
    # ============================================================
    "TC171_COMPLEX_STRUCTURE_VALID_Y": {
        "description": "Accept COMPLEX_STRUCTURE with value Y",
        "changes": [("COMPLEX_STRUCTURE", "Y")]
    },
    "TC172_COMPLEX_STRUCTURE_VALID_OTHER": {
        "description": "Accept COMPLEX_STRUCTURE with any single character",
        "changes": [("COMPLEX_STRUCTURE", "X")]
    },
    "TC173_COMPLEX_STRUCTURE_OVERFLOW": {
        "description": "Reject COMPLEX_STRUCTURE overflow",
        "changes": [("COMPLEX_STRUCTURE", "YN")]
    },

    # ============================================================
    # 62. EXPECTED_ANNUAL_TURNOVER (DECIMAL 16,2)
    # ============================================================
    "TC174_EXPECTED_ANNUAL_TURNOVER_VALID": {
        "description": "Accept valid EXPECTED_ANNUAL_TURNOVER value",
        "changes": [("EXPECTED_ANNUAL_TURNOVER", 100000.50)]
    },
    "TC175_EXPECTED_ANNUAL_TURNOVER_TYPE_OVERFLOW": {
        "description": "Reject EXPECTED_ANNUAL_TURNOVER exceeding DECIMAL(16,2) precision",
        "changes": [("EXPECTED_ANNUAL_TURNOVER", 100000000000000.00)]
    },
    "TC176_EXPECTED_ANNUAL_TURNOVER_NEGATIVE": {
        "description": "Reject negative EXPECTED_ANNUAL_TURNOVER",
        "changes": [("EXPECTED_ANNUAL_TURNOVER", -100.00)]
    },
    # ============================================================
    # 63. TRADING_DURATION (INTEGER)
    # ============================================================
    "TC177_TRADING_DURATION_VALID": {
        "description": "Accept valid TRADING_DURATION",
        "changes": [("TRADING_DURATION", 5)]
    },
    "TC178_TRADING_DURATION_INVALID_TYPE_FLOAT": {
        "description": "Reject TRADING_DURATION with non-integer value",
        "changes": [("TRADING_DURATION", 1.5)]
    },
    "TC179_TRADING_DURATION_NEGATIVE": {
        "description": "Reject negative TRADING_DURATION",
        "changes": [("TRADING_DURATION", -1)]
    },

    # ============================================================
    # 64. BALANCE_SHEET_TOTAL (DECIMAL 16,2)
    # ============================================================
    "TC180_BALANCE_SHEET_TOTAL_VALID": {
        "description": "Accept valid BALANCE_SHEET_TOTAL",
        "changes": [("BALANCE_SHEET_TOTAL", 2500000.75)]
    },
    "TC181_BALANCE_SHEET_TOTAL_ZERO": {
        "description": "Accept BALANCE_SHEET_TOTAL zero value",
        "changes": [("BALANCE_SHEET_TOTAL", 0.00)]
    },
    "TC182_BALANCE_SHEET_TOTAL_NEGATIVE": {
        "description": "Reject negative BALANCE_SHEET_TOTAL",
        "changes": [("BALANCE_SHEET_TOTAL", -500.00)]
    },

    # ============================================================
    # 65. VAT_NUMBER (STRING 50)
    # ============================================================
    "TC183_VAT_NUMBER_VALID": {
        "description": "Accept valid VAT_NUMBER",
        "changes": [("VAT_NUMBER", "VAT123456789")]
    },
    "TC184_VAT_NUMBER_MAX_SIZE_EXACT": {
        "description": "Accept VAT_NUMBER exact max size",
        "changes": [("VAT_NUMBER", "V" * 50)]
    },
    "TC185_VAT_NUMBER_OVERFLOW": {
        "description": "Reject VAT_NUMBER overflow",
        "changes": [("VAT_NUMBER", "V" * 51)]
    },

    # ============================================================
    # 66. BROKER_CODE (STRING 50)
    # ============================================================
    "TC186_BROKER_CODE_VALID": {
        "description": "Accept valid BROKER_CODE",
        "changes": [("BROKER_CODE", "BROKER001")]
    },
    "TC186a_BROKER_CODE_MAX_SIZE_EXACT": {
        "description": "Accept BROKER_CODE exact max size",
        "changes": [("BROKER_CODE", "B" * 50)]
    },
    "TC187_BROKER_CODE_OVERFLOW": {
        "description": "Reject BROKER_CODE overflow",
        "changes": [("BROKER_CODE", "B" * 51)]
    },

    # ============================================================
    # 67. BLACK_LISTED_FLAG (STRING 1)
    # ============================================================
    "TC188_BLACK_LISTED_FLAG_VALID_Y": {
        "description": "Accept BLACK_LISTED_FLAG Y",
        "changes": [("BLACK_LISTED_FLAG", "Y")]
    },
    "TC189_BLACK_LISTED_FLAG_VALID_OTHER": {
        "description": "Accept BLACK_LISTED_FLAG any single character",
        "changes": [("BLACK_LISTED_FLAG", "X")]
    },
    "TC190_BLACK_LISTED_FLAG_OVERFLOW": {
        "description": "Reject BLACK_LISTED_FLAG overflow",
        "changes": [("BLACK_LISTED_FLAG", "YN")]
    },

    # ============================================================
    # 68. DOMAIN_CODE (STRING 50)
    # ============================================================
    "TC191_DOMAIN_CODE_VALID": {
        "description": "Accept valid DOMAIN_CODE",
        "changes": [("DOMAIN_CODE", "DOMAIN001")]
    },
    "TC191a_DOMAIN_CODE_MAX_SIZE_EXACT": {
        "description": "Accept DOMAIN_CODE exact max size",
        "changes": [("DOMAIN_CODE", "D" * 50)]
    },
    "TC192_DOMAIN_CODE_OVERFLOW": {
        "description": "Reject DOMAIN_CODE overflow",
        "changes": [("DOMAIN_CODE", "D" * 51)]
    },

    # ============================================================
    # 69. COMMENTS (STRING 4000)
    # ============================================================
    "TC193_COMMENTS_VALID": {
        "description": "Accept valid COMMENTS",
        "changes": [("COMMENTS", "General customer notes")]
    },
    "TC194_COMMENTS_MAX_SIZE_EXACT": {
        "description": "Accept COMMENTS exact max size",
        "changes": [("COMMENTS", "C" * 4000)]
    },
    "TC195_COMMENTS_OVERFLOW": {
        "description": "Reject COMMENTS overflow",
        "changes": [("COMMENTS", "C" * 4001)]
    },

    # ============================================================
    # 70. PEP_FLAG_INGESTED (STRING 1)
    # ============================================================
    "TC196_PEP_FLAG_INGESTED_VALID_Y": {
        "description": "Accept PEP_FLAG_INGESTED Y",
        "changes": [("PEP_FLAG_INGESTED", "Y")]
    },
    "TC197_PEP_FLAG_INGESTED_VALID_OTHER": {
        "description": "Accept PEP_FLAG_INGESTED any single character",
        "changes": [("PEP_FLAG_INGESTED", "N")]
    },
    "TC198_PEP_FLAG_INGESTED_OVERFLOW": {
        "description": "Reject PEP_FLAG_INGESTED overflow",
        "changes": [("PEP_FLAG_INGESTED", "YN")]
    },

    # ============================================================
    # 71. WIRE_IN_NUMBER (NUMBER)
    # ============================================================
    "TC199_WIRE_IN_NUMBER_VALID": {
        "description": "Accept valid WIRE_IN_NUMBER",
        "changes": [("WIRE_IN_NUMBER", 10)]
    },
    "TC200_WIRE_IN_NUMBER_NEGATIVE": {
        "description": "Reject negative WIRE_IN_NUMBER",
        "changes": [("WIRE_IN_NUMBER", -1)]
    },

    # ============================================================
    # 72. WIRE_OUT_NUMBER (NUMBER)
    # ============================================================
    "TC201_WIRE_OUT_NUMBER_VALID": {
        "description": "Accept valid WIRE_OUT_NUMBER",
        "changes": [("WIRE_OUT_NUMBER", 5)]
    },
    "TC202_WIRE_OUT_NUMBER_NEGATIVE": {
        "description": "Reject negative WIRE_OUT_NUMBER",
        "changes": [("WIRE_OUT_NUMBER", -2)]
    },

    # ============================================================
    # 73. WIRE_IN_VOLUME (DECIMAL 16,2)
    # ============================================================
    "TC203_WIRE_IN_VOLUME_VALID": {
        "description": "Accept valid WIRE_IN_VOLUME",
        "changes": [("WIRE_IN_VOLUME", 50000.00)]
    },
    "TC204_WIRE_IN_VOLUME_NEGATIVE": {
        "description": "Reject negative WIRE_IN_VOLUME",
        "changes": [("WIRE_IN_VOLUME", -100.00)]
    },

    # ============================================================
    # 74. WIRE_OUT_VOLUME (DECIMAL 16,2)
    # ============================================================
    "TC205_WIRE_OUT_VOLUME_VALID": {
        "description": "Accept valid WIRE_OUT_VOLUME",
        "changes": [("WIRE_OUT_VOLUME", 25000.00)]
    },
    "TC206_WIRE_OUT_VOLUME_NEGATIVE": {
        "description": "Reject negative WIRE_OUT_VOLUME",
        "changes": [("WIRE_OUT_VOLUME", -50.00)]
    },

    # ============================================================
    # 75. CASH_IN_VOLUME (DECIMAL 16,2)
    # ============================================================
    "TC207_CASH_IN_VOLUME_VALID": {
        "description": "Accept valid CASH_IN_VOLUME",
        "changes": [("CASH_IN_VOLUME", 10000.00)]
    },
    "TC208_CASH_IN_VOLUME_NEGATIVE": {
        "description": "Reject negative CASH_IN_VOLUME",
        "changes": [("CASH_IN_VOLUME", -10.00)]
    },

    # ============================================================
    # 76. CASH_OUT_VOLUME (DECIMAL 16,2)
    # ============================================================
    "TC209_CASH_OUT_VOLUME_VALID": {
        "description": "Accept valid CASH_OUT_VOLUME",
        "changes": [("CASH_OUT_VOLUME", 8000.00)]
    },
    "TC210_CASH_OUT_VOLUME_NEGATIVE": {
        "description": "Reject negative CASH_OUT_VOLUME",
        "changes": [("CASH_OUT_VOLUME", -20.00)]
    },

    # ============================================================
    # 77. CHECK_IN_VOLUME (DECIMAL 16,2)
    # ============================================================
    "TC211_CHECK_IN_VOLUME_VALID": {
        "description": "Accept valid CHECK_IN_VOLUME",
        "changes": [("CHECK_IN_VOLUME", 3000.00)]
    },
    "TC212_CHECK_IN_VOLUME_NEGATIVE": {
        "description": "Reject negative CHECK_IN_VOLUME",
        "changes": [("CHECK_IN_VOLUME", -30.00)]
    },

    # ============================================================
    # 78. CHECK_OUT_VOLUME (DECIMAL 16,2)
    # ============================================================
    "TC213_CHECK_OUT_VOLUME_VALID": {
        "description": "Accept valid CHECK_OUT_VOLUME",
        "changes": [("CHECK_OUT_VOLUME", 1500.00)]
    },
    "TC214_CHECK_OUT_VOLUME_NEGATIVE": {
        "description": "Reject negative CHECK_OUT_VOLUME",
        "changes": [("CHECK_OUT_VOLUME", -15.00)]
    },

    # ============================================================
    # 79. OVERALL_SCORE_ADJUSTMENT (DECIMAL 16,2)
    # ============================================================
    "TC215_OVERALL_SCORE_ADJUSTMENT_VALID": {
        "description": "Accept valid OVERALL_SCORE_ADJUSTMENT",
        "changes": [("OVERALL_SCORE_ADJUSTMENT", 5.50)]
    },
    "TC216_OVERALL_SCORE_ADJUSTMENT_NEGATIVE": {
        "description": "Accept negative OVERALL_SCORE_ADJUSTMENT value",
        "changes": [("OVERALL_SCORE_ADJUSTMENT", -2.00)]
    },

    # ============================================================
    # 80. TAX_NUMBER (STRING 25)
    # ============================================================
    "TC217_TAX_NUMBER_VALID": {
        "description": "Accept valid TAX_NUMBER",
        "changes": [("TAX_NUMBER", "TAX123456789")]
    },
    "TC218_TAX_NUMBER_MAX_SIZE_EXACT": {
        "description": "Accept TAX_NUMBER exact max size",
        "changes": [("TAX_NUMBER", "T" * 25)]
    },
    "TC219_TAX_NUMBER_OVERFLOW": {
        "description": "Reject TAX_NUMBER overflow",
        "changes": [("TAX_NUMBER", "T" * 26)]
    },
    # ============================================================
    # 81. TAX_NUMBER_ISSUED_BY (STRING 3)
    # ============================================================
    "TC220_TAX_NUMBER_ISSUED_BY_VALID": {
        "description": "Accept valid TAX_NUMBER_ISSUED_BY country code",
        "changes": [("TAX_NUMBER_ISSUED_BY", "USA")]
    },
    "TC221_TAX_NUMBER_ISSUED_BY_MAX_SIZE_EXACT": {
        "description": "Accept TAX_NUMBER_ISSUED_BY exact max size",
        "changes": [("TAX_NUMBER_ISSUED_BY", "POL")]
    },
    "TC222_TAX_NUMBER_ISSUED_BY_OVERFLOW": {
        "description": "Reject TAX_NUMBER_ISSUED_BY overflow",
        "changes": [("TAX_NUMBER_ISSUED_BY", "USAX")]
    },

    # ============================================================
    # 82. CUSTOMER_CATEGORY_CODE (STRING 20, LOOKUP)
    # ============================================================
    "TC223_CUSTOMER_CATEGORY_RETAIL": {
        "description": "Accept CUSTOMER_CATEGORY_CODE RETAIL",
        "changes": [("CUSTOMER_CATEGORY_CODE", "RETAIL")]
    },
    "TC224_CUSTOMER_CATEGORY_PROSPECT": {
        "description": "Accept CUSTOMER_CATEGORY_CODE PROSPECT",
        "changes": [("CUSTOMER_CATEGORY_CODE", "PROSPECT")]
    },
    "TC225_CUSTOMER_CATEGORY_CONNECTED": {
        "description": "Accept CUSTOMER_CATEGORY_CODE CONNECTED_PARTY",
        "changes": [("CUSTOMER_CATEGORY_CODE", "CONNECTED_PARTY")]
    },
    "TC226_CUSTOMER_CATEGORY_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_CATEGORY_CODE exact max size",
        "changes": [("CUSTOMER_CATEGORY_CODE", "C" * 20)]
    },
    "TC227_CUSTOMER_CATEGORY_OVERFLOW": {
        "description": "Reject CUSTOMER_CATEGORY_CODE overflow",
        "changes": [("CUSTOMER_CATEGORY_CODE", "C" * 21)]
    },

    # ============================================================
    # 83. OWN_AFFILIATE_FLAG (STRING 1)
    # ============================================================
    "TC228_OWN_AFFILIATE_FLAG_VALID_Y": {
        "description": "Accept OWN_AFFILIATE_FLAG single character",
        "changes": [("OWN_AFFILIATE_FLAG", "Y")]
    },
    "TC229_OWN_AFFILIATE_FLAG_OVERFLOW": {
        "description": "Reject OWN_AFFILIATE_FLAG overflow",
        "changes": [("OWN_AFFILIATE_FLAG", "YY")]
    },

    # ============================================================
    # 84. MARKETING_SERVICE_LEVEL (STRING 255)
    # ============================================================
    "TC230_MARKETING_SERVICE_LEVEL_VALID": {
        "description": "Accept valid MARKETING_SERVICE_LEVEL",
        "changes": [("MARKETING_SERVICE_LEVEL", "STANDARD_SERVICE")]
    },
    "TC231_MARKETING_SERVICE_LEVEL_MAX_SIZE_EXACT": {
        "description": "Accept MARKETING_SERVICE_LEVEL exact max size",
        "changes": [("MARKETING_SERVICE_LEVEL", "M" * 255)]
    },
    "TC232_MARKETING_SERVICE_LEVEL_OVERFLOW": {
        "description": "Reject MARKETING_SERVICE_LEVEL overflow",
        "changes": [("MARKETING_SERVICE_LEVEL", "M" * 256)]
    },

    # ============================================================
    # 85. SANCTIONED_FLAG (STRING 1)
    # ============================================================
    "TC233_SANCTIONED_FLAG_VALID_Y": {
        "description": "Accept SANCTIONED_FLAG Y",
        "changes": [("SANCTIONED_FLAG", "Y")]
    },
    "TC234_SANCTIONED_FLAG_OVERFLOW": {
        "description": "Reject SANCTIONED_FLAG overflow",
        "changes": [("SANCTIONED_FLAG", "YY")]
    },

    # ============================================================
    # 86. PEP_TYPE (STRING 30)
    # ============================================================
    "TC235_PEP_TYPE_VALID": {
        "description": "Accept valid PEP_TYPE",
        "changes": [("PEP_TYPE", "FOREIGN_PEP")]
    },
    "TC236_PEP_TYPE_MAX_SIZE_EXACT": {
        "description": "Accept PEP_TYPE exact max size",
        "changes": [("PEP_TYPE", "P" * 30)]
    },
    "TC237_PEP_TYPE_OVERFLOW": {
        "description": "Reject PEP_TYPE overflow",
        "changes": [("PEP_TYPE", "P" * 31)]
    },

    # ============================================================
    # 87. RCA_FLAG (STRING 1)
    # ============================================================
    "TC238_RCA_FLAG_VALID_Y": {
        "description": "Accept RCA_FLAG Y",
        "changes": [("RCA_FLAG", "Y")]
    },
    "TC239_RCA_FLAG_OVERFLOW": {
        "description": "Reject RCA_FLAG overflow",
        "changes": [("RCA_FLAG", "YN")]
    },

    # ============================================================
    # 88. ADDRESS_VALID_FROM (TIMESTAMP)
    # ============================================================
    "TC240_ADDRESS_VALID_FROM_VALID": {
        "description": "Accept valid ADDRESS_VALID_FROM timestamp",
        "changes": [("ADDRESS_VALID_FROM", "20240101000000")]
    },
    "TC241_ADDRESS_VALID_FROM_INVALID": {
        "description": "Reject invalid ADDRESS_VALID_FROM format",
        "changes": [("ADDRESS_VALID_FROM", "2024-01-01")]
    },

    # ============================================================
    # 89. ADDRESS_VALID_TO (TIMESTAMP)
    # ============================================================
    "TC242_ADDRESS_VALID_TO_VALID": {
        "description": "Accept valid ADDRESS_VALID_TO timestamp",
        "changes": [("ADDRESS_VALID_TO", "99991231000000")]
    },

    # ============================================================
    # 90. EMAIL (STRING 256)
    # ============================================================
    "TC243_EMAIL_VALID": {
        "description": "Accept valid EMAIL",
        "changes": [("EMAIL", "user@example.com")]
    },
    "TC244_EMAIL_MAX_SIZE_EXACT": {
        "description": "Accept EMAIL exact max size",
        "changes": [("EMAIL", "a" * 244 + "@ex.com")]
    },
    "TC245_EMAIL_OVERFLOW": {
        "description": "Reject EMAIL overflow",
        "changes": [("EMAIL", "a" * 257)]
    },

    # ============================================================
    # 91. EMAIL_VALID_FROM (TIMESTAMP)
    # ============================================================
    "TC246_EMAIL_VALID_FROM_VALID": {
        "description": "Accept valid EMAIL_VALID_FROM",
        "changes": [("EMAIL_VALID_FROM", "20230101000000")]
    },

    # ============================================================
    # 92. EMAIL_VALID_TO (TIMESTAMP)
    # ============================================================
    "TC247_EMAIL_VALID_TO_VALID": {
        "description": "Accept valid EMAIL_VALID_TO",
        "changes": [("EMAIL_VALID_TO", "99991231000000")]
    },

    # ============================================================
    # 93. PHONE_COUNTRY_CODE (STRING 5)
    # ============================================================
    "TC248_PHONE_COUNTRY_CODE_VALID": {
        "description": "Accept valid PHONE_COUNTRY_CODE",
        "changes": [("PHONE_COUNTRY_CODE", "+48")]
    },
    "TC249_PHONE_COUNTRY_CODE_OVERFLOW": {
        "description": "Reject PHONE_COUNTRY_CODE overflow",
        "changes": [("PHONE_COUNTRY_CODE", "+48123")]
    },

    # ============================================================
    # 94. PHONE_AREA_CODE (STRING 5)
    # ============================================================
    "TC250_PHONE_AREA_CODE_VALID": {
        "description": "Accept valid PHONE_AREA_CODE",
        "changes": [("PHONE_AREA_CODE", "22")]
    },
    "TC250A_PHONE_AREA_CODE_OVERFLOW": {
        "description": "Reject PHONE_AREA_CODE overflow",
        "changes": [("PHONE_AREA_CODE", "481231")]
    },

    # ============================================================
    # 95. PHONE_NUMBER (STRING 20)
    # ============================================================
    "TC251_PHONE_NUMBER_VALID_MAX_SIZE": {
        "description": "Accept PHONE_NUMBER max exact size",
        "changes": [("PHONE_NUMBER", "12345678911111111111")]
    },
    "TC252_PHONE_NUMBER_OVERFLOW": {
        "description": "Reject PHONE_NUMBER overflow",
        "changes": [("PHONE_NUMBER", "1" * 21)]
    },

    # ============================================================
    # 96. PHONE_EXTENSION (STRING 6)
    # ============================================================
    "TC253_PHONE_EXTENSION_VALID": {
        "description": "Accept valid PHONE_EXTENSION",
        "changes": [("PHONE_EXTENSION", "123456")]
    },
    "TC254_PHONE_EXTENSION_OVERFLOW": {
        "description": "Reject PHONE_EXTENSION overflow",
        "changes": [("PHONE_EXTENSION", "1234567")]
    },

    # ============================================================
    # 97. PHONE_VALID_FROM (TIMESTAMP)
    # ============================================================
    "TC255_PHONE_VALID_FROM_VALID": {
        "description": "Accept valid PHONE_VALID_FROM",
        "changes": [("PHONE_VALID_FROM", "20220101000000")]
    },

    # ============================================================
    # 98. PHONE_VALID_TO (TIMESTAMP)
    # ============================================================
    "TC256_PHONE_VALID_TO_VALID": {
        "description": "Accept valid PHONE_VALID_TO",
        "changes": [("PHONE_VALID_TO", "99991231000000")]
    },

    # ============================================================
    # 99. ALTERNATE_NAME (STRING 1000)
    # ============================================================
    "TC257_ALTERNATE_NAME_VALID_MAX_SIZE": {
        "description": "Accept ALTERNATE_NAME exact max size",
        "changes": [("ALTERNATE_NAME", "A" * 1000)]
    },
    "TC258_ALTERNATE_NAME_OVERFLOW": {
        "description": "Reject ALTERNATE_NAME overflow",
        "changes": [("ALTERNATE_NAME", "A" * 1001)]
    },

    # ============================================================
    # 100. TAX_NUMBER_TYPE (STRING 100)
    # ============================================================
    "TC259_TAX_NUMBER_TYPE_VALID": {
        "description": "Accept valid TAX_NUMBER_TYPE",
        "changes": [("TAX_NUMBER_TYPE", "SSN")]
    },
    "TC259a_TAX_NUMBER_TYPE_VALID": {
        "description": "Accept TAX_NUMBER_TYPE exact max size",
        "changes": [("TAX_NUMBER_TYPE", "S" * 100)]
    },
    "TC260_TAX_NUMBER_TYPE_OVERFLOW": {
        "description": "Reject TAX_NUMBER_TYPE overflow",
        "changes": [("TAX_NUMBER_TYPE", "T" * 101)]
    },
    # ============================================================
    # 101. BUSINESS_CLASSIFICATION_CODE (STRING 32, MULTIVALUE)
    # ============================================================
    "TC261_BUSINESS_CLASSIFICATION_CODE_VALID": {
        "description": "Accept valid BUSINESS_CLASSIFICATION_CODE multivalue",
        "changes": [("BUSINESS_CLASSIFICATION_CODE", "A01,B02,C03")]
    },
    "TC262_BUSINESS_CLASSIFICATION_CODE_MAX_SIZE_EXACT": {
        "description": "Accept BUSINESS_CLASSIFICATION_CODE exact max size",
        "changes": [("BUSINESS_CLASSIFICATION_CODE", "C" * 32)]
    },
    "TC263_BUSINESS_CLASSIFICATION_CODE_OVERFLOW": {
        "description": "Reject BUSINESS_CLASSIFICATION_CODE overflow",
        "changes": [("BUSINESS_CLASSIFICATION_CODE", "C" * 33)]
    },

    # ============================================================
    # 102. BUSINESS_CLASSIFICATION_SYSTEM (STRING 100)
    # ============================================================
    "TC264_BUSINESS_CLASSIFICATION_SYSTEM_VALID": {
        "description": "Accept valid BUSINESS_CLASSIFICATION_SYSTEM",
        "changes": [("BUSINESS_CLASSIFICATION_SYSTEM", "NAICS")]
    },
    "TC265_BUSINESS_CLASSIFICATION_SYSTEM_MAX_SIZE_EXACT": {
        "description": "Accept BUSINESS_CLASSIFICATION_SYSTEM exact max size",
        "changes": [("BUSINESS_CLASSIFICATION_SYSTEM", "S" * 100)]
    },
    "TC266_BUSINESS_CLASSIFICATION_SYSTEM_OVERFLOW": {
        "description": "Reject BUSINESS_CLASSIFICATION_SYSTEM overflow",
        "changes": [("BUSINESS_CLASSIFICATION_SYSTEM", "S" * 101)]
    },

    # ============================================================
    # 103. CUSTOMER_CHANNEL_REMOTE_FLAG (STRING 1)
    # ============================================================
    "TC267_CUSTOMER_CHANNEL_REMOTE_FLAG_VALID_Y": {
        "description": "Accept CUSTOMER_CHANNEL_REMOTE_FLAG Y",
        "changes": [("CUSTOMER_CHANNEL_REMOTE_FLAG", "Y")]
    },
    "TC268_CUSTOMER_CHANNEL_REMOTE_FLAG_VALID_OTHER": {
        "description": "Accept CUSTOMER_CHANNEL_REMOTE_FLAG any single character",
        "changes": [("CUSTOMER_CHANNEL_REMOTE_FLAG", "X")]
    },
    "TC269_CUSTOMER_CHANNEL_REMOTE_FLAG_OVERFLOW": {
        "description": "Reject CUSTOMER_CHANNEL_REMOTE_FLAG overflow",
        "changes": [("CUSTOMER_CHANNEL_REMOTE_FLAG", "YN")]
    },

    # ============================================================
    # 104. ADVERSE_MEDIA_FLAG_INGESTED (STRING 1)
    # ============================================================
    "TC270_ADVERSE_MEDIA_FLAG_VALID_Y": {
        "description": "Accept ADVERSE_MEDIA_FLAG_INGESTED Y",
        "changes": [("ADVERSE_MEDIA_FLAG_INGESTED", "Y")]
    },
    "TC271_ADVERSE_MEDIA_FLAG_OVERFLOW": {
        "description": "Reject ADVERSE_MEDIA_FLAG_INGESTED overflow",
        "changes": [("ADVERSE_MEDIA_FLAG_INGESTED", "YY")]
    },

    # ============================================================
    # 105. CUSTOMER_LEI (STRING 20)
    # ============================================================
    "TC272_CUSTOMER_LEI_VALID": {
        "description": "Accept valid CUSTOMER_LEI",
        "changes": [("CUSTOMER_LEI", "5493001KJTIIGC8Y1R12")]
    },
    "TC273_CUSTOMER_LEI_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_LEI exact max size",
        "changes": [("CUSTOMER_LEI", "L" * 20)]
    },
    "TC274_CUSTOMER_LEI_OVERFLOW": {
        "description": "Reject CUSTOMER_LEI overflow",
        "changes": [("CUSTOMER_LEI", "L" * 21)]
    },

    # ============================================================
    # 106. RCA_TYPE_INGESTED (STRING 30, LOOKUP)
    # ============================================================
    "TC275_RCA_TYPE_VALID_LOW": {
        "description": "Accept RCA_TYPE_INGESTED Low",
        "changes": [("RCA_TYPE_INGESTED", "RCA Low")]
    },
    "TC275A_RCA_TYPE_MAX_SIZE_EXACT": {
        "description": "Accept RCA_TYPE_INGESTED exact max size",
        "changes": [("RCA_TYPE_INGESTED", "R" * 30)]
    },
    "TC276_RCA_TYPE_INVALID": {
        "description": "Reject invalid RCA_TYPE_INGESTED",
        "changes": [("RCA_TYPE_INGESTED", "INVALID")]
    },
    "TC277_RCA_TYPE_OVERFLOW": {
        "description": "Reject RCA_TYPE_INGESTED overflow",
        "changes": [("RCA_TYPE_INGESTED", "R" * 31)]
    },

    # ============================================================
    # 107. SIE_FLAG_INGESTED (STRING 1)
    # ============================================================
    "TC278_SIE_FLAG_VALID_Y": {
        "description": "Accept SIE_FLAG_INGESTED Y",
        "changes": [("SIE_FLAG_INGESTED", "Y")]
    },
    "TC279_SIE_FLAG_OVERFLOW": {
        "description": "Reject SIE_FLAG_INGESTED overflow",
        "changes": [("SIE_FLAG_INGESTED", "YY")]
    },

    # ============================================================
    # 108. SIE_TYPE_INGESTED (STRING 1, LOOKUP CODE)
    # ============================================================
    "TC280_SIE_TYPE_VALID": {
        "description": "Accept SIE_TYPE_INGESTED single character code",
        "changes": [("SIE_TYPE_INGESTED", "L")]
    },
    "TC281_SIE_TYPE_OVERFLOW": {
        "description": "Reject SIE_TYPE_INGESTED overflow",
        "changes": [("SIE_TYPE_INGESTED", "LL")]
    },

    # ============================================================
    # 109. ON_INTERNAL_WATCHLIST_FLAG_INGESTED (STRING 1)
    # ============================================================
    "TC282_ON_INTERNAL_WATCHLIST_FLAG_VALID_Y": {
        "description": "Accept ON_INTERNAL_WATCHLIST_FLAG_INGESTED Y",
        "changes": [("ON_INTERNAL_WATCHLIST_FLAG_INGESTED", "Y")]
    },
    "TC283_ON_INTERNAL_WATCHLIST_FLAG_OVERFLOW": {
        "description": "Reject ON_INTERNAL_WATCHLIST_FLAG_INGESTED overflow",
        "changes": [("ON_INTERNAL_WATCHLIST_FLAG_INGESTED", "YY")]
    },

    # ============================================================
    # 110. ID_VALIDATION_STATUS_CODE_INGESTED (STRING 30, LOOKUP)
    # ============================================================
    "TC284_ID_VALIDATION_STATUS_VALID": {
        "description": "Accept valid ID_VALIDATION_STATUS_CODE_INGESTED",
        "changes": [("ID_VALIDATION_STATUS_CODE_INGESTED", "Passed")]
    },
    "TC284A_ID_VALIDATION_STATUS_VALID_MAX_SIZE_EXACT": {
        "description": "Accept ID_VALIDATION_STATUS_CODE_INGESTED exact max size",
        "changes": [("ID_VALIDATION_STATUS_CODE_INGESTED", "P" * 30)]
    },
    "TC285_ID_VALIDATION_STATUS_INVALID": {
        "description": "Reject invalid ID_VALIDATION_STATUS_CODE_INGESTED",
        "changes": [("ID_VALIDATION_STATUS_CODE_INGESTED", "UNKNOWN")]
    },
    "TC286_ID_VALIDATION_STATUS_OVERFLOW": {
        "description": "Reject ID_VALIDATION_STATUS_CODE_INGESTED overflow",
        "changes": [("ID_VALIDATION_STATUS_CODE_INGESTED", "I" * 31)]
    },

    # ============================================================
    # 111. COUNTRIES_TRADED_WITH (STRING 100, MULTIVALUE)
    # ============================================================
    "TC287_COUNTRIES_TRADED_WITH_VALID": {
        "description": "Accept valid COUNTRIES_TRADED_WITH values",
        "changes": [("COUNTRIES_TRADED_WITH", "US,DE,FR")]
    },
    "TC287A_COUNTRIES_TRADED_WITH_MAX_SIZE_EXACT": {
        "description": "Accept COUNTRIES_TRADED_WITH exact max size",
        "changes": [("COUNTRIES_TRADED_WITH", "U" * 100)]
    },
    "TC288_COUNTRIES_TRADED_WITH_OVERFLOW": {
        "description": "Reject COUNTRIES_TRADED_WITH overflow",
        "changes": [("COUNTRIES_TRADED_WITH", "C" * 101)]
    },

    # ============================================================
    # 112. SOURCE_OF_INCOME (STRING 100, MULTIVALUE)
    # ============================================================
    "TC289_SOURCE_OF_INCOME_VALID": {
        "description": "Accept valid SOURCE_OF_INCOME",
        "changes": [("SOURCE_OF_INCOME", "SALARY,BONUS")]
    },
    "TC289A_SOURCE_OF_INCOME_MAX_SIZE_EXACT": {
        "description": "Accept SOURCE_OF_INCOME exact max size",
        "changes": [("SOURCE_OF_INCOME", "S" * 100)]
    },
    "TC290_SOURCE_OF_INCOME_OVERFLOW": {
        "description": "Reject SOURCE_OF_INCOME overflow",
        "changes": [("SOURCE_OF_INCOME", "S" * 101)]
    },

    # ============================================================
    # 113. SOURCE_OF_WEALTH (STRING 100, MULTIVALUE)
    # ============================================================
    "TC291_SOURCE_OF_WEALTH_VALID": {
        "description": "Accept valid SOURCE_OF_WEALTH",
        "changes": [("SOURCE_OF_WEALTH", "BUSINESS,INVESTMENTS")]
    },
    "TC291A_SOURCE_OF_WEALTH_MAX_SIZE_EXACT": {
        "description": "Accept SOURCE_OF_WEALTH exact max size",
        "changes": [("SOURCE_OF_WEALTH", "B" * 100)]
    },
    "TC292_SOURCE_OF_WEALTH_OVERFLOW": {
        "description": "Reject SOURCE_OF_WEALTH overflow",
        "changes": [("SOURCE_OF_WEALTH", "W" * 101)]
    },

    # ============================================================
    # 114. COUNTRIES_OF_OPERATION (STRING 100, MULTIVALUE)
    # ============================================================
    "TC293_COUNTRIES_OF_OPERATION_VALID": {
        "description": "Accept valid COUNTRIES_OF_OPERATION",
        "changes": [("COUNTRIES_OF_OPERATION", "US,GB,DE")]
    },
    "TC293A_COUNTRIES_OF_OPERATION_MAX_SIZE_EXACT": {
        "description": "Accept COUNTRIES_OF_OPERATION exact max size",
        "changes": [("COUNTRIES_OF_OPERATION", "U" * 100)]
    },
    "TC294_COUNTRIES_OF_OPERATION_OVERFLOW": {
        "description": "Reject COUNTRIES_OF_OPERATION overflow",
        "changes": [("COUNTRIES_OF_OPERATION", "C" * 101)]
    },

    # ============================================================
    # 115. GROSS_MONTHLY_INCOME (DECIMAL 16,2)
    # ============================================================
    "TC295_GROSS_MONTHLY_INCOME_VALID": {
        "description": "Accept valid GROSS_MONTHLY_INCOME",
        "changes": [("GROSS_MONTHLY_INCOME", 7500.25)]
    },
    "TC296_GROSS_MONTHLY_INCOME_NEGATIVE": {
        "description": "Reject negative GROSS_MONTHLY_INCOME",
        "changes": [("GROSS_MONTHLY_INCOME", -100.00)]
    },
    "TC297_GROSS_MONTHLY_INCOME_TYPE_OVERFLOW": {
        "description": "Reject GROSS_MONTHLY_INCOME exceeding DECIMAL precision",
        "changes": [("GROSS_MONTHLY_INCOME", 100000000000000.00)]
    },
    # ============================================================
    # REYL CUSTOM FIELDS
    # ============================================================

    # ============================================================
    # 116. NEGATIVE_NEWS (STRING 1)
    # ============================================================
    "TC298_NEGATIVE_NEWS_VALID_Y": {
        "description": "Accept NEGATIVE_NEWS with single character Y",
        "changes": [("NEGATIVE_NEWS", "Y")]
    },
    "TC299_NEGATIVE_NEWS_VALID_OTHER": {
        "description": "Accept NEGATIVE_NEWS with any single character",
        "changes": [("NEGATIVE_NEWS", "X")]
    },
    "TC300_NEGATIVE_NEWS_OVERFLOW": {
        "description": "Reject NEGATIVE_NEWS overflow",
        "changes": [("NEGATIVE_NEWS", "YN")]
    },

    # ============================================================
    # 117. NEGATIVE_NEWS_MITIGATION (STRING 1)
    # ============================================================
    "TC301_NEGATIVE_NEWS_MITIGATION_VALID_Y": {
        "description": "Accept NEGATIVE_NEWS_MITIGATION with single character Y",
        "changes": [("NEGATIVE_NEWS_MITIGATION", "Y")]
    },
    "TC302_NEGATIVE_NEWS_MITIGATION_OVERFLOW": {
        "description": "Reject NEGATIVE_NEWS_MITIGATION overflow",
        "changes": [("NEGATIVE_NEWS_MITIGATION", "YY")]
    },

    # ============================================================
    # 118. NN_MITIGATION_COMMENT (STRING 5000)
    # ============================================================
    "TC303_NN_MITIGATION_COMMENT_VALID": {
        "description": "Accept valid NN_MITIGATION_COMMENT",
        "changes": [("NN_MITIGATION_COMMENT", "Mitigation details provided")]
    },
    "TC304_NN_MITIGATION_COMMENT_MAX_SIZE_EXACT": {
        "description": "Accept NN_MITIGATION_COMMENT exact max size",
        "changes": [("NN_MITIGATION_COMMENT", "C" * 5000)]
    },
    "TC305_NN_MITIGATION_COMMENT_OVERFLOW": {
        "description": "Reject NN_MITIGATION_COMMENT overflow",
        "changes": [("NN_MITIGATION_COMMENT", "C" * 5001)]
    },

    # ============================================================
    # 119. NN_SOURCE (STRING 32, MULTIVALUE LOOKUP)
    # ============================================================
    "TC306_NN_SOURCE_VALID": {
        "description": "Accept valid NN_SOURCE value",
        "changes": [("NN_SOURCE", "World-Check")]
    },
    "TC307_NN_SOURCE_MAX_SIZE_EXACT": {
        "description": "Accept NN_SOURCE exact max size",
        "changes": [("NN_SOURCE", "S" * 32)]
    },
    "TC308_NN_SOURCE_OVERFLOW": {
        "description": "Reject NN_SOURCE overflow",
        "changes": [("NN_SOURCE", "S" * 33)]
    },

    # ============================================================
    # 120. BUSINESS_RELATIONS (STRING 60)
    # ============================================================
    "TC309_BUSINESS_RELATIONS_VALID": {
        "description": "Accept valid BUSINESS_RELATIONS",
        "changes": [("BUSINESS_RELATIONS", "Key suppliers and customers")]
    },
    "TC310_BUSINESS_RELATIONS_MAX_SIZE_EXACT": {
        "description": "Accept BUSINESS_RELATIONS exact max size",
        "changes": [("BUSINESS_RELATIONS", "B" * 60)]
    },
    "TC311_BUSINESS_RELATIONS_OVERFLOW": {
        "description": "Reject BUSINESS_RELATIONS overflow",
        "changes": [("BUSINESS_RELATIONS", "B" * 61)]
    },

    # ============================================================
    # 121. CLASS_OF_BENEFICIARIES (STRING 2)
    # ============================================================
    "TC312_CLASS_OF_BENEFICIARIES_VALID": {
        "description": "Accept valid CLASS_OF_BENEFICIARIES",
        "changes": [("CLASS_OF_BENEFICIARIES", "A1")]
    },
    "TC313_CLASS_OF_BENEFICIARIES_OVERFLOW": {
        "description": "Reject CLASS_OF_BENEFICIARIES overflow",
        "changes": [("CLASS_OF_BENEFICIARIES", "ABC")]
    },

    # ============================================================
    # 122. RELATIONSHIP_NATURE (STRING 115, MULTIVALUE)
    # ============================================================
    "TC314_RELATIONSHIP_NATURE_VALID": {
        "description": "Accept valid RELATIONSHIP_NATURE",
        "changes": [("RELATIONSHIP_NATURE", "LONG_TERM,BUSINESS")]
    },
    "TC315_RELATIONSHIP_NATURE_MAX_SIZE_EXACT": {
        "description": "Accept RELATIONSHIP_NATURE exact max size",
        "changes": [("RELATIONSHIP_NATURE", "R" * 115)]
    },
    "TC316_RELATIONSHIP_NATURE_OVERFLOW": {
        "description": "Reject RELATIONSHIP_NATURE overflow",
        "changes": [("RELATIONSHIP_NATURE", "R" * 116)]
    },

    # ============================================================
    # 123. RELATIONSHIP_SCOPE (STRING 80, MULTIVALUE)
    # ============================================================
    "TC317_RELATIONSHIP_SCOPE_VALID": {
        "description": "Accept valid RELATIONSHIP_SCOPE",
        "changes": [("RELATIONSHIP_SCOPE", "INVESTMENT,SERVICES")]
    },
    "TC318_RELATIONSHIP_SCOPE_MAX_SIZE_EXACT": {
        "description": "Accept RELATIONSHIP_SCOPE exact max size",
        "changes": [("RELATIONSHIP_SCOPE", "S" * 80)]
    },
    "TC319_RELATIONSHIP_SCOPE_OVERFLOW": {
        "description": "Reject RELATIONSHIP_SCOPE overflow",
        "changes": [("RELATIONSHIP_SCOPE", "S" * 81)]
    },

    # ============================================================
    # 124. MARKET_SENSITIVE_INFORMATION (STRING 1)
    # ============================================================
    "TC320_MARKET_SENSITIVE_INFORMATION_VALID_Y": {
        "description": "Accept MARKET_SENSITIVE_INFORMATION Y",
        "changes": [("MARKET_SENSITIVE_INFORMATION", "Y")]
    },
    "TC321_MARKET_SENSITIVE_INFORMATION_OVERFLOW": {
        "description": "Reject MARKET_SENSITIVE_INFORMATION overflow",
        "changes": [("MARKET_SENSITIVE_INFORMATION", "YY")]
    },

    # ============================================================
    # 125. SAR (STRING 1)
    # ============================================================
    "TC322_SAR_VALID_Y": {
        "description": "Accept SAR Y",
        "changes": [("SAR", "Y")]
    },
    "TC323_SAR_OVERFLOW": {
        "description": "Reject SAR overflow",
        "changes": [("SAR", "YN")]
    },

    # ============================================================
    # 126. SAFE_DEPOSIT_BOXES (NUMBER, DEFAULT 0)
    # ============================================================
    "TC324_SAFE_DEPOSIT_BOXES_VALID": {
        "description": "Accept valid SAFE_DEPOSIT_BOXES value",
        "changes": [("SAFE_DEPOSIT_BOXES", 2)]
    },
    "TC325_SAFE_DEPOSIT_BOXES_NEGATIVE": {
        "description": "Reject negative SAFE_DEPOSIT_BOXES value",
        "changes": [("SAFE_DEPOSIT_BOXES", -1)]
    },

    # ============================================================
    # 127. PUBLIC_FUNDS (STRING 1)
    # ============================================================
    "TC326_PUBLIC_FUNDS_VALID_Y": {
        "description": "Accept PUBLIC_FUNDS Y",
        "changes": [("PUBLIC_FUNDS", "Y")]
    },
    "TC327_PUBLIC_FUNDS_OVERFLOW": {
        "description": "Reject PUBLIC_FUNDS overflow",
        "changes": [("PUBLIC_FUNDS", "YY")]
    },

    # ============================================================
    # 128. CRIMINAL_LEGAL_PROCEEDINGS_FO (STRING 1)
    # ============================================================
    "TC328_CLP_FO_VALID_Y": {
        "description": "Accept CRIMINAL_LEGAL_PROCEEDINGS_FO Y",
        "changes": [("CRIMINAL_LEGAL_PROCEEDINGS_FO", "Y")]
    },
    "TC329_CLP_FO_OVERFLOW": {
        "description": "Reject CRIMINAL_LEGAL_PROCEEDINGS_FO overflow",
        "changes": [("CRIMINAL_LEGAL_PROCEEDINGS_FO", "YY")]
    },

    # ============================================================
    # 129. CRIMINAL_LEGAL_PROCEEDINGS_AFC (STRING 1)
    # ============================================================
    "TC330_CLP_AFC_VALID_Y": {
        "description": "Accept CRIMINAL_LEGAL_PROCEEDINGS_AFC Y",
        "changes": [("CRIMINAL_LEGAL_PROCEEDINGS_AFC", "Y")]
    },
    "TC331_CLP_AFC_OVERFLOW": {
        "description": "Reject CRIMINAL_LEGAL_PROCEEDINGS_AFC overflow",
        "changes": [("CRIMINAL_LEGAL_PROCEEDINGS_AFC", "YN")]
    },

    # ============================================================
    # 130. COMPANIES_ISSUING_BEARER_SHARES (STRING 1)
    # ============================================================
    "TC332_COMPANIES_ISSUING_BEARER_SHARES_VALID_Y": {
        "description": "Accept COMPANIES_ISSUING_BEARER_SHARES Y",
        "changes": [("COMPANIES_ISSUING_BEARER_SHARES", "Y")]
    },
    "TC333_COMPANIES_ISSUING_BEARER_SHARES_OVERFLOW": {
        "description": "Reject COMPANIES_ISSUING_BEARER_SHARES overflow",
        "changes": [("COMPANIES_ISSUING_BEARER_SHARES", "YY")]
    },

    # ============================================================
    # 131. ARMAMENTS_FLAG (STRING 1)
    # ============================================================
    "TC334_ARMAMENTS_FLAG_VALID_Y": {
        "description": "Accept ARMAMENTS_FLAG with single character",
        "changes": [("ARMAMENTS_FLAG", "Y")]
    },
    "TC335_ARMAMENTS_FLAG_VALID_OTHER": {
        "description": "Accept ARMAMENTS_FLAG with any single character",
        "changes": [("ARMAMENTS_FLAG", "X")]
    },
    "TC336_ARMAMENTS_FLAG_MAX_SIZE_EXACT": {
        "description": "Accept ARMAMENTS_FLAG exact max size (1)",
        "changes": [("ARMAMENTS_FLAG", "Y")]
    },
    "TC337_ARMAMENTS_FLAG_OVERFLOW": {
        "description": "Reject ARMAMENTS_FLAG overflow",
        "changes": [("ARMAMENTS_FLAG", "YY")]
    },

    # ============================================================
    # 132. OPCO_FO (STRING 1, allowed A/B)
    # ============================================================
    "TC338_OPCO_FO_VALID_A": {
        "description": "Accept OPCO_FO value A",
        "changes": [("OPCO_FO", "A")]
    },
    "TC339_OPCO_FO_VALID_B": {
        "description": "Accept OPCO_FO value B",
        "changes": [("OPCO_FO", "B")]
    },
    "TC340_OPCO_FO_MAX_SIZE_EXACT": {
        "description": "Accept OPCO_FO exact max size (1)",
        "changes": [("OPCO_FO", "A")]
    },
    "TC341_OPCO_FO_INVALID_VALUE": {
        "description": "Reject OPCO_FO invalid value",
        "changes": [("OPCO_FO", "Y")]
    },
    "TC342_OPCO_FO_OVERFLOW": {
        "description": "Reject OPCO_FO overflow",
        "changes": [("OPCO_FO", "AB")]
    },

    # ============================================================
    # 133. OPCO_AFC (STRING 1, allowed A/B)
    # ============================================================
    "TC343_OPCO_AFC_VALID_A": {
        "description": "Accept OPCO_AFC value A",
        "changes": [("OPCO_AFC", "A")]
    },
    "TC344_OPCO_AFC_MAX_SIZE_EXACT": {
        "description": "Accept OPCO_AFC exact max size (1)",
        "changes": [("OPCO_AFC", "A")]
    },
    "TC345_OPCO_AFC_OVERFLOW": {
        "description": "Reject OPCO_AFC overflow",
        "changes": [("OPCO_AFC", "AB")]
    },

    # ============================================================
    # 134. EXISTING_CLIENT (STRING 1)
    # ============================================================
    "TC346_EXISTING_CLIENT_VALID_Y": {
        "description": "Accept EXISTING_CLIENT Y",
        "changes": [("EXISTING_CLIENT", "Y")]
    },
    "TC347_EXISTING_CLIENT_VALID_OTHER": {
        "description": "Accept EXISTING_CLIENT any single character",
        "changes": [("EXISTING_CLIENT", "N")]
    },
    "TC348_EXISTING_CLIENT_MAX_SIZE_EXACT": {
        "description": "Accept EXISTING_CLIENT exact max size (1)",
        "changes": [("EXISTING_CLIENT", "Y")]
    },
    "TC349_EXISTING_CLIENT_OVERFLOW": {
        "description": "Reject EXISTING_CLIENT overflow",
        "changes": [("EXISTING_CLIENT", "YN")]
    },

    # ============================================================
    # 135. ONBOARDING_TYPE (STRING 10)
    # ============================================================
    "TC350_ONBOARDING_TYPE_VALID": {
        "description": "Accept valid ONBOARDING_TYPE",
        "changes": [("ONBOARDING_TYPE", "Individual")]
    },
    "TC351_ONBOARDING_TYPE_MAX_SIZE_EXACT": {
        "description": "Accept ONBOARDING_TYPE exact max size (10)",
        "changes": [("ONBOARDING_TYPE", "T" * 10)]
    },
    "TC352_ONBOARDING_TYPE_OVERFLOW": {
        "description": "Reject ONBOARDING_TYPE overflow",
        "changes": [("ONBOARDING_TYPE", "T" * 11)]
    },

    # ============================================================
    # 136. ONBOARDING_SUB_TYPE (STRING 29)
    # ============================================================
    "TC353_ONBOARDING_SUB_TYPE_VALID": {
        "description": "Accept valid ONBOARDING_SUB_TYPE",
        "changes": [("ONBOARDING_SUB_TYPE", "Employee account")]
    },
    "TC354_ONBOARDING_SUB_TYPE_MAX_SIZE_EXACT": {
        "description": "Accept ONBOARDING_SUB_TYPE exact max size (29)",
        "changes": [("ONBOARDING_SUB_TYPE", "S" * 29)]
    },
    "TC355_ONBOARDING_SUB_TYPE_OVERFLOW": {
        "description": "Reject ONBOARDING_SUB_TYPE overflow",
        "changes": [("ONBOARDING_SUB_TYPE", "S" * 30)]
    },

    # ============================================================
    # 137. RELATION_BIOGRAPHY (STRING 4000)
    # ============================================================
    "TC356_RELATION_BIOGRAPHY_VALID": {
        "description": "Accept valid RELATION_BIOGRAPHY",
        "changes": [("RELATION_BIOGRAPHY", "Relationship description")]
    },
    "TC357_RELATION_BIOGRAPHY_MAX_SIZE_EXACT": {
        "description": "Accept RELATION_BIOGRAPHY exact max size (4000)",
        "changes": [("RELATION_BIOGRAPHY", "R" * 4000)]
    },
    "TC358_RELATION_BIOGRAPHY_OVERFLOW": {
        "description": "Reject RELATION_BIOGRAPHY overflow",
        "changes": [("RELATION_BIOGRAPHY", "R" * 4001)]
    },

    # ============================================================
    # 138. IDENTIFICATION_NUMBER (STRING 100)
    # ============================================================
    "TC359_IDENTIFICATION_NUMBER_VALID": {
        "description": "Accept valid IDENTIFICATION_NUMBER",
        "changes": [("IDENTIFICATION_NUMBER", "ID123456789")]
    },
    "TC360_IDENTIFICATION_NUMBER_MAX_SIZE_EXACT": {
        "description": "Accept IDENTIFICATION_NUMBER exact max size (100)",
        "changes": [("IDENTIFICATION_NUMBER", "I" * 100)]
    },
    "TC361_IDENTIFICATION_NUMBER_OVERFLOW": {
        "description": "Reject IDENTIFICATION_NUMBER overflow",
        "changes": [("IDENTIFICATION_NUMBER", "I" * 101)]
    },

    # ============================================================
    # 139. LEGAL_FORM (STRING 36)
    # ============================================================
    "TC362_LEGAL_FORM_VALID": {
        "description": "Accept valid LEGAL_FORM",
        "changes": [("LEGAL_FORM", "Foundation")]
    },
    "TC363_LEGAL_FORM_MAX_SIZE_EXACT": {
        "description": "Accept LEGAL_FORM exact max size (36)",
        "changes": [("LEGAL_FORM", "L" * 36)]
    },
    "TC364_LEGAL_FORM_OVERFLOW": {
        "description": "Reject LEGAL_FORM overflow",
        "changes": [("LEGAL_FORM", "L" * 37)]
    },

    # ============================================================
    # 140. COUNTRY_OF_REGISTERED_OFFICE (STRING 50)
    # ============================================================
    "TC365_COUNTRY_OF_REGISTERED_OFFICE_VALID": {
        "description": "Accept valid COUNTRY_OF_REGISTERED_OFFICE",
        "changes": [("COUNTRY_OF_REGISTERED_OFFICE", "Switzerland")]
    },
    "TC366_COUNTRY_OF_REGISTERED_OFFICE_MAX_SIZE_EXACT": {
        "description": "Accept COUNTRY_OF_REGISTERED_OFFICE exact max size (50)",
        "changes": [("COUNTRY_OF_REGISTERED_OFFICE", "C" * 50)]
    },
    "TC367_COUNTRY_OF_REGISTERED_OFFICE_OVERFLOW": {
        "description": "Reject COUNTRY_OF_REGISTERED_OFFICE overflow",
        "changes": [("COUNTRY_OF_REGISTERED_OFFICE", "C" * 51)]
    },

    # ============================================================
    # 141. MANDATE_OPENING_PLACE (STRING 64)
    # ============================================================
    "TC368_MANDATE_OPENING_PLACE_VALID": {
        "description": "Accept valid MANDATE_OPENING_PLACE",
        "changes": [("MANDATE_OPENING_PLACE", "Open within REYL offices")]
    },
    "TC369_MANDATE_OPENING_PLACE_MAX_SIZE_EXACT": {
        "description": "Accept MANDATE_OPENING_PLACE exact max size (64)",
        "changes": [("MANDATE_OPENING_PLACE", "M" * 64)]
    },
    "TC370_MANDATE_OPENING_PLACE_OVERFLOW": {
        "description": "Reject MANDATE_OPENING_PLACE overflow",
        "changes": [("MANDATE_OPENING_PLACE", "M" * 65)]
    },

    # ============================================================
    # 142. REVERSE_SOLICITATION (STRING 5000)
    # ============================================================
    "TC371_REVERSE_SOLICITATION_VALID": {
        "description": "Accept valid REVERSE_SOLICITATION",
        "changes": [("REVERSE_SOLICITATION", "Y MET_ON 20240101 MEETING_PLACE BRANCH")]
    },
    "TC372_REVERSE_SOLICITATION_MAX_SIZE_EXACT": {
        "description": "Accept REVERSE_SOLICITATION exact max size (5000)",
        "changes": [("REVERSE_SOLICITATION", "R" * 5000)]
    },
    "TC373_REVERSE_SOLICITATION_OVERFLOW": {
        "description": "Reject REVERSE_SOLICITATION overflow",
        "changes": [("REVERSE_SOLICITATION", "R" * 5001)]
    },

    # ============================================================
    # 143. CLIENT_INTRODUCED_BY (STRING 1000)
    # ============================================================
    "TC374_CLIENT_INTRODUCED_BY_VALID": {
        "description": "Accept valid CLIENT_INTRODUCED_BY",
        "changes": [("CLIENT_INTRODUCED_BY", "Existing client")]
    },
    "TC375_CLIENT_INTRODUCED_BY_MAX_SIZE_EXACT": {
        "description": "Accept CLIENT_INTRODUCED_BY exact max size (1000)",
        "changes": [("CLIENT_INTRODUCED_BY", "C" * 1000)]
    },
    "TC376_CLIENT_INTRODUCED_BY_OVERFLOW": {
        "description": "Reject CLIENT_INTRODUCED_BY overflow",
        "changes": [("CLIENT_INTRODUCED_BY", "C" * 1001)]
    },

    # ============================================================
    # 144. RELATIONSHIP_WITH_OTHER_CLIENTS (STRING 5000)
    # ============================================================
    "TC377_RELATIONSHIP_WITH_OTHER_CLIENTS_VALID": {
        "description": "Accept valid RELATIONSHIP_WITH_OTHER_CLIENTS",
        "changes": [("RELATIONSHIP_WITH_OTHER_CLIENTS", "Related client information")]
    },
    "TC378_RELATIONSHIP_WITH_OTHER_CLIENTS_MAX_SIZE_EXACT": {
        "description": "Accept RELATIONSHIP_WITH_OTHER_CLIENTS exact max size (5000)",
        "changes": [("RELATIONSHIP_WITH_OTHER_CLIENTS", "R" * 5000)]
    },
    "TC379_RELATIONSHIP_WITH_OTHER_CLIENTS_OVERFLOW": {
        "description": "Reject RELATIONSHIP_WITH_OTHER_CLIENTS overflow",
        "changes": [("RELATIONSHIP_WITH_OTHER_CLIENTS", "R" * 5001)]
    },

    # ============================================================
    # 145. SIGNING_POWER (STRING 5000)
    # ============================================================
    "TC380_SIGNING_POWER_VALID": {
        "description": "Accept valid SIGNING_POWER",
        "changes": [("SIGNING_POWER", "Single signature")]
    },
    "TC381_SIGNING_POWER_MAX_SIZE_EXACT": {
        "description": "Accept SIGNING_POWER exact max size (5000)",
        "changes": [("SIGNING_POWER", "S" * 5000)]
    },
    "TC382_SIGNING_POWER_OVERFLOW": {
        "description": "Reject SIGNING_POWER overflow",
        "changes": [("SIGNING_POWER", "S" * 5001)]
    },

    # ============================================================
    # 146. SIGNING_POWER_JOINT_BY (STRING 5000)
    # ============================================================
    "TC383_SIGNING_POWER_JOINT_BY_VALID": {
        "description": "Accept valid SIGNING_POWER_JOINT_BY",
        "changes": [("SIGNING_POWER_JOINT_BY", "Joint by two directors")]
    },
    "TC384_SIGNING_POWER_JOINT_BY_MAX_SIZE_EXACT": {
        "description": "Accept SIGNING_POWER_JOINT_BY exact max size (5000)",
        "changes": [("SIGNING_POWER_JOINT_BY", "J" * 5000)]
    },
    "TC385_SIGNING_POWER_JOINT_BY_OVERFLOW": {
        "description": "Reject SIGNING_POWER_JOINT_BY overflow",
        "changes": [("SIGNING_POWER_JOINT_BY", "J" * 5001)]
    },

    # ============================================================
    # 151. NUMBER_OF_MANDATES (NUMBER)
    # ============================================================
    "TC386_NUMBER_OF_MANDATES_VALID": {
        "description": "Accept valid NUMBER_OF_MANDATES",
        "changes": [("NUMBER_OF_MANDATES", 3)]
    },
    "TC387_NUMBER_OF_MANDATES_NEGATIVE": {
        "description": "Reject negative NUMBER_OF_MANDATES",
        "changes": [("NUMBER_OF_MANDATES", -1)]
    },

    # ============================================================
    # 152. AUM (DECIMAL)
    # ============================================================
    "TC388_AUM_VALID": {
        "description": "Accept valid AUM value",
        "changes": [("AUM", 2500000.00)]
    },
    "TC389_AUM_NEGATIVE": {
        "description": "Reject negative AUM",
        "changes": [("AUM", -100.00)]
    },

    # ============================================================
    # 153. EXPECTED_INITIAL_DEPOSIT_AMOUNT (DECIMAL 16,2)
    # ============================================================
    "TC390_EXPECTED_INITIAL_DEPOSIT_AMOUNT_MAX_VALUE": {
        "description": "Accept EXPECTED_INITIAL_DEPOSIT_AMOUNT with maximum valid DECIMAL(16,2) value",
        "changes": [("EXPECTED_INITIAL_DEPOSIT_AMOUNT", 99999999999999.99)]
    },
    "TC391_EXPECTED_INITIAL_DEPOSIT_AMOUNT_TYPE_OVERFLOW": {
        "description": "Reject EXPECTED_INITIAL_DEPOSIT_AMOUNT exceeding DECIMAL(16,2)",
        "changes": [("EXPECTED_INITIAL_DEPOSIT_AMOUNT", 100000000000000.00)]
    },

    # ============================================================
    # 154. EXPECTED_INITIAL_DEPOSIT_CCY (STRING 3)
    # ============================================================
    "TC392_EXPECTED_INITIAL_DEPOSIT_CCY_VALID": {
        "description": "Accept valid EXPECTED_INITIAL_DEPOSIT_CCY",
        "changes": [("EXPECTED_INITIAL_DEPOSIT_CCY", "CHF")]
    },
    "TC393_EXPECTED_INITIAL_DEPOSIT_CCY_MAX_SIZE_EXACT": {
        "description": "Accept EXPECTED_INITIAL_DEPOSIT_CCY exact max size (3)",
        "changes": [("EXPECTED_INITIAL_DEPOSIT_CCY", "USD")]
    },
    "TC394_EXPECTED_INITIAL_DEPOSIT_CCY_OVERFLOW": {
        "description": "Reject EXPECTED_INITIAL_DEPOSIT_CCY overflow",
        "changes": [("EXPECTED_INITIAL_DEPOSIT_CCY", "USDX")]
    },

    # ============================================================
    # 155. METHOD_OF_DELIVERY (STRING 1000)
    # ============================================================
    "TC395_METHOD_OF_DELIVERY_VALID": {
        "description": "Accept valid METHOD_OF_DELIVERY",
        "changes": [("METHOD_OF_DELIVERY", "Bank Transfer")]
    },
    "TC396_METHOD_OF_DELIVERY_MAX_SIZE_EXACT": {
        "description": "Accept METHOD_OF_DELIVERY exact max size (1000)",
        "changes": [("METHOD_OF_DELIVERY", "M" * 1000)]
    },
    "TC397_METHOD_OF_DELIVERY_OVERFLOW": {
        "description": "Reject METHOD_OF_DELIVERY overflow",
        "changes": [("METHOD_OF_DELIVERY", "M" * 1001)]
    },

    # ============================================================
    # 156. TRANSFER_ORIGINATOR_NAME (STRING 64)
    # ============================================================
    "TC398_TRANSFER_ORIGINATOR_NAME_VALID": {
        "description": "Accept valid TRANSFER_ORIGINATOR_NAME",
        "changes": [("TRANSFER_ORIGINATOR_NAME", "John Doe")]
    },
    "TC399_TRANSFER_ORIGINATOR_NAME_MAX_SIZE_EXACT": {
        "description": "Accept TRANSFER_ORIGINATOR_NAME exact max size (64)",
        "changes": [("TRANSFER_ORIGINATOR_NAME", "T" * 64)]
    },
    "TC400_TRANSFER_ORIGINATOR_NAME_OVERFLOW": {
        "description": "Reject TRANSFER_ORIGINATOR_NAME overflow",
        "changes": [("TRANSFER_ORIGINATOR_NAME", "T" * 65)]
    },

    # ============================================================
    # 157. ORIGINATOR_COUNTRY (STRING 14)
    # ============================================================
    "TC401_ORIGINATOR_COUNTRY_VALID": {
        "description": "Accept valid ORIGINATOR_COUNTRY",
        "changes": [("ORIGINATOR_COUNTRY", "CH")]
    },
    "TC402_ORIGINATOR_COUNTRY_MAX_SIZE_EXACT": {
        "description": "Accept ORIGINATOR_COUNTRY exact max size (14)",
        "changes": [("ORIGINATOR_COUNTRY", "C" * 14)]
    },
    "TC403_ORIGINATOR_COUNTRY_OVERFLOW": {
        "description": "Reject ORIGINATOR_COUNTRY overflow",
        "changes": [("ORIGINATOR_COUNTRY", "C" * 15)]
    },

    # ============================================================
    # 158. OTHER_BANKING_RELATIONSHIP (STRING 5000)
    # ============================================================
    "TC404_OTHER_BANKING_RELATIONSHIP_VALID": {
        "description": "Accept valid OTHER_BANKING_RELATIONSHIP",
        "changes": [("OTHER_BANKING_RELATIONSHIP", "Other banking relationship description")]
    },
    "TC405_OTHER_BANKING_RELATIONSHIP_MAX_SIZE_EXACT": {
        "description": "Accept OTHER_BANKING_RELATIONSHIP exact max size (5000)",
        "changes": [("OTHER_BANKING_RELATIONSHIP", "O" * 5000)]
    },
    "TC406_OTHER_BANKING_RELATIONSHIP_OVERFLOW": {
        "description": "Reject OTHER_BANKING_RELATIONSHIP overflow",
        "changes": [("OTHER_BANKING_RELATIONSHIP", "O" * 5001)]
    },

    # ============================================================
    # 159. INCOMING_SUBSEQUENT_TRANSFER (STRING 1)
    # ============================================================
    "TC407_INCOMING_SUBSEQUENT_TRANSFER_VALID": {
        "description": "Accept INCOMING_SUBSEQUENT_TRANSFER single character",
        "changes": [("INCOMING_SUBSEQUENT_TRANSFER", "Y")]
    },
    "TC408_INCOMING_SUBSEQUENT_TRANSFER_OVERFLOW": {
        "description": "Reject INCOMING_SUBSEQUENT_TRANSFER overflow",
        "changes": [("INCOMING_SUBSEQUENT_TRANSFER", "YN")]
    },

    # ============================================================
    # 160. EXPECTED_NUMBER_TXN_YEARLY (NUMBER)
    # ============================================================
    "TC409_EXPECTED_NUMBER_TXN_YEARLY_VALID": {
        "description": "Accept valid EXPECTED_NUMBER_TXN_YEARLY",
        "changes": [("EXPECTED_NUMBER_TXN_YEARLY", 120)]
    },
    "TC410_EXPECTED_NUMBER_TXN_YEARLY_NEGATIVE": {
        "description": "Reject negative EXPECTED_NUMBER_TXN_YEARLY",
        "changes": [("EXPECTED_NUMBER_TXN_YEARLY", -10)]
    },

    # ============================================================
    # 161. EXPECTED_CCY_INFLOW (STRING 3)
    # ============================================================
    "TC411_EXPECTED_CCY_INFLOW_VALID": {
        "description": "Accept valid EXPECTED_CCY_INFLOW",
        "changes": [("EXPECTED_CCY_INFLOW", "CHF")]
    },
    "TC412_EXPECTED_CCY_INFLOW_MAX_SIZE_EXACT": {
        "description": "Accept EXPECTED_CCY_INFLOW exact max size (3)",
        "changes": [("EXPECTED_CCY_INFLOW", "EUR")]
    },
    "TC413_EXPECTED_CCY_INFLOW_OVERFLOW": {
        "description": "Reject EXPECTED_CCY_INFLOW overflow",
        "changes": [("EXPECTED_CCY_INFLOW", "EURO")]
    },

    # ============================================================
    # 162. EXPECTED_AMOUNT_INFLOW (DECIMAL 16,2)
    # ============================================================
    "TC414_EXPECTED_AMOUNT_INFLOW_MAX_VALUE": {
        "description": "Accept EXPECTED_AMOUNT_INFLOW with maximum valid DECIMAL(16,2) value",
        "changes": [("EXPECTED_AMOUNT_INFLOW", 99999999999999.99)]
    },
    "TC415_EXPECTED_AMOUNT_INFLOW_TYPE_OVERFLOW": {
        "description": "Reject EXPECTED_AMOUNT_INFLOW exceeding DECIMAL(16,2)",
        "changes": [("EXPECTED_AMOUNT_INFLOW", 100000000000000.00)]
    },

    # ============================================================
    # 163. EXPECTED_CCY_OUTFLOW (STRING 3)
    # ============================================================
    "TC416_EXPECTED_CCY_OUTFLOW_VALID": {
        "description": "Accept valid EXPECTED_CCY_OUTFLOW",
        "changes": [("EXPECTED_CCY_OUTFLOW", "CHF")]
    },
    "TC417_EXPECTED_CCY_OUTFLOW_MAX_SIZE_EXACT": {
        "description": "Accept EXPECTED_CCY_OUTFLOW exact max size (3)",
        "changes": [("EXPECTED_CCY_OUTFLOW", "USD")]
    },
    "TC418_EXPECTED_CCY_OUTFLOW_OVERFLOW": {
        "description": "Reject EXPECTED_CCY_OUTFLOW overflow",
        "changes": [("EXPECTED_CCY_OUTFLOW", "USDX")]
    },

    # ============================================================
    # 164. EXPECTED_AMOUNT_OUTFLOW (DECIMAL 16,2)
    # ============================================================
    "TC419_EXPECTED_AMOUNT_OUTFLOW_MAX_VALUE": {
        "description": "Accept EXPECTED_AMOUNT_OUTFLOW with maximum valid DECIMAL(16,2) value",
        "changes": [("EXPECTED_AMOUNT_OUTFLOW", 99999999999999.99)]
    },
    "TC420_EXPECTED_AMOUNT_OUTFLOW_TYPE_OVERFLOW": {
        "description": "Reject EXPECTED_AMOUNT_OUTFLOW exceeding DECIMAL(16,2)",
        "changes": [("EXPECTED_AMOUNT_OUTFLOW", 100000000000000.00)]
    },

    # ============================================================
    # 165. ADD_INFO_ACCOUNT_PURPOSE (STRING 5000)
    # ============================================================
    "TC421_ADD_INFO_ACCOUNT_PURPOSE_VALID": {
        "description": "Accept valid ADD_INFO_ACCOUNT_PURPOSE",
        "changes": [("ADD_INFO_ACCOUNT_PURPOSE", "Account purpose description")]
    },
    "TC422_ADD_INFO_ACCOUNT_PURPOSE_MAX_SIZE_EXACT": {
        "description": "Accept ADD_INFO_ACCOUNT_PURPOSE exact max size (5000)",
        "changes": [("ADD_INFO_ACCOUNT_PURPOSE", "A" * 5000)]
    },
    "TC423_ADD_INFO_ACCOUNT_PURPOSE_OVERFLOW": {
        "description": "Reject ADD_INFO_ACCOUNT_PURPOSE overflow",
        "changes": [("ADD_INFO_ACCOUNT_PURPOSE", "A" * 5001)]
    },

    # ============================================================
    # 166. COMPLEX_STRUCTURE_PROVIDED (STRING 1)
    # ============================================================
    "TC424_COMPLEX_STRUCTURE_PROVIDED_VALID": {
        "description": "Accept COMPLEX_STRUCTURE_PROVIDED single character",
        "changes": [("COMPLEX_STRUCTURE_PROVIDED", "Y")]
    },
    "TC425_COMPLEX_STRUCTURE_PROVIDED_OVERFLOW": {
        "description": "Reject COMPLEX_STRUCTURE_PROVIDED overflow",
        "changes": [("COMPLEX_STRUCTURE_PROVIDED", "YN")]
    },

    # ============================================================
    # 167. COMPLEX_STRUCTURE_COMMENT (STRING 5000)
    # ============================================================
    "TC426_COMPLEX_STRUCTURE_COMMENT_VALID": {
        "description": "Accept valid COMPLEX_STRUCTURE_COMMENT",
        "changes": [("COMPLEX_STRUCTURE_COMMENT", "Complex structure explanation")]
    },
    "TC427_COMPLEX_STRUCTURE_COMMENT_MAX_SIZE_EXACT": {
        "description": "Accept COMPLEX_STRUCTURE_COMMENT exact max size (5000)",
        "changes": [("COMPLEX_STRUCTURE_COMMENT", "C" * 5000)]
    },
    "TC428_COMPLEX_STRUCTURE_COMMENT_OVERFLOW": {
        "description": "Reject COMPLEX_STRUCTURE_COMMENT overflow",
        "changes": [("COMPLEX_STRUCTURE_COMMENT", "C" * 5001)]
    },

    # ============================================================
    # 170. ESTIMATED_GLOBAL_VALUE (DECIMAL 16,2)
    # ============================================================
    "TC429_ESTIMATED_GLOBAL_VALUE_MAX_VALUE": {
        "description": "Accept ESTIMATED_GLOBAL_VALUE with maximum valid DECIMAL(16,2) value",
        "changes": [("ESTIMATED_GLOBAL_VALUE", 99999999999999.99)]
    },
    "TC430_ESTIMATED_GLOBAL_VALUE_TYPE_OVERFLOW": {
        "description": "Reject ESTIMATED_GLOBAL_VALUE exceeding DECIMAL(16,2)",
        "changes": [("ESTIMATED_GLOBAL_VALUE", 100000000000000.00)]
    },

    # ============================================================
    # 171. CATEGORY_OF_ASSETS (STRING 100, MULTIVALUE)
    # ============================================================
    "TC431_CATEGORY_OF_ASSETS_VALID": {
        "description": "Accept valid CATEGORY_OF_ASSETS multivalue",
        "changes": [("CATEGORY_OF_ASSETS", "Real estate,Bankable assets")]
    },
    "TC432_CATEGORY_OF_ASSETS_MAX_SIZE_EXACT": {
        "description": "Accept CATEGORY_OF_ASSETS exact max size (100)",
        "changes": [("CATEGORY_OF_ASSETS", "C" * 100)]
    },
    "TC433_CATEGORY_OF_ASSETS_OVERFLOW": {
        "description": "Reject CATEGORY_OF_ASSETS overflow",
        "changes": [("CATEGORY_OF_ASSETS", "C" * 101)]
    },

    # ============================================================
    # 172. CATEGORY_OF_ASSETS_COMMENT (STRING 5000)
    # ============================================================
    "TC434_CATEGORY_OF_ASSETS_COMMENT_VALID": {
        "description": "Accept valid CATEGORY_OF_ASSETS_COMMENT",
        "changes": [("CATEGORY_OF_ASSETS_COMMENT", "Assets category explanation")]
    },
    "TC435_CATEGORY_OF_ASSETS_COMMENT_MAX_SIZE_EXACT": {
        "description": "Accept CATEGORY_OF_ASSETS_COMMENT exact max size (5000)",
        "changes": [("CATEGORY_OF_ASSETS_COMMENT", "A" * 5000)]
    },
    "TC436_CATEGORY_OF_ASSETS_COMMENT_OVERFLOW": {
        "description": "Reject CATEGORY_OF_ASSETS_COMMENT overflow",
        "changes": [("CATEGORY_OF_ASSETS_COMMENT", "A" * 5001)]
    },

    # ============================================================
    # 173. SOURCE_OF_WEALTH_EXPLANATION (STRING 5000)
    # ============================================================
    "TC437_SOURCE_OF_WEALTH_EXPLANATION_VALID": {
        "description": "Accept valid SOURCE_OF_WEALTH_EXPLANATION",
        "changes": [("SOURCE_OF_WEALTH_EXPLANATION", "Explanation of source of wealth")]
    },
    "TC438_SOURCE_OF_WEALTH_EXPLANATION_MAX_SIZE_EXACT": {
        "description": "Accept SOURCE_OF_WEALTH_EXPLANATION exact max size (5000)",
        "changes": [("SOURCE_OF_WEALTH_EXPLANATION", "S" * 5000)]
    },
    "TC439_SOURCE_OF_WEALTH_EXPLANATION_OVERFLOW": {
        "description": "Reject SOURCE_OF_WEALTH_EXPLANATION overflow",
        "changes": [("SOURCE_OF_WEALTH_EXPLANATION", "S" * 5001)]
    },

    # ============================================================
    # 174. CLIENT_WEALTH_DSCR (STRING 5000)
    # ============================================================
    "TC440_CLIENT_WEALTH_DSCR_VALID": {
        "description": "Accept valid CLIENT_WEALTH_DSCR",
        "changes": [("CLIENT_WEALTH_DSCR", "Client wealth description")]
    },
    "TC441_CLIENT_WEALTH_DSCR_MAX_SIZE_EXACT": {
        "description": "Accept CLIENT_WEALTH_DSCR exact max size (5000)",
        "changes": [("CLIENT_WEALTH_DSCR", "C" * 5000)]
    },
    "TC442_CLIENT_WEALTH_DSCR_OVERFLOW": {
        "description": "Reject CLIENT_WEALTH_DSCR overflow",
        "changes": [("CLIENT_WEALTH_DSCR", "C" * 5001)]
    },

    # ============================================================
    # 175. SAVINGS_ORIGIN (STRING 5000)
    # ============================================================
    "TC443_SAVINGS_ORIGIN_VALID": {
        "description": "Accept valid SAVINGS_ORIGIN",
        "changes": [("SAVINGS_ORIGIN", "Savings origin explanation")]
    },
    "TC444_SAVINGS_ORIGIN_MAX_SIZE_EXACT": {
        "description": "Accept SAVINGS_ORIGIN exact max size (5000)",
        "changes": [("SAVINGS_ORIGIN", "S" * 5000)]
    },
    "TC445_SAVINGS_ORIGIN_OVERFLOW": {
        "description": "Reject SAVINGS_ORIGIN overflow",
        "changes": [("SAVINGS_ORIGIN", "S" * 5001)]
    },

    # ============================================================
    # 176. RECEIVED_FROM (STRING 1000)
    # ============================================================
    "TC446_RECEIVED_FROM_VALID": {
        "description": "Accept valid RECEIVED_FROM",
        "changes": [("RECEIVED_FROM", "John Smith")]
    },
    "TC447_RECEIVED_FROM_MAX_SIZE_EXACT": {
        "description": "Accept RECEIVED_FROM exact max size (1000)",
        "changes": [("RECEIVED_FROM", "R" * 1000)]
    },
    "TC448_RECEIVED_FROM_OVERFLOW": {
        "description": "Reject RECEIVED_FROM overflow",
        "changes": [("RECEIVED_FROM", "R" * 1001)]
    },

    # ============================================================
    # 177. LINKS (STRING 5000)
    # ============================================================
    "TC449_LINKS_VALID": {
        "description": "Accept valid LINKS",
        "changes": [("LINKS", "Description of links with donor")]
    },
    "TC450_LINKS_MAX_SIZE_EXACT": {
        "description": "Accept LINKS exact max size (5000)",
        "changes": [("LINKS", "L" * 5000)]
    },
    "TC451_LINKS_OVERFLOW": {
        "description": "Reject LINKS overflow",
        "changes": [("LINKS", "L" * 5001)]
    },

    # ============================================================
    # 178. LEGACY_PERSON_OCCUPATION (STRING 5000)
    # ============================================================
    "TC452_LEGACY_PERSON_OCCUPATION_VALID": {
        "description": "Accept valid LEGACY_PERSON_OCCUPATION",
        "changes": [("LEGACY_PERSON_OCCUPATION", "Occupation of legacy person")]
    },
    "TC453_LEGACY_PERSON_OCCUPATION_MAX_SIZE_EXACT": {
        "description": "Accept LEGACY_PERSON_OCCUPATION exact max size (5000)",
        "changes": [("LEGACY_PERSON_OCCUPATION", "O" * 5000)]
    },
    "TC454_LEGACY_PERSON_OCCUPATION_OVERFLOW": {
        "description": "Reject LEGACY_PERSON_OCCUPATION overflow",
        "changes": [("LEGACY_PERSON_OCCUPATION", "O" * 5001)]
    },

    # ============================================================
    # 179. ASSETS_INHERITED_TYPE_VOLUME (STRING 5000)
    # ============================================================
    "TC455_ASSETS_INHERITED_TYPE_VOLUME_VALID": {
        "description": "Accept valid ASSETS_INHERITED_TYPE_VOLUME",
        "changes": [("ASSETS_INHERITED_TYPE_VOLUME", "Type and volume of inherited assets")]
    },
    "TC456_ASSETS_INHERITED_TYPE_VOLUME_MAX_SIZE_EXACT": {
        "description": "Accept ASSETS_INHERITED_TYPE_VOLUME exact max size (5000)",
        "changes": [("ASSETS_INHERITED_TYPE_VOLUME", "A" * 5000)]
    },
    "TC457_ASSETS_INHERITED_TYPE_VOLUME_OVERFLOW": {
        "description": "Reject ASSETS_INHERITED_TYPE_VOLUME overflow",
        "changes": [("ASSETS_INHERITED_TYPE_VOLUME", "A" * 5001)]
    },

    # ============================================================
    # 180. ASSETS_INHERITED_PERIOD (STRING 5000)
    # ============================================================
    "TC458_ASSETS_INHERITED_PERIOD_VALID": {
        "description": "Accept valid ASSETS_INHERITED_PERIOD",
        "changes": [("ASSETS_INHERITED_PERIOD", "Inheritance period description")]
    },
    "TC459_ASSETS_INHERITED_PERIOD_MAX_SIZE_EXACT": {
        "description": "Accept ASSETS_INHERITED_PERIOD exact max size (5000)",
        "changes": [("ASSETS_INHERITED_PERIOD", "P" * 5000)]
    },
    "TC460_ASSETS_INHERITED_PERIOD_OVERFLOW": {
        "description": "Reject ASSETS_INHERITED_PERIOD overflow",
        "changes": [("ASSETS_INHERITED_PERIOD", "P" * 5001)]
    },

    # ============================================================
    # 181. FISCAL_RESIDENCE_SAME_AS_DOMICIL (STRING 1)
    # ============================================================
    "TC461_FISCAL_RESIDENCE_SAME_AS_DOMICIL_VALID": {
        "description": "Accept FISCAL_RESIDENCE_SAME_AS_DOMICIL single character",
        "changes": [("FISCAL_RESIDENCE_SAME_AS_DOMICIL", "Y")]
    },
    "TC462_FISCAL_RESIDENCE_SAME_AS_DOMICIL_OVERFLOW": {
        "description": "Reject FISCAL_RESIDENCE_SAME_AS_DOMICIL overflow",
        "changes": [("FISCAL_RESIDENCE_SAME_AS_DOMICIL", "YN")]
    },

    # ============================================================
    # 182. CRS_ENTITY_TYPE (STRING 5000)
    # ============================================================
    "TC463_CRS_ENTITY_TYPE_VALID": {
        "description": "Accept valid CRS_ENTITY_TYPE",
        "changes": [("CRS_ENTITY_TYPE", "CRS entity type description")]
    },
    "TC464_CRS_ENTITY_TYPE_MAX_SIZE_EXACT": {
        "description": "Accept CRS_ENTITY_TYPE exact max size (5000)",
        "changes": [("CRS_ENTITY_TYPE", "C" * 5000)]
    },
    "TC465_CRS_ENTITY_TYPE_OVERFLOW": {
        "description": "Reject CRS_ENTITY_TYPE overflow",
        "changes": [("CRS_ENTITY_TYPE", "C" * 5001)]
    },

    # ============================================================
    # 183. PARTICIPATING_JURISDICTION (STRING 1)
    # ============================================================
    "TC466_PARTICIPATING_JURISDICTION_VALID": {
        "description": "Accept PARTICIPATING_JURISDICTION single character",
        "changes": [("PARTICIPATING_JURISDICTION", "Y")]
    },
    "TC467_PARTICIPATING_JURISDICTION_OVERFLOW": {
        "description": "Reject PARTICIPATING_JURISDICTION overflow",
        "changes": [("PARTICIPATING_JURISDICTION", "YN")]
    },

    # ============================================================
    # 184. TAX_COMPLIANCE_DOC_PROVIDED (STRING 1)
    # ============================================================
    "TC468_TAX_COMPLIANCE_DOC_PROVIDED_VALID": {
        "description": "Accept TAX_COMPLIANCE_DOC_PROVIDED single character",
        "changes": [("TAX_COMPLIANCE_DOC_PROVIDED", "Y")]
    },
    "TC469_TAX_COMPLIANCE_DOC_PROVIDED_OVERFLOW": {
        "description": "Reject TAX_COMPLIANCE_DOC_PROVIDED overflow",
        "changes": [("TAX_COMPLIANCE_DOC_PROVIDED", "YN")]
    },

    # ============================================================
    # 185. US_CITIZEN (STRING 1)
    # ============================================================
    "TC470_US_CITIZEN_VALID": {
        "description": "Accept US_CITIZEN single character",
        "changes": [("US_CITIZEN", "Y")]
    },
    "TC471_US_CITIZEN_OVERFLOW": {
        "description": "Reject US_CITIZEN overflow",
        "changes": [("US_CITIZEN", "YN")]
    },

    # ============================================================
    # 186. CHAPTER_3_STATUS (STRING 5000)
    # ============================================================
    "TC472_CHAPTER_3_STATUS_VALID": {
        "description": "Accept valid CHAPTER_3_STATUS",
        "changes": [("CHAPTER_3_STATUS", "FATCA Chapter 3 status description")]
    },
    "TC473_CHAPTER_3_STATUS_MAX_SIZE_EXACT": {
        "description": "Accept CHAPTER_3_STATUS exact max size (5000)",
        "changes": [("CHAPTER_3_STATUS", "C" * 5000)]
    },
    "TC474_CHAPTER_3_STATUS_OVERFLOW": {
        "description": "Reject CHAPTER_3_STATUS overflow",
        "changes": [("CHAPTER_3_STATUS", "C" * 5001)]
    },

    # ============================================================
    # 187. CHAPTER_4_STATUS (STRING 5000)
    # ============================================================
    "TC475_CHAPTER_4_STATUS_VALID": {
        "description": "Accept valid CHAPTER_4_STATUS",
        "changes": [("CHAPTER_4_STATUS", "FATCA Chapter 4 status description")]
    },
    "TC476_CHAPTER_4_STATUS_MAX_SIZE_EXACT": {
        "description": "Accept CHAPTER_4_STATUS exact max size (5000)",
        "changes": [("CHAPTER_4_STATUS", "C" * 5000)]
    },
    "TC477_CHAPTER_4_STATUS_OVERFLOW": {
        "description": "Reject CHAPTER_4_STATUS overflow",
        "changes": [("CHAPTER_4_STATUS", "C" * 5001)]
    },

    # ============================================================
    # 188. PRE_SCREEN (STRING 5000)
    # ============================================================
    "TC478_PRE_SCREEN_VALID": {
        "description": "Accept valid PRE_SCREEN",
        "changes": [("PRE_SCREEN", "Pre-screening result summary")]
    },
    "TC479_PRE_SCREEN_MAX_SIZE_EXACT": {
        "description": "Accept PRE_SCREEN exact max size (5000)",
        "changes": [("PRE_SCREEN", "P" * 5000)]
    },
    "TC480_PRE_SCREEN_OVERFLOW": {
        "description": "Reject PRE_SCREEN overflow",
        "changes": [("PRE_SCREEN", "P" * 5001)]
    },

    # ============================================================
    # 189. INTERNET_SEARCH_SUMMARY_EVIDENCE (STRING 5000)
    # ============================================================
    "TC481_INTERNET_SEARCH_SUMMARY_EVIDENCE_VALID": {
        "description": "Accept valid INTERNET_SEARCH_SUMMARY_EVIDENCE",
        "changes": [("INTERNET_SEARCH_SUMMARY_EVIDENCE", "Internet search evidence summary")]
    },
    "TC482_INTERNET_SEARCH_SUMMARY_EVIDENCE_MAX_SIZE_EXACT": {
        "description": "Accept INTERNET_SEARCH_SUMMARY_EVIDENCE exact max size (5000)",
        "changes": [("INTERNET_SEARCH_SUMMARY_EVIDENCE", "I" * 5000)]
    },
    "TC483_INTERNET_SEARCH_SUMMARY_EVIDENCE_OVERFLOW": {
        "description": "Reject INTERNET_SEARCH_SUMMARY_EVIDENCE overflow",
        "changes": [("INTERNET_SEARCH_SUMMARY_EVIDENCE", "I" * 5001)]
    },

    # ============================================================
    # 190. CROSS_BORDER_POLICY (STRING 18)
    # ============================================================
    "TC484_CROSS_BORDER_POLICY_VALID": {
        "description": "Accept valid CROSS_BORDER_POLICY",
        "changes": [("CROSS_BORDER_POLICY", "Target Country")]
    },
    "TC485_CROSS_BORDER_POLICY_MAX_SIZE_EXACT": {
        "description": "Accept CROSS_BORDER_POLICY exact max size (18)",
        "changes": [("CROSS_BORDER_POLICY", "C" * 18)]
    },
    "TC486_CROSS_BORDER_POLICY_OVERFLOW": {
        "description": "Reject CROSS_BORDER_POLICY overflow",
        "changes": [("CROSS_BORDER_POLICY", "C" * 19)]
    },

    # ============================================================
    # 191. EVIDENCE_REVERSE_SOLICITATION (STRING 1)
    # ============================================================
    "TC487_EVIDENCE_REVERSE_SOLICITATION_VALID": {
        "description": "Accept EVIDENCE_REVERSE_SOLICITATION single character",
        "changes": [("EVIDENCE_REVERSE_SOLICITATION", "Y")]
    },
    "TC488_EVIDENCE_REVERSE_SOLICITATION_OVERFLOW": {
        "description": "Reject EVIDENCE_REVERSE_SOLICITATION overflow",
        "changes": [("EVIDENCE_REVERSE_SOLICITATION", "YN")]
    },

    # ============================================================
    # 192. REVERSE_SOLICITATION_COMMENT (STRING 5000)
    # ============================================================
    "TC489_REVERSE_SOLICITATION_COMMENT_VALID": {
        "description": "Accept valid REVERSE_SOLICITATION_COMMENT",
        "changes": [("REVERSE_SOLICITATION_COMMENT", "Reverse solicitation comment")]
    },
    "TC490_REVERSE_SOLICITATION_COMMENT_MAX_SIZE_EXACT": {
        "description": "Accept REVERSE_SOLICITATION_COMMENT exact max size (5000)",
        "changes": [("REVERSE_SOLICITATION_COMMENT", "R" * 5000)]
    },
    "TC491_REVERSE_SOLICITATION_COMMENT_OVERFLOW": {
        "description": "Reject REVERSE_SOLICITATION_COMMENT overflow",
        "changes": [("REVERSE_SOLICITATION_COMMENT", "R" * 5001)]
    },

    # ============================================================
    # 193. CUSTOMER_CAREER_PATH (STRING 5000)
    # ============================================================
    "TC492_CUSTOMER_CAREER_PATH_VALID": {
        "description": "Accept valid CUSTOMER_CAREER_PATH",
        "changes": [("CUSTOMER_CAREER_PATH", "Customer career path description")]
    },
    "TC493_CUSTOMER_CAREER_PATH_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_CAREER_PATH exact max size (5000)",
        "changes": [("CUSTOMER_CAREER_PATH", "C" * 5000)]
    },
    "TC494_CUSTOMER_CAREER_PATH_OVERFLOW": {
        "description": "Reject CUSTOMER_CAREER_PATH overflow",
        "changes": [("CUSTOMER_CAREER_PATH", "C" * 5001)]
    },

    # ============================================================
    # 194. CLIENT_ROLE_SENSITIVE_INFORMATION (STRING 5000)
    # ============================================================
    "TC495_CLIENT_ROLE_SENSITIVE_INFORMATION_VALID": {
        "description": "Accept valid CLIENT_ROLE_SENSITIVE_INFORMATION",
        "changes": [("CLIENT_ROLE_SENSITIVE_INFORMATION", "Client role sensitive information")]
    },
    "TC496_CLIENT_ROLE_SENSITIVE_INFORMATION_MAX_SIZE_EXACT": {
        "description": "Accept CLIENT_ROLE_SENSITIVE_INFORMATION exact max size (5000)",
        "changes": [("CLIENT_ROLE_SENSITIVE_INFORMATION", "C" * 5000)]
    },
    "TC497_CLIENT_ROLE_SENSITIVE_INFORMATION_OVERFLOW": {
        "description": "Reject CLIENT_ROLE_SENSITIVE_INFORMATION overflow",
        "changes": [("CLIENT_ROLE_SENSITIVE_INFORMATION", "C" * 5001)]
    },

    # ============================================================
    # 195. PUBLIC_FUNDS_FO (STRING 1)
    # ============================================================
    "TC498_PUBLIC_FUNDS_FO_VALID": {
        "description": "Accept PUBLIC_FUNDS_FO single character",
        "changes": [("PUBLIC_FUNDS_FO", "Y")]
    },
    "TC499_PUBLIC_FUNDS_FO_OVERFLOW": {
        "description": "Reject PUBLIC_FUNDS_FO overflow",
        "changes": [("PUBLIC_FUNDS_FO", "YN")]
    },

    # ============================================================
    # 196. COMPLEX_STRUCTURE_AFC (STRING 1)
    # ============================================================
    "TC500_COMPLEX_STRUCTURE_AFC_VALID": {
        "description": "Accept COMPLEX_STRUCTURE_AFC single character",
        "changes": [("COMPLEX_STRUCTURE_AFC", "Y")]
    },
    "TC501_COMPLEX_STRUCTURE_AFC_OVERFLOW": {
        "description": "Reject COMPLEX_STRUCTURE_AFC overflow",
        "changes": [("COMPLEX_STRUCTURE_AFC", "YN")]
    },

    # ============================================================
    # 197. IS_BANK (STRING 1)
    # ============================================================
    "TC502_IS_BANK_VALID": {
        "description": "Accept IS_BANK single character",
        "changes": [("IS_BANK", "Y")]
    },
    "TC503_IS_BANK_OVERFLOW": {
        "description": "Reject IS_BANK overflow",
        "changes": [("IS_BANK", "YN")]
    },

    # ============================================================
    # 198. LEGAL_ENTITY_STRUCTURE_RELATED_INFO (STRING 5000)
    # ============================================================
    "TC504_LEGAL_ENTITY_STRUCTURE_RELATED_INFO_VALID": {
        "description": "Accept valid LEGAL_ENTITY_STRUCTURE_RELATED_INFO",
        "changes": [("LEGAL_ENTITY_STRUCTURE_RELATED_INFO", "Structure related information")]
    },
    "TC505_LEGAL_ENTITY_STRUCTURE_RELATED_INFO_MAX_SIZE_EXACT": {
        "description": "Accept LEGAL_ENTITY_STRUCTURE_RELATED_INFO exact max size (5000)",
        "changes": [("LEGAL_ENTITY_STRUCTURE_RELATED_INFO", "L" * 5000)]
    },
    "TC506_LEGAL_ENTITY_STRUCTURE_RELATED_INFO_OVERFLOW": {
        "description": "Reject LEGAL_ENTITY_STRUCTURE_RELATED_INFO overflow",
        "changes": [("LEGAL_ENTITY_STRUCTURE_RELATED_INFO", "L" * 5001)]
    },

    # ============================================================
    # 199. DOCUMENTATION_URL (STRING 5000, MULTIVALUE)
    # ============================================================
    "TC507_DOCUMENTATION_URL_VALID": {
        "description": "Accept valid DOCUMENTATION_URL multivalue",
        "changes": [("DOCUMENTATION_URL", "http://example.com/doc1,http://example.com/doc2")]
    },
    "TC508_DOCUMENTATION_URL_MAX_SIZE_EXACT": {
        "description": "Accept DOCUMENTATION_URL exact max size (5000)",
        "changes": [("DOCUMENTATION_URL", "U" * 5000)]
    },
    "TC509_DOCUMENTATION_URL_OVERFLOW": {
        "description": "Reject DOCUMENTATION_URL overflow",
        "changes": [("DOCUMENTATION_URL", "U" * 5001)]
    }

}


def generate_prefixed_32char_id(test_id: str) -> str:
    prefix = test_id[:5].upper() + "_"

    random_len = 32 - len(prefix)
    random_part = uuid.uuid4().hex.upper()[:random_len]

    return prefix + random_part


def generate_and_print_test_rows():
    bf = BF(feed_type="customers")

    for test_id, test in TEST_CASES.items():
        bf.read_data(BASE_BATCH_ROW)

        customer_uid = generate_prefixed_32char_id(test_id)
        customer_ref_id = generate_prefixed_32char_id(test_id)

        if not any(f == "CUSTOMER_SOURCE_UNIQUE_ID" for f, _ in test["changes"]):
            bf.edit_field_by_name("CUSTOMER_SOURCE_UNIQUE_ID", customer_uid)

        if not any(f == "CUSTOMER_SOURCE_REF_ID" for f, _ in test["changes"]):
            bf.edit_field_by_name("CUSTOMER_SOURCE_REF_ID", customer_ref_id)

        for field_name, new_value in test["changes"]:
            bf.edit_field_by_name(field_name, new_value)

        print(bf.dump_data())


generate_and_print_test_rows()
