import uuid
from BatchFeed import BatchFeed as BF

"""
Feed Type: Accounts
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
BASE_BATCH_ROW = "ACC0000000001|ACC0000000001_REF|ACC0000000001_NAME|PB1_TC_REYL_01|ACTIVE|C|CHF|20240115|99991231|12345.67|2000.00|100.00|12|000001|EMP001|CH9300762011623852957|POFICHBEXXX|19000101|0001|100000.00|50|RETAIL|N|N|A|N|20260131|Baseline fully populated account row|11|20240115|MONTHLY|0|0|0|0|DIRECT_DEBIT|N|0|0|0|N|N|EN|REYL SA|Standard delivery|STANDARD|MEDIUM|N|NONE|CARD00000001|Rue de la Poste 12|GE|Geneva|1204|CHE|20200101000000|99991231000000|500000|480000|20250101|20251231|REYL SA|N|N|Y|Personal banking|RETAIL|12000|0|EU|BRANCH|N"
TEST_CASES = {
    "TC01_VALID_BASELINE": {
        "description": "Valid baseline account record with all required fields populated correctly",
        "changes": []
    },

    # ============================================================
    # 1. ACCOUNT_SOURCE_UNIQUE_ID (STRING 38, REQUIRED)
    # ============================================================
    "TC02_ACCOUNT_SOURCE_UNIQUE_ID_VALID": {
        "description": "Accept valid ACCOUNT_SOURCE_UNIQUE_ID",
        "changes": [("ACCOUNT_SOURCE_UNIQUE_ID", "ACC-PORTFOLIO-000000000000000001")]
    },
    "TC03_ACCOUNT_SOURCE_UNIQUE_ID_MAX_SIZE_EXACT": {
        "description": "Accept ACCOUNT_SOURCE_UNIQUE_ID with exact max size",
        "changes": [("ACCOUNT_SOURCE_UNIQUE_ID", "A" * 38)]
    },
    "TC04_ACCOUNT_SOURCE_UNIQUE_ID_MISSING": {
        "description": "Reject missing ACCOUNT_SOURCE_UNIQUE_ID",
        "changes": [("ACCOUNT_SOURCE_UNIQUE_ID", "")]
    },
    "TC05_ACCOUNT_SOURCE_UNIQUE_ID_OVERFLOW": {
        "description": "Reject ACCOUNT_SOURCE_UNIQUE_ID overflow",
        "changes": [("ACCOUNT_SOURCE_UNIQUE_ID", "A" * 39)]
    },

    # ============================================================
    # 2. ACCOUNT_SOURCE_REF_ID (STRING 32, REQUIRED)
    # ============================================================
    "TC06_ACCOUNT_SOURCE_REF_ID_VALID": {
        "description": "Accept valid ACCOUNT_SOURCE_REF_ID",
        "changes": [("ACCOUNT_SOURCE_REF_ID", "PORTFOLIO-123456")]
    },
    "TC07_ACCOUNT_SOURCE_REF_ID_MAX_SIZE_EXACT": {
        "description": "Accept ACCOUNT_SOURCE_REF_ID with exact max size",
        "changes": [("ACCOUNT_SOURCE_REF_ID", "R" * 32)]
    },
    "TC08_ACCOUNT_SOURCE_REF_ID_MISSING": {
        "description": "Reject missing ACCOUNT_SOURCE_REF_ID",
        "changes": [("ACCOUNT_SOURCE_REF_ID", "")]
    },
    "TC09_ACCOUNT_SOURCE_REF_ID_OVERFLOW": {
        "description": "Reject ACCOUNT_SOURCE_REF_ID overflow",
        "changes": [("ACCOUNT_SOURCE_REF_ID", "R" * 33)]
    },

    # ============================================================
    # 3. ACCOUNT_NAME (STRING 100, REQUIRED)
    # ============================================================
    "TC10_ACCOUNT_NAME_VALID": {
        "description": "Accept valid ACCOUNT_NAME",
        "changes": [("ACCOUNT_NAME", "Portfolio Account 001")]
    },
    "TC11_ACCOUNT_NAME_MAX_SIZE_EXACT": {
        "description": "Accept ACCOUNT_NAME with exact max size",
        "changes": [("ACCOUNT_NAME", "N" * 100)]
    },
    "TC12_ACCOUNT_NAME_MISSING": {
        "description": "Reject missing ACCOUNT_NAME",
        "changes": [("ACCOUNT_NAME", "")]
    },
    "TC13_ACCOUNT_NAME_OVERFLOW": {
        "description": "Reject ACCOUNT_NAME overflow",
        "changes": [("ACCOUNT_NAME", "N" * 101)]
    },

    # ============================================================
    # 4. CUSTOMER_SOURCE_UNIQUE_ID (STRING 32, REQUIRED, FK)
    # ============================================================
    "TC14_CUSTOMER_SOURCE_UNIQUE_ID_VALID": {
        "description": "Accept valid CUSTOMER_SOURCE_UNIQUE_ID existing in CUSTOMERS",
        "changes": [("CUSTOMER_SOURCE_UNIQUE_ID", "PB1_TC_REYL_01")]
    },
    "TC15_CUSTOMER_SOURCE_UNIQUE_ID_MAX_SIZE_EXACT": {
        "description": "Accept CUSTOMER_SOURCE_UNIQUE_ID with exact max size",
        "changes": [("CUSTOMER_SOURCE_UNIQUE_ID", "A" * 32)]
    },
    "TC16_CUSTOMER_SOURCE_UNIQUE_ID_MISSING": {
        "description": "Reject missing CUSTOMER_SOURCE_UNIQUE_ID",
        "changes": [("CUSTOMER_SOURCE_UNIQUE_ID", "")]
    },
    "TC17_CUSTOMER_SOURCE_UNIQUE_ID_OVERFLOW": {
        "description": "Reject CUSTOMER_SOURCE_UNIQUE_ID overflow",
        "changes": [("CUSTOMER_SOURCE_UNIQUE_ID", "C" * 33)]
    },
    "TC18_CUSTOMER_SOURCE_UNIQUE_ID_NOT_FOUND": {
        "description": "Reject CUSTOMER_SOURCE_UNIQUE_ID not present in CUSTOMERS",
        "changes": [("CUSTOMER_SOURCE_UNIQUE_ID", "CUST-NOT-EXIST-0001")]
    },

    # ============================================================
    # 5. ACCOUNT_STATUS_CODE (STRING 10, REQUIRED, DEFAULT = PENDING)
    # ============================================================
    "TC19_ACCOUNT_STATUS_CODE_DEFAULT": {
        "description": "Accept default ACCOUNT_STATUS_CODE when value is missing",
        "changes": [("ACCOUNT_STATUS_CODE", "")]
    },
    "TC20_ACCOUNT_STATUS_CODE_MAX_SIZE_EXACT": {
        "description": "Accept ACCOUNT_STATUS_CODE with exact max size",
        "changes": [("ACCOUNT_STATUS_CODE", "A" * 10)]
    },
    "TC21_ACCOUNT_STATUS_CODE_OVERFLOW": {
        "description": "Reject ACCOUNT_STATUS_CODE overflow",
        "changes": [("ACCOUNT_STATUS_CODE", "A" * 11)]
    },
    "TC22_ACCOUNT_STATUS_CODE_INVALID": {
        "description": "Reject invalid ACCOUNT_STATUS_CODE",
        "changes": [("ACCOUNT_STATUS_CODE", "UNKNOWN")]
    },

    # ============================================================
    # 6. CREDIT_DEBIT_CODE (STRING 10, REQUIRED, DEFAULT = C)
    # ============================================================
    "TC23_CREDIT_DEBIT_CODE_DEFAULT": {
        "description": "Accept default CREDIT_DEBIT_CODE when value is missing",
        "changes": [("CREDIT_DEBIT_CODE", "")]
    },
    "TC24_CREDIT_DEBIT_CODE_VALID_PENDING": {
        "description": "Accept valid CREDIT_DEBIT_CODE value PENDING",
        "changes": [("CREDIT_DEBIT_CODE", "PENDING")]
    },
    "TC25_CREDIT_DEBIT_CODE_MAX_SIZE_EXACT": {
        "description": "Accept CREDIT_DEBIT_CODE with exact max size",
        "changes": [("CREDIT_DEBIT_CODE", "D" * 10)]
    },
    "TC26_CREDIT_DEBIT_CODE_OVERFLOW": {
        "description": "Reject CREDIT_DEBIT_CODE overflow",
        "changes": [("CREDIT_DEBIT_CODE", "D" * 11)]
    },

    # ============================================================
    # 7. CURRENCY_CODE (STRING 3, REQUIRED, LOOKUP)
    # ============================================================
    "TC27_CURRENCY_CODE_VALID": {
        "description": "Accept valid CURRENCY_CODE",
        "changes": [("CURRENCY_CODE", "CHF")]
    },
    "TC28_CURRENCY_CODE_MAX_SIZE_EXACT": {
        "description": "Accept CURRENCY_CODE with exact max size",
        "changes": [("CURRENCY_CODE", "USD")]
    },
    "TC29_CURRENCY_CODE_MISSING": {
        "description": "Reject missing CURRENCY_CODE",
        "changes": [("CURRENCY_CODE", "")]
    },
    "TC30_CURRENCY_CODE_OVERFLOW": {
        "description": "Reject CURRENCY_CODE overflow",
        "changes": [("CURRENCY_CODE", "USDX")]
    },
    "TC31_CURRENCY_CODE_INVALID": {
        "description": "Reject invalid CURRENCY_CODE",
        "changes": [("CURRENCY_CODE", "XXX")]
    },

    # ============================================================
    # 8. DATE_OPENED (DATE YYYYMMDD, REQUIRED, DEFAULT = SYSDATE)
    # ============================================================
    "TC32_DATE_OPENED_DEFAULT": {
        "description": "Accept default DATE_OPENED system date when value is missing",
        "changes": [("DATE_OPENED", "")]
    },
    "TC33_DATE_OPENED_VALID": {
        "description": "Accept valid DATE_OPENED",
        "changes": [("DATE_OPENED", "20240501")]
    },
    "TC34_DATE_OPENED_INVALID_FORMAT": {
        "description": "Reject DATE_OPENED with invalid format",
        "changes": [("DATE_OPENED", "2024-05-01")]
    },
    "TC35_DATE_OPENED_INVALID_DATE": {
        "description": "Reject DATE_OPENED with invalid calendar date",
        "changes": [("DATE_OPENED", "20240230")]
    },

    # ============================================================
    # 9. DATE_CLOSED (DATE YYYYMMDD, OPTIONAL)
    # ============================================================
    "TC36_DATE_CLOSED_VALID": {
        "description": "Accept valid DATE_CLOSED",
        "changes": [("DATE_CLOSED", "20250115")]
    },
    "TC37_DATE_CLOSED_EMPTY": {
        "description": "Accept empty DATE_CLOSED",
        "changes": [("DATE_CLOSED", "")]
    },
    "TC38_DATE_CLOSED_INVALID_FORMAT": {
        "description": "Reject DATE_CLOSED with invalid format",
        "changes": [("DATE_CLOSED", "2025/01/15")]
    },
    "TC39_DATE_CLOSED_INVALID_DATE": {
        "description": "Reject DATE_CLOSED with invalid date",
        "changes": [("DATE_CLOSED", "20250230")]
    },

    # ============================================================
    # 10. ACCOUNT_BALANCE (DECIMAL 16,2, OPTIONAL, POSITIVE)
    # ============================================================
    "TC40_ACCOUNT_BALANCE_VALID": {
        "description": "Accept max valid ACCOUNT_BALANCE",
        "changes": [("ACCOUNT_BALANCE", 99999999999999.99)]
    },
    "TC41_ACCOUNT_BALANCE_ZERO": {
        "description": "Accept ACCOUNT_BALANCE zero value",
        "changes": [("ACCOUNT_BALANCE", 0.00)]
    },
    "TC42_ACCOUNT_BALANCE_EMPTY": {
        "description": "Accept empty ACCOUNT_BALANCE when value is provided in ACCOUNT_DYN",
        "changes": [("ACCOUNT_BALANCE", "")]
    },
    "TC43_ACCOUNT_BALANCE_NEGATIVE": {
        "description": "Reject negative ACCOUNT_BALANCE",
        "changes": [("ACCOUNT_BALANCE", -100.00)]
    },
    "TC44_ACCOUNT_BALANCE_TYPE_OVERFLOW": {
        "description": "Reject ACCOUNT_BALANCE exceeding DECIMAL(16,2)",
        "changes": [("ACCOUNT_BALANCE", 100000000000000.00)]
    },
    # ============================================================
    # 11. OVERDRAFT_LIMIT (DECIMAL 16,2, OPTIONAL)
    # ============================================================
    "TC45_OVERDRAFT_LIMIT_VALID": {
        "description": "Accept max valid OVERDRAFT_LIMIT",
        "changes": [("OVERDRAFT_LIMIT", 99999999999999.99)]
    },
    "TC46_OVERDRAFT_LIMIT_ZERO": {
        "description": "Accept OVERDRAFT_LIMIT zero value",
        "changes": [("OVERDRAFT_LIMIT", 0.00)]
    },
    "TC47_OVERDRAFT_LIMIT_EMPTY": {
        "description": "Accept empty OVERDRAFT_LIMIT",
        "changes": [("OVERDRAFT_LIMIT", "")]
    },
    "TC48_OVERDRAFT_LIMIT_NEGATIVE": {
        "description": "Reject negative OVERDRAFT_LIMIT",
        "changes": [("OVERDRAFT_LIMIT", -1.00)]
    },
    "TC49_OVERDRAFT_LIMIT_OVERFLOW": {
        "description": "Reject OVERDRAFT_LIMIT exceeding DECIMAL(16,2)",
        "changes": [("OVERDRAFT_LIMIT", 100000000000000.00)]
    },

    # ============================================================
    # 12. PERIODIC_LOAN_AMOUNT (DECIMAL 16,2, OPTIONAL)
    # ============================================================
    "TC50_PERIODIC_LOAN_AMOUNT_VALID": {
        "description": "Accept max valid PERIODIC_LOAN_AMOUNT",
        "changes": [("PERIODIC_LOAN_AMOUNT", 99999999999999.99)]
    },
    "TC51_PERIODIC_LOAN_AMOUNT_ZERO": {
        "description": "Accept PERIODIC_LOAN_AMOUNT zero value",
        "changes": [("PERIODIC_LOAN_AMOUNT", 0.00)]
    },
    "TC52_PERIODIC_LOAN_AMOUNT_EMPTY": {
        "description": "Accept empty PERIODIC_LOAN_AMOUNT",
        "changes": [("PERIODIC_LOAN_AMOUNT", "")]
    },
    "TC53_PERIODIC_LOAN_AMOUNT_NEGATIVE": {
        "description": "Reject negative PERIODIC_LOAN_AMOUNT",
        "changes": [("PERIODIC_LOAN_AMOUNT", -100.00)]
    },
    "TC54_PERIODIC_LOAN_AMOUNT_OVERFLOW": {
        "description": "Reject PERIODIC_LOAN_AMOUNT exceeding DECIMAL(16,2)",
        "changes": [("PERIODIC_LOAN_AMOUNT", 100000000000000.00)]
    },

    # ============================================================
    # 13. LIFE_INS_CONTRACT_DURATION (INTEGER, OPTIONAL)
    # ============================================================
    "TC55_LIFE_INS_CONTRACT_DURATION_VALID": {
        "description": "Accept valid LIFE_INS_CONTRACT_DURATION in months",
        "changes": [("LIFE_INS_CONTRACT_DURATION", 240)]
    },
    "TC56_LIFE_INS_CONTRACT_DURATION_ZERO": {
        "description": "Accept LIFE_INS_CONTRACT_DURATION zero value",
        "changes": [("LIFE_INS_CONTRACT_DURATION", 0)]
    },
    "TC57_LIFE_INS_CONTRACT_DURATION_EMPTY": {
        "description": "Accept empty LIFE_INS_CONTRACT_DURATION",
        "changes": [("LIFE_INS_CONTRACT_DURATION", "")]
    },
    "TC58_LIFE_INS_CONTRACT_DURATION_NEGATIVE": {
        "description": "Reject negative LIFE_INS_CONTRACT_DURATION",
        "changes": [("LIFE_INS_CONTRACT_DURATION", -12)]
    },
    "TC59_LIFE_INS_CONTRACT_DURATION_NON_INTEGER": {
        "description": "Reject LIFE_INS_CONTRACT_DURATION non-integer value",
        "changes": [("LIFE_INS_CONTRACT_DURATION", 12.5)]
    },

    # ============================================================
    # 14. BRANCH_ID (STRING 32, REQUIRED, LOOKUP, DEFAULT = Geneva)
    # ============================================================
    "TC60_BRANCH_ID_DEFAULT": {
        "description": "Accept default BRANCH_ID when value is missing",
        "changes": [("BRANCH_ID", "")]
    },
    "TC61_BRANCH_ID_VALID": {
        "description": "Accept valid BRANCH_ID from BRANCH table",
        "changes": [("BRANCH_ID", "000001")]
    },
    "TC62_BRANCH_ID_MAX_SIZE_EXACT": {
        "description": "Accept BRANCH_ID with exact max size",
        "changes": [("BRANCH_ID", "B" * 32)]
    },
    "TC63_BRANCH_ID_OVERFLOW": {
        "description": "Reject BRANCH_ID overflow",
        "changes": [("BRANCH_ID", "B" * 33)]
    },
    "TC64_BRANCH_ID_INVALID": {
        "description": "Reject BRANCH_ID not present in BRANCH table",
        "changes": [("BRANCH_ID", "UNKNOWN_BRANCH")]
    },

    # ============================================================
    # 15. RELATIONSHIP_MGR_ID (STRING 32, OPTIONAL, LOOKUP)
    # ============================================================
    "TC65_RELATIONSHIP_MGR_ID_VALID": {
        "description": "Accept valid RELATIONSHIP_MGR_ID from Employee table",
        "changes": [("RELATIONSHIP_MGR_ID", "EMP-000123")]
    },
    "TC66_RELATIONSHIP_MGR_ID_EMPTY": {
        "description": "Accept empty RELATIONSHIP_MGR_ID",
        "changes": [("RELATIONSHIP_MGR_ID", "")]
    },
    "TC67_RELATIONSHIP_MGR_ID_MAX_SIZE_EXACT": {
        "description": "Accept RELATIONSHIP_MGR_ID with exact max size",
        "changes": [("RELATIONSHIP_MGR_ID", "R" * 32)]
    },
    "TC68_RELATIONSHIP_MGR_ID_OVERFLOW": {
        "description": "Reject RELATIONSHIP_MGR_ID overflow",
        "changes": [("RELATIONSHIP_MGR_ID", "R" * 33)]
    },
    "TC69_RELATIONSHIP_MGR_ID_INVALID": {
        "description": "Reject RELATIONSHIP_MGR_ID not present in Employee table",
        "changes": [("RELATIONSHIP_MGR_ID", "EMP-NOT-EXIST")]
    },

    # ============================================================
    # 16. IBAN (STRING 34, OPTIONAL)
    # ============================================================
    "TC70_IBAN_VALID": {
        "description": "Accept valid IBAN",
        "changes": [("IBAN", "CH9300762011623852957")]
    },
    "TC71_IBAN_EMPTY": {
        "description": "Accept empty IBAN",
        "changes": [("IBAN", "")]
    },
    "TC72_IBAN_MAX_SIZE_EXACT": {
        "description": "Accept IBAN with exact max size",
        "changes": [("IBAN", "I" * 34)]
    },
    "TC73_IBAN_OVERFLOW": {
        "description": "Reject IBAN overflow",
        "changes": [("IBAN", "I" * 35)]
    },

    # ============================================================
    # 17. BIC (STRING 11, OPTIONAL)
    # ============================================================
    "TC74_BIC_VALID": {
        "description": "Accept valid BIC",
        "changes": [("BIC", "REYLCHZZXXX")]
    },
    "TC75_BIC_EMPTY": {
        "description": "Accept empty BIC",
        "changes": [("BIC", "")]
    },
    "TC76_BIC_MAX_SIZE_EXACT": {
        "description": "Accept BIC with exact max size",
        "changes": [("BIC", "B" * 11)]
    },
    "TC77_BIC_OVERFLOW": {
        "description": "Reject BIC overflow",
        "changes": [("BIC", "B" * 12)]
    },

    # ============================================================
    # 18. FROZEN_OVERRIDE_DATE (DATE YYYYMMDD, OPTIONAL)
    # ============================================================
    "TC78_FROZEN_OVERRIDE_DATE_VALID": {
        "description": "Accept valid FROZEN_OVERRIDE_DATE",
        "changes": [("FROZEN_OVERRIDE_DATE", "20240115")]
    },
    "TC79_FROZEN_OVERRIDE_DATE_EMPTY": {
        "description": "Accept empty FROZEN_OVERRIDE_DATE",
        "changes": [("FROZEN_OVERRIDE_DATE", "")]
    },
    "TC80_FROZEN_OVERRIDE_DATE_INVALID_FORMAT": {
        "description": "Reject FROZEN_OVERRIDE_DATE with invalid format",
        "changes": [("FROZEN_OVERRIDE_DATE", "2024-01-15")]
    },
    "TC81_FROZEN_OVERRIDE_DATE_INVALID_DATE": {
        "description": "Reject FROZEN_OVERRIDE_DATE with invalid calendar date",
        "changes": [("FROZEN_OVERRIDE_DATE", "20240230")]
    },

    # ============================================================
    # 19. PRODUCT_SOURCE_TYPE_CODE (STRING 20, REQUIRED, LOOKUP, DEFAULT)
    # ============================================================
    "TC82_PRODUCT_SOURCE_TYPE_CODE_DEFAULT": {
        "description": "Accept default PRODUCT_SOURCE_TYPE_CODE when value is missing",
        "changes": [("PRODUCT_SOURCE_TYPE_CODE", "")]
    },
    "TC83_PRODUCT_SOURCE_TYPE_CODE_VALID_DISCRETIONARY": {
        "description": "Accept valid PRODUCT_SOURCE_TYPE_CODE Discretionary",
        "changes": [("PRODUCT_SOURCE_TYPE_CODE", "Discretionary")]
    },
    "TC84_PRODUCT_SOURCE_TYPE_CODE_VALID_ADVISORY": {
        "description": "Accept valid PRODUCT_SOURCE_TYPE_CODE Advisory",
        "changes": [("PRODUCT_SOURCE_TYPE_CODE", "Advisory")]
    },
    "TC85_PRODUCT_SOURCE_TYPE_CODE_VALID_EXECUTION_ONLY": {
        "description": "Accept valid PRODUCT_SOURCE_TYPE_CODE Execution Only",
        "changes": [("PRODUCT_SOURCE_TYPE_CODE", "Execution Only")]
    },
    "TC86_PRODUCT_SOURCE_TYPE_CODE_OVERFLOW": {
        "description": "Reject PRODUCT_SOURCE_TYPE_CODE overflow",
        "changes": [("PRODUCT_SOURCE_TYPE_CODE", "P" * 21)]
    },
    "TC87_PRODUCT_SOURCE_TYPE_CODE_INVALID": {
        "description": "Reject invalid PRODUCT_SOURCE_TYPE_CODE",
        "changes": [("PRODUCT_SOURCE_TYPE_CODE", "UNKNOWN_TYPE")]
    },

    # ============================================================
    # 20. CREDIT_LIMIT (DECIMAL 16,2, OPTIONAL)
    # ============================================================
    "TC88_CREDIT_LIMIT_VALID": {
        "description": "Accept max valid CREDIT_LIMIT",
        "changes": [("CREDIT_LIMIT", 99999999999999.99)]
    },
    "TC89_CREDIT_LIMIT_ZERO": {
        "description": "Accept CREDIT_LIMIT zero value",
        "changes": [("CREDIT_LIMIT", 0.00)]
    },
    "TC90_CREDIT_LIMIT_EMPTY": {
        "description": "Accept empty CREDIT_LIMIT",
        "changes": [("CREDIT_LIMIT", "")]
    },
    "TC91_CREDIT_LIMIT_NEGATIVE": {
        "description": "Reject negative CREDIT_LIMIT",
        "changes": [("CREDIT_LIMIT", -500.00)]
    },
    "TC92_CREDIT_LIMIT_OVERFLOW": {
        "description": "Reject CREDIT_LIMIT exceeding DECIMAL(16,2)",
        "changes": [("CREDIT_LIMIT", 100000000000000.00)]
    },
    # ============================================================
    # 21. RISK_SCORE (FLOAT, OPTIONAL)
    # ============================================================
    "TC93_RISK_SCORE_VALID": {
        "description": "Accept valid RISK_SCORE",
        "changes": [("RISK_SCORE", 85.5)]
    },
    "TC94_RISK_SCORE_ZERO": {
        "description": "Accept RISK_SCORE zero value",
        "changes": [("RISK_SCORE", 0.0)]
    },
    "TC95_RISK_SCORE_EMPTY": {
        "description": "Accept empty RISK_SCORE",
        "changes": [("RISK_SCORE", "")]
    },
    "TC96_RISK_SCORE_NON_NUMERIC": {
        "description": "Reject RISK_SCORE non-numeric value",
        "changes": [("RISK_SCORE", "ABC")]
    },

    # ============================================================
    # 22. ACCOUNT_SEGMENT (STRING 30, OPTIONAL)
    # ============================================================
    "TC97_ACCOUNT_SEGMENT_VALID": {
        "description": "Accept valid ACCOUNT_SEGMENT",
        "changes": [("ACCOUNT_SEGMENT", "RETAIL_SEGMENT")]
    },
    "TC98_ACCOUNT_SEGMENT_MAX_SIZE_EXACT": {
        "description": "Accept ACCOUNT_SEGMENT with exact max size",
        "changes": [("ACCOUNT_SEGMENT", "A" * 30)]
    },
    "TC99_ACCOUNT_SEGMENT_EMPTY": {
        "description": "Accept empty ACCOUNT_SEGMENT",
        "changes": [("ACCOUNT_SEGMENT", "")]
    },
    "TC100_ACCOUNT_SEGMENT_OVERFLOW": {
        "description": "Reject ACCOUNT_SEGMENT overflow",
        "changes": [("ACCOUNT_SEGMENT", "A" * 31)]
    },

    # ============================================================
    # 23. DORMANT_STATUS_FLAG (STRING 1, OPTIONAL, Y/N)
    # ============================================================
    "TC101_DORMANT_STATUS_FLAG_Y": {
        "description": "Accept DORMANT_STATUS_FLAG value Y",
        "changes": [("DORMANT_STATUS_FLAG", "Y")]
    },
    "TC102_DORMANT_STATUS_FLAG_N": {
        "description": "Accept DORMANT_STATUS_FLAG value N",
        "changes": [("DORMANT_STATUS_FLAG", "N")]
    },
    "TC103_DORMANT_STATUS_FLAG_EMPTY": {
        "description": "Accept empty DORMANT_STATUS_FLAG",
        "changes": [("DORMANT_STATUS_FLAG", "")]
    },
    "TC104_DORMANT_STATUS_FLAG_INVALID": {
        "description": "Reject invalid DORMANT_STATUS_FLAG",
        "changes": [("DORMANT_STATUS_FLAG", "XX")]
    },

    # ============================================================
    # 24. FROZEN_STATUS_FLAG (STRING 1, OPTIONAL, Y/N)
    # ============================================================
    "TC105_FROZEN_STATUS_FLAG_Y": {
        "description": "Accept FROZEN_STATUS_FLAG value Y",
        "changes": [("FROZEN_STATUS_FLAG", "Y")]
    },
    "TC106_FROZEN_STATUS_FLAG_N": {
        "description": "Accept FROZEN_STATUS_FLAG value N",
        "changes": [("FROZEN_STATUS_FLAG", "N")]
    },
    "TC107_FROZEN_STATUS_FLAG_EMPTY": {
        "description": "Accept empty FROZEN_STATUS_FLAG",
        "changes": [("FROZEN_STATUS_FLAG", "")]
    },
    "TC108_FROZEN_STATUS_FLAG_INVALID": {
        "description": "Reject invalid FROZEN_STATUS_FLAG",
        "changes": [("FROZEN_STATUS_FLAG", "YN")]
    },

    # ============================================================
    # 25. CREDIT_GRADE (STRING 10, OPTIONAL)
    # ============================================================
    "TC109_CREDIT_GRADE_VALID": {
        "description": "Accept valid CREDIT_GRADE",
        "changes": [("CREDIT_GRADE", "A1")]
    },
    "TC110_CREDIT_GRADE_MAX_SIZE_EXACT": {
        "description": "Accept CREDIT_GRADE with exact max size",
        "changes": [("CREDIT_GRADE", "C" * 10)]
    },
    "TC111_CREDIT_GRADE_EMPTY": {
        "description": "Accept empty CREDIT_GRADE",
        "changes": [("CREDIT_GRADE", "")]
    },
    "TC112_CREDIT_GRADE_OVERFLOW": {
        "description": "Reject CREDIT_GRADE overflow",
        "changes": [("CREDIT_GRADE", "C" * 11)]
    },

    # ============================================================
    # 26. REF_DEBT_COL_FLAG (STRING 1, OPTIONAL, Y/N)
    # ============================================================
    "TC113_REF_DEBT_COL_FLAG_Y": {
        "description": "Accept REF_DEBT_COL_FLAG value Y",
        "changes": [("REF_DEBT_COL_FLAG", "Y")]
    },
    "TC114_REF_DEBT_COL_FLAG_N": {
        "description": "Accept REF_DEBT_COL_FLAG value N",
        "changes": [("REF_DEBT_COL_FLAG", "N")]
    },
    "TC115_REF_DEBT_COL_FLAG_EMPTY": {
        "description": "Accept empty REF_DEBT_COL_FLAG",
        "changes": [("REF_DEBT_COL_FLAG", "")]
    },
    "TC116_REF_DEBT_COL_FLAG_INVALID": {
        "description": "Reject invalid REF_DEBT_COL_FLAG",
        "changes": [("REF_DEBT_COL_FLAG", "YN")]
    },

    # ============================================================
    # 27. BALANCE_DATE (DATE YYYYMMDD, OPTIONAL)
    # ============================================================
    "TC117_BALANCE_DATE_VALID": {
        "description": "Accept valid BALANCE_DATE",
        "changes": [("BALANCE_DATE", "20240515")]
    },
    "TC118_BALANCE_DATE_EMPTY": {
        "description": "Accept empty BALANCE_DATE",
        "changes": [("BALANCE_DATE", "")]
    },
    "TC119_BALANCE_DATE_INVALID_FORMAT": {
        "description": "Reject BALANCE_DATE with invalid format",
        "changes": [("BALANCE_DATE", "2024-05-15")]
    },
    "TC120_BALANCE_DATE_INVALID_DATE": {
        "description": "Reject BALANCE_DATE with invalid calendar date",
        "changes": [("BALANCE_DATE", "20240230")]
    },

    # ============================================================
    # 28. COMMENTS (STRING 4000, OPTIONAL)
    # ============================================================
    "TC121_COMMENTS_VALID": {
        "description": "Accept valid COMMENTS",
        "changes": [("COMMENTS", "Standard account comment")]
    },
    "TC122_COMMENTS_MAX_SIZE_EXACT": {
        "description": "Accept COMMENTS with exact max size",
        "changes": [("COMMENTS", "C" * 4000)]
    },
    "TC123_COMMENTS_EMPTY": {
        "description": "Accept empty COMMENTS",
        "changes": [("COMMENTS", "")]
    },
    "TC124_COMMENTS_OVERFLOW": {
        "description": "Reject COMMENTS overflow",
        "changes": [("COMMENTS", "C" * 4001)]
    },

    # ============================================================
    # 29. ORG_UNIT_CODE (STRING 10, REQUIRED, LOOKUP)
    # ============================================================
    "TC125_ORG_UNIT_CODE_VALID": {
        "description": "Accept valid ORG_UNIT_CODE",
        "changes": [("ORG_UNIT_CODE", "11")]
    },
    "TC126_ORG_UNIT_CODE_MAX_SIZE_EXACT": {
        "description": "Accept ORG_UNIT_CODE with exact max size",
        "changes": [("ORG_UNIT_CODE", "O" * 10)]
    },
    "TC127_ORG_UNIT_CODE_MISSING": {
        "description": "Reject missing ORG_UNIT_CODE",
        "changes": [("ORG_UNIT_CODE", "")]
    },
    "TC128_ORG_UNIT_CODE_OVERFLOW": {
        "description": "Reject ORG_UNIT_CODE overflow",
        "changes": [("ORG_UNIT_CODE", "O" * 11)]
    },
    "TC129_ORG_UNIT_CODE_INVALID": {
        "description": "Reject invalid ORG_UNIT_CODE",
        "changes": [("ORG_UNIT_CODE", "INVALID01")]
    },
    # ============================================================
    # 30. ISSUE_DATE (DATE YYYYMMDD, OPTIONAL)
    # ============================================================
    "TC130_ISSUE_DATE_VALID": {
        "description": "Accept valid ISSUE_DATE",
        "changes": [("ISSUE_DATE", "20230301")]
    },
    "TC131_ISSUE_DATE_EMPTY": {
        "description": "Accept empty ISSUE_DATE",
        "changes": [("ISSUE_DATE", "")]
    },
    "TC132_ISSUE_DATE_INVALID_FORMAT": {
        "description": "Reject ISSUE_DATE with invalid format",
        "changes": [("ISSUE_DATE", "2023-03-01")]
    },
    "TC133_ISSUE_DATE_INVALID_DATE": {
        "description": "Reject ISSUE_DATE with invalid calendar date",
        "changes": [("ISSUE_DATE", "20230230")]
    },
    # ============================================================
    # 31. PAYMENT_FREQ (INTEGER, OPTIONAL)
    # ============================================================
    "TC134_PAYMENT_FREQ_VALID": {
        "description": "Accept valid PAYMENT_FREQ",
        "changes": [("PAYMENT_FREQ", 12)]
    },
    "TC135_PAYMENT_FREQ_ZERO": {
        "description": "Accept PAYMENT_FREQ zero value",
        "changes": [("PAYMENT_FREQ", 0)]
    },
    "TC136_PAYMENT_FREQ_EMPTY": {
        "description": "Accept empty PAYMENT_FREQ",
        "changes": [("PAYMENT_FREQ", "")]
    },
    "TC137_PAYMENT_FREQ_NEGATIVE": {
        "description": "Reject negative PAYMENT_FREQ",
        "changes": [("PAYMENT_FREQ", -1)]
    },
    "TC138_PAYMENT_FREQ_NON_INTEGER": {
        "description": "Reject PAYMENT_FREQ non-integer value",
        "changes": [("PAYMENT_FREQ", 12.5)]
    },

    # ============================================================
    # 32. INST_PREMIUM_AMT
    # ============================================================
    "TC139_INST_PREMIUM_AMT_VALID": {
        "description": "Accept max valid INST_PREMIUM_AMT",
        "changes": [("INST_PREMIUM_AMT", 99999999999999.99)]
    },
    "TC140_INST_PREMIUM_AMT_ZERO": {
        "description": "Accept INST_PREMIUM_AMT zero value",
        "changes": [("INST_PREMIUM_AMT", 0.00)]
    },
    "TC141_INST_PREMIUM_AMT_EMPTY": {
        "description": "Accept empty INST_PREMIUM_AMT",
        "changes": [("INST_PREMIUM_AMT", "")]
    },
    "TC142_INST_PREMIUM_AMT_NEGATIVE": {
        "description": "Reject negative INST_PREMIUM_AMT",
        "changes": [("INST_PREMIUM_AMT", -1.00)]
    },
    "TC143_INST_PREMIUM_AMT_OVERFLOW": {
        "description": "Reject INST_PREMIUM_AMT exceeding DECIMAL(16,2)",
        "changes": [("INST_PREMIUM_AMT", 100000000000000.00)]
    },

    # ============================================================
    # 33. ANN_PREMIUM_AMT
    # ============================================================
    "TC144_ANN_PREMIUM_AMT_VALID": {
        "description": "Accept max valid ANN_PREMIUM_AMT",
        "changes": [("ANN_PREMIUM_AMT", 99999999999999.99)]
    },
    "TC145_ANN_PREMIUM_AMT_ZERO": {
        "description": "Accept ANN_PREMIUM_AMT zero value",
        "changes": [("ANN_PREMIUM_AMT", 0.00)]
    },
    "TC146_ANN_PREMIUM_AMT_EMPTY": {
        "description": "Accept empty ANN_PREMIUM_AMT",
        "changes": [("ANN_PREMIUM_AMT", "")]
    },
    "TC147_ANN_PREMIUM_AMT_NEGATIVE": {
        "description": "Reject negative ANN_PREMIUM_AMT",
        "changes": [("ANN_PREMIUM_AMT", -1.00)]
    },
    "TC148_ANN_PREMIUM_AMT_OVERFLOW": {
        "description": "Reject ANN_PREMIUM_AMT exceeding DECIMAL(16,2)",
        "changes": [("ANN_PREMIUM_AMT", 100000000000000.00)]
    },

    # ============================================================
    # 34. SINGLE_PREMIUM_TOTAL
    # ============================================================
    "TC149_SINGLE_PREMIUM_TOTAL_VALID": {
        "description": "Accept max valid SINGLE_PREMIUM_TOTAL",
        "changes": [("SINGLE_PREMIUM_TOTAL", 99999999999999.99)]
    },
    "TC150_SINGLE_PREMIUM_TOTAL_ZERO": {
        "description": "Accept SINGLE_PREMIUM_TOTAL zero value",
        "changes": [("SINGLE_PREMIUM_TOTAL", 0.00)]
    },
    "TC151_SINGLE_PREMIUM_TOTAL_EMPTY": {
        "description": "Accept empty SINGLE_PREMIUM_TOTAL",
        "changes": [("SINGLE_PREMIUM_TOTAL", "")]
    },
    "TC152_SINGLE_PREMIUM_TOTAL_NEGATIVE": {
        "description": "Reject negative SINGLE_PREMIUM_TOTAL",
        "changes": [("SINGLE_PREMIUM_TOTAL", -1.00)]
    },
    "TC153_SINGLE_PREMIUM_TOTAL_OVERFLOW": {
        "description": "Reject SINGLE_PREMIUM_TOTAL exceeding DECIMAL(16,2)",
        "changes": [("SINGLE_PREMIUM_TOTAL", 100000000000000.00)]
    },

    # ============================================================
    # 35. SUM_INSURED
    # ============================================================
    "TC154_SUM_INSURED_VALID": {
        "description": "Accept max valid SUM_INSURED",
        "changes": [("SUM_INSURED", 99999999999999.99)]
    },
    "TC155_SUM_INSURED_ZERO": {
        "description": "Accept SUM_INSURED zero value",
        "changes": [("SUM_INSURED", 0.00)]
    },
    "TC156_SUM_INSURED_EMPTY": {
        "description": "Accept empty SUM_INSURED",
        "changes": [("SUM_INSURED", "")]
    },
    "TC157_SUM_INSURED_NEGATIVE": {
        "description": "Reject negative SUM_INSURED",
        "changes": [("SUM_INSURED", -1.00)]
    },
    "TC158_SUM_INSURED_OVERFLOW": {
        "description": "Reject SUM_INSURED exceeding DECIMAL(16,2)",
        "changes": [("SUM_INSURED", 100000000000000.00)]
    },
    # ============================================================
    # 36. PAYMENT_METHOD (STRING 50, OPTIONAL)
    # ============================================================
    "TC159_PAYMENT_METHOD_VALID": {
        "description": "Accept valid PAYMENT_METHOD",
        "changes": [("PAYMENT_METHOD", "Bank Transfer")]
    },
    "TC160_PAYMENT_METHOD_MAX_SIZE_EXACT": {
        "description": "Accept PAYMENT_METHOD with exact max size",
        "changes": [("PAYMENT_METHOD", "P" * 50)]
    },
    "TC161_PAYMENT_METHOD_EMPTY": {
        "description": "Accept empty PAYMENT_METHOD",
        "changes": [("PAYMENT_METHOD", "")]
    },
    "TC162_PAYMENT_METHOD_OVERFLOW": {
        "description": "Reject PAYMENT_METHOD overflow",
        "changes": [("PAYMENT_METHOD", "P" * 51)]
    },

    # ============================================================
    # 37. BENEFICIARY_FLAG (STRING 1, OPTIONAL, Y/N)
    # ============================================================
    "TC163_BENEFICIARY_FLAG_Y": {
        "description": "Accept BENEFICIARY_FLAG value Y",
        "changes": [("BENEFICIARY_FLAG", "Y")]
    },
    "TC164_BENEFICIARY_FLAG_N": {
        "description": "Accept BENEFICIARY_FLAG value N",
        "changes": [("BENEFICIARY_FLAG", "N")]
    },
    "TC165_BENEFICIARY_FLAG_EMPTY": {
        "description": "Accept empty BENEFICIARY_FLAG",
        "changes": [("BENEFICIARY_FLAG", "")]
    },
    "TC166_BENEFICIARY_FLAG_OVERFLOW": {
        "description": "Reject BENEFICIARY_FLAG with more than one character",
        "changes": [("BENEFICIARY_FLAG", "YN")]
    },

    # ============================================================
    # 38. GROSS_PREM_TTD (DECIMAL 16,2, OPTIONAL)
    # ============================================================
    "TC167_GROSS_PREM_TTD_VALID": {
        "description": "Accept max valid GROSS_PREM_TTD",
        "changes": [("GROSS_PREM_TTD", 99999999999999.99)]
    },
    "TC168_GROSS_PREM_TTD_ZERO": {
        "description": "Accept GROSS_PREM_TTD zero value",
        "changes": [("GROSS_PREM_TTD", 0.00)]
    },
    "TC169_GROSS_PREM_TTD_EMPTY": {
        "description": "Accept empty GROSS_PREM_TTD",
        "changes": [("GROSS_PREM_TTD", "")]
    },
    "TC170_GROSS_PREM_TTD_NEGATIVE": {
        "description": "Reject negative GROSS_PREM_TTD",
        "changes": [("GROSS_PREM_TTD", -1.00)]
    },
    "TC171_GROSS_PREM_TTD_OVERFLOW": {
        "description": "Reject GROSS_PREM_TTD exceeding DECIMAL(16,2)",
        "changes": [("GROSS_PREM_TTD", 100000000000000.00)]
    },

    # ============================================================
    # 39. CASH_SURR_VALUE (DECIMAL 16,2, OPTIONAL)
    # ============================================================
    "TC172_CASH_SURR_VALUE_VALID": {
        "description": "Accept max valid CASH_SURR_VALUE",
        "changes": [("CASH_SURR_VALUE", 99999999999999.99)]
    },
    "TC173_CASH_SURR_VALUE_ZERO": {
        "description": "Accept CASH_SURR_VALUE zero value",
        "changes": [("CASH_SURR_VALUE", 0.00)]
    },
    "TC174_CASH_SURR_VALUE_EMPTY": {
        "description": "Accept empty CASH_SURR_VALUE",
        "changes": [("CASH_SURR_VALUE", "")]
    },
    "TC175_CASH_SURR_VALUE_NEGATIVE": {
        "description": "Reject negative CASH_SURR_VALUE",
        "changes": [("CASH_SURR_VALUE", -1.00)]
    },
    "TC176_CASH_SURR_VALUE_OVERFLOW": {
        "description": "Reject CASH_SURR_VALUE exceeding DECIMAL(16,2)",
        "changes": [("CASH_SURR_VALUE", 100000000000000.00)]
    },
    # ============================================================
    # 40. DEATH_BENEFIT_AMT (DECIMAL 16,2, OPTIONAL)
    # ============================================================
    "TC177_DEATH_BENEFIT_AMT_VALID": {
        "description": "Accept max valid DEATH_BENEFIT_AMT",
        "changes": [("DEATH_BENEFIT_AMT", 99999999999999.99)]
    },
    "TC178_DEATH_BENEFIT_AMT_ZERO": {
        "description": "Accept DEATH_BENEFIT_AMT zero value",
        "changes": [("DEATH_BENEFIT_AMT", 0.00)]
    },
    "TC179_DEATH_BENEFIT_AMT_EMPTY": {
        "description": "Accept empty DEATH_BENEFIT_AMT",
        "changes": [("DEATH_BENEFIT_AMT", "")]
    },
    "TC180_DEATH_BENEFIT_AMT_NEGATIVE": {
        "description": "Reject negative DEATH_BENEFIT_AMT",
        "changes": [("DEATH_BENEFIT_AMT", -1.00)]
    },
    "TC181_DEATH_BENEFIT_AMT_OVERFLOW": {
        "description": "Reject DEATH_BENEFIT_AMT exceeding DECIMAL(16,2)",
        "changes": [("DEATH_BENEFIT_AMT", 100000000000000.00)]
    },
    # ============================================================
    # 41. CUSTOMER_INITIATED_CLOSURE (STRING 1, OPTIONAL, FLAG Y/N)
    # ============================================================
    "TC182_CUSTOMER_INITIATED_CLOSURE_Y": {
        "description": "Accept CUSTOMER_INITIATED_CLOSURE value Y",
        "changes": [("CUSTOMER_INITIATED_CLOSURE", "Y")]
    },
    "TC183_CUSTOMER_INITIATED_CLOSURE_N": {
        "description": "Accept CUSTOMER_INITIATED_CLOSURE value N",
        "changes": [("CUSTOMER_INITIATED_CLOSURE", "N")]
    },
    "TC184_CUSTOMER_INITIATED_CLOSURE_EMPTY": {
        "description": "Accept empty CUSTOMER_INITIATED_CLOSURE",
        "changes": [("CUSTOMER_INITIATED_CLOSURE", "")]
    },
    "TC185_CUSTOMER_INITIATED_CLOSURE_OVERFLOW": {
        "description": "Reject CUSTOMER_INITIATED_CLOSURE with more than one character",
        "changes": [("CUSTOMER_INITIATED_CLOSURE", "YN")]
    },

    # ============================================================
    # 42. DELAYED_ACCOUNT_FLAG (STRING 1, OPTIONAL, FLAG Y/N)
    # ============================================================
    "TC186_DELAYED_ACCOUNT_FLAG_Y": {
        "description": "Accept DELAYED_ACCOUNT_FLAG value Y",
        "changes": [("DELAYED_ACCOUNT_FLAG", "Y")]
    },
    "TC187_DELAYED_ACCOUNT_FLAG_N": {
        "description": "Accept DELAYED_ACCOUNT_FLAG value N",
        "changes": [("DELAYED_ACCOUNT_FLAG", "N")]
    },
    "TC188_DELAYED_ACCOUNT_FLAG_EMPTY": {
        "description": "Accept empty DELAYED_ACCOUNT_FLAG",
        "changes": [("DELAYED_ACCOUNT_FLAG", "")]
    },
    "TC189_DELAYED_ACCOUNT_FLAG_OVERFLOW": {
        "description": "Reject DELAYED_ACCOUNT_FLAG with more than one character",
        "changes": [("DELAYED_ACCOUNT_FLAG", "YY")]
    },

    # ============================================================
    # 43. LANGUAGE_PREF_CODE (STRING 2, OPTIONAL)
    # ============================================================
    "TC190_LANGUAGE_PREF_CODE_VALID": {
        "description": "Accept valid LANGUAGE_PREF_CODE",
        "changes": [("LANGUAGE_PREF_CODE", "EN")]
    },
    "TC191_LANGUAGE_PREF_CODE_MAX_SIZE_EXACT": {
        "description": "Accept LANGUAGE_PREF_CODE with exact max size",
        "changes": [("LANGUAGE_PREF_CODE", "PL")]
    },
    "TC192_LANGUAGE_PREF_CODE_EMPTY": {
        "description": "Accept empty LANGUAGE_PREF_CODE",
        "changes": [("LANGUAGE_PREF_CODE", "")]
    },
    "TC193_LANGUAGE_PREF_CODE_OVERFLOW": {
        "description": "Reject LANGUAGE_PREF_CODE overflow",
        "changes": [("LANGUAGE_PREF_CODE", "ENG")]
    },
    # ============================================================
    # 44. SETTLEMENT_BANK_NAME (STRING 80, OPTIONAL)
    # ============================================================
    "TC194_SETTLEMENT_BANK_NAME_VALID": {
        "description": "Accept valid SETTLEMENT_BANK_NAME",
        "changes": [("SETTLEMENT_BANK_NAME", "Reyl Bank SA")]
    },
    "TC195_SETTLEMENT_BANK_NAME_MAX_SIZE_EXACT": {
        "description": "Accept SETTLEMENT_BANK_NAME with exact max size",
        "changes": [("SETTLEMENT_BANK_NAME", "B" * 80)]
    },
    "TC196_SETTLEMENT_BANK_NAME_EMPTY": {
        "description": "Accept empty SETTLEMENT_BANK_NAME",
        "changes": [("SETTLEMENT_BANK_NAME", "")]
    },
    "TC197_SETTLEMENT_BANK_NAME_OVERFLOW": {
        "description": "Reject SETTLEMENT_BANK_NAME overflow",
        "changes": [("SETTLEMENT_BANK_NAME", "B" * 81)]
    },

    # ============================================================
    # 45. DELIVERY_INSTRUCTIONS (STRING 150, OPTIONAL)
    # ============================================================
    "TC198_DELIVERY_INSTRUCTIONS_VALID": {
        "description": "Accept valid DELIVERY_INSTRUCTIONS",
        "changes": [("DELIVERY_INSTRUCTIONS", "Execute payment via standard SWIFT channel")]
    },
    "TC199_DELIVERY_INSTRUCTIONS_MAX_SIZE_EXACT": {
        "description": "Accept DELIVERY_INSTRUCTIONS with exact max size",
        "changes": [("DELIVERY_INSTRUCTIONS", "D" * 150)]
    },
    "TC200_DELIVERY_INSTRUCTIONS_EMPTY": {
        "description": "Accept empty DELIVERY_INSTRUCTIONS",
        "changes": [("DELIVERY_INSTRUCTIONS", "")]
    },
    "TC201_DELIVERY_INSTRUCTIONS_OVERFLOW": {
        "description": "Reject DELIVERY_INSTRUCTIONS overflow",
        "changes": [("DELIVERY_INSTRUCTIONS", "D" * 151)]
    },

    # ============================================================
    # 46. SETTLEMENT_TYPE (STRING 10, OPTIONAL)
    # ============================================================
    "TC202_SETTLEMENT_TYPE_VALID": {
        "description": "Accept valid SETTLEMENT_TYPE",
        "changes": [("SETTLEMENT_TYPE", "DIRECT")]
    },
    "TC203_SETTLEMENT_TYPE_MAX_SIZE_EXACT": {
        "description": "Accept SETTLEMENT_TYPE with exact max size",
        "changes": [("SETTLEMENT_TYPE", "S" * 10)]
    },
    "TC204_SETTLEMENT_TYPE_EMPTY": {
        "description": "Accept empty SETTLEMENT_TYPE",
        "changes": [("SETTLEMENT_TYPE", "")]
    },
    "TC205_SETTLEMENT_TYPE_OVERFLOW": {
        "description": "Reject SETTLEMENT_TYPE overflow",
        "changes": [("SETTLEMENT_TYPE", "S" * 11)]
    },

    # ============================================================
    # 47. RISK_CATEGORY (STRING 10, OPTIONAL)
    # ============================================================
    "TC206_RISK_CATEGORY_VALID": {
        "description": "Accept valid RISK_CATEGORY",
        "changes": [("RISK_CATEGORY", "HIGH")]
    },
    "TC207_RISK_CATEGORY_MAX_SIZE_EXACT": {
        "description": "Accept RISK_CATEGORY with exact max size",
        "changes": [("RISK_CATEGORY", "R" * 10)]
    },
    "TC208_RISK_CATEGORY_EMPTY": {
        "description": "Accept empty RISK_CATEGORY",
        "changes": [("RISK_CATEGORY", "")]
    },
    "TC209_RISK_CATEGORY_OVERFLOW": {
        "description": "Reject RISK_CATEGORY overflow",
        "changes": [("RISK_CATEGORY", "R" * 11)]
    },

    # ============================================================
    # 48. BLOCKED_TYPE (STRING 1, OPTIONAL)
    # ============================================================
    "TC210_BLOCKED_TYPE_VALID": {
        "description": "Accept valid BLOCKED_TYPE",
        "changes": [("BLOCKED_TYPE", "A")]
    },
    "TC211_BLOCKED_TYPE_EMPTY": {
        "description": "Accept empty BLOCKED_TYPE",
        "changes": [("BLOCKED_TYPE", "")]
    },
    "TC212_BLOCKED_TYPE_OVERFLOW": {
        "description": "Reject BLOCKED_TYPE overflow",
        "changes": [("BLOCKED_TYPE", "AB")]
    },

    # ============================================================
    # 49. BLOCKED_REASON (STRING 40, OPTIONAL)
    # ============================================================
    "TC213_BLOCKED_REASON_VALID": {
        "description": "Accept valid BLOCKED_REASON",
        "changes": [("BLOCKED_REASON", "Regulatory restriction")]
    },
    "TC214_BLOCKED_REASON_MAX_SIZE_EXACT": {
        "description": "Accept BLOCKED_REASON with exact max size",
        "changes": [("BLOCKED_REASON", "R" * 40)]
    },
    "TC215_BLOCKED_REASON_EMPTY": {
        "description": "Accept empty BLOCKED_REASON",
        "changes": [("BLOCKED_REASON", "")]
    },
    "TC216_BLOCKED_REASON_OVERFLOW": {
        "description": "Reject BLOCKED_REASON overflow",
        "changes": [("BLOCKED_REASON", "R" * 41)]
    },

    # ============================================================
    # 50. PRIMARY_CARD_ID (STRING 32, OPTIONAL, FK to CARDS)
    # ============================================================
    "TC217_PRIMARY_CARD_ID_VALID": {
        "description": "Accept valid PRIMARY_CARD_ID existing in CARDS",
        "changes": [("PRIMARY_CARD_ID", "CARD-00000000000001")]
    },
    "TC218_PRIMARY_CARD_ID_MAX_SIZE_EXACT": {
        "description": "Accept PRIMARY_CARD_ID with exact max size",
        "changes": [("PRIMARY_CARD_ID", "C" * 32)]
    },
    "TC219_PRIMARY_CARD_ID_EMPTY": {
        "description": "Accept empty PRIMARY_CARD_ID",
        "changes": [("PRIMARY_CARD_ID", "")]
    },
    "TC220_PRIMARY_CARD_ID_OVERFLOW": {
        "description": "Reject PRIMARY_CARD_ID overflow",
        "changes": [("PRIMARY_CARD_ID", "C" * 33)]
    },
    "TC221_PRIMARY_CARD_ID_NOT_FOUND": {
        "description": "Reject PRIMARY_CARD_ID not present in CARDS table",
        "changes": [("PRIMARY_CARD_ID", "CARD-NOT-EXIST")]
    },
    # ============================================================
    # 51. ADDRESS (STRING 400, OPTIONAL)
    # ============================================================
    "TC222_ADDRESS_VALID": {
        "description": "Accept valid ADDRESS",
        "changes": [("ADDRESS", "Main Street 10 Apt 5")]
    },
    "TC223_ADDRESS_MAX_SIZE_EXACT": {
        "description": "Accept ADDRESS with exact max size",
        "changes": [("ADDRESS", "A" * 400)]
    },
    "TC224_ADDRESS_EMPTY": {
        "description": "Accept empty ADDRESS",
        "changes": [("ADDRESS", "")]
    },
    "TC225_ADDRESS_OVERFLOW": {
        "description": "Reject ADDRESS overflow",
        "changes": [("ADDRESS", "A" * 401)]
    },

    # ============================================================
    # 52. ZONE (STRING 100, OPTIONAL)
    # ============================================================
    "TC226_ZONE_VALID": {
        "description": "Accept valid ZONE",
        "changes": [("ZONE", "CENTRAL_EUROPE")]
    },
    "TC227_ZONE_MAX_SIZE_EXACT": {
        "description": "Accept ZONE with exact max size",
        "changes": [("ZONE", "Z" * 100)]
    },
    "TC228_ZONE_EMPTY": {
        "description": "Accept empty ZONE",
        "changes": [("ZONE", "")]
    },
    "TC229_ZONE_OVERFLOW": {
        "description": "Reject ZONE overflow",
        "changes": [("ZONE", "Z" * 101)]
    },

    # ============================================================
    # 53. CITY (STRING 100, OPTIONAL)
    # ============================================================
    "TC230_CITY_VALID": {
        "description": "Accept valid CITY",
        "changes": [("CITY", "Poznan")]
    },
    "TC231_CITY_MAX_SIZE_EXACT": {
        "description": "Accept CITY with exact max size",
        "changes": [("CITY", "C" * 100)]
    },
    "TC232_CITY_EMPTY": {
        "description": "Accept empty CITY",
        "changes": [("CITY", "")]
    },
    "TC233_CITY_OVERFLOW": {
        "description": "Reject CITY overflow",
        "changes": [("CITY", "C" * 101)]
    },

    # ============================================================
    # 54. POSTAL_CODE (STRING 20, OPTIONAL)
    # ============================================================
    "TC234_POSTAL_CODE_VALID": {
        "description": "Accept valid POSTAL_CODE",
        "changes": [("POSTAL_CODE", "60-101")]
    },
    "TC235_POSTAL_CODE_MAX_SIZE_EXACT": {
        "description": "Accept POSTAL_CODE with exact max size",
        "changes": [("POSTAL_CODE", "P" * 20)]
    },
    "TC236_POSTAL_CODE_EMPTY": {
        "description": "Accept empty POSTAL_CODE",
        "changes": [("POSTAL_CODE", "")]
    },
    "TC237_POSTAL_CODE_OVERFLOW": {
        "description": "Reject POSTAL_CODE overflow",
        "changes": [("POSTAL_CODE", "P" * 21)]
    },

    # ============================================================
    # 55. COUNTRY_CODE (STRING 3, OPTIONAL)
    # ============================================================
    "TC238_COUNTRY_CODE_VALID": {
        "description": "Accept valid COUNTRY_CODE",
        "changes": [("COUNTRY_CODE", "PL")]
    },
    "TC239_COUNTRY_CODE_MAX_SIZE_EXACT": {
        "description": "Accept COUNTRY_CODE with exact max size",
        "changes": [("COUNTRY_CODE", "USA")]
    },
    "TC240_COUNTRY_CODE_EMPTY": {
        "description": "Accept empty COUNTRY_CODE",
        "changes": [("COUNTRY_CODE", "")]
    },
    "TC241_COUNTRY_CODE_OVERFLOW": {
        "description": "Reject COUNTRY_CODE overflow",
        "changes": [("COUNTRY_CODE", "POLX")]
    },

    # ============================================================
    # 56. ADDRESS_VALID_FROM (TIMESTAMP, DEFAULT = 19000101000000)
    # ============================================================
    "TC242_ADDRESS_VALID_FROM_DEFAULT": {
        "description": "Accept default ADDRESS_VALID_FROM when value is missing",
        "changes": [("ADDRESS_VALID_FROM", "")]
    },
    "TC243_ADDRESS_VALID_FROM_VALID": {
        "description": "Accept valid ADDRESS_VALID_FROM",
        "changes": [("ADDRESS_VALID_FROM", "20240101000000")]
    },
    "TC244_ADDRESS_VALID_FROM_INVALID_FORMAT": {
        "description": "Reject ADDRESS_VALID_FROM with invalid format",
        "changes": [("ADDRESS_VALID_FROM", "2024-01-01 00:00:00")]
    },
    "TC245_ADDRESS_VALID_FROM_INVALID_DATE": {
        "description": "Reject ADDRESS_VALID_FROM with invalid calendar date",
        "changes": [("ADDRESS_VALID_FROM", "20240230000000")]
    },

    # ============================================================
    # 57. ADDRESS_VALID_TO (TIMESTAMP, DEFAULT = 99991231000000)
    # ============================================================
    "TC246_ADDRESS_VALID_TO_DEFAULT": {
        "description": "Accept default ADDRESS_VALID_TO when value is missing",
        "changes": [("ADDRESS_VALID_TO", "")]
    },
    "TC247_ADDRESS_VALID_TO_VALID": {
        "description": "Accept valid ADDRESS_VALID_TO",
        "changes": [("ADDRESS_VALID_TO", "99991231000000")]
    },
    "TC248_ADDRESS_VALID_TO_INVALID_FORMAT": {
        "description": "Reject ADDRESS_VALID_TO with invalid format",
        "changes": [("ADDRESS_VALID_TO", "9999-12-31 00:00:00")]
    },
    "TC249_ADDRESS_VALID_TO_INVALID_DATE": {
        "description": "Reject ADDRESS_VALID_TO with invalid calendar date",
        "changes": [("ADDRESS_VALID_TO", "99990230000000")]
    },

    # ============================================================
    # 58. CREDIT_TURNOVER (DECIMAL 16,2, OPTIONAL)
    # ============================================================
    "TC250_CREDIT_TURNOVER_VALID": {
        "description": "Accept max valid CREDIT_TURNOVER",
        "changes": [("CREDIT_TURNOVER", 99999999999999.99)]
    },
    "TC251_CREDIT_TURNOVER_ZERO": {
        "description": "Accept CREDIT_TURNOVER zero value",
        "changes": [("CREDIT_TURNOVER", 0.00)]
    },
    "TC252_CREDIT_TURNOVER_EMPTY": {
        "description": "Accept empty CREDIT_TURNOVER",
        "changes": [("CREDIT_TURNOVER", "")]
    },
    "TC253_CREDIT_TURNOVER_NEGATIVE": {
        "description": "Reject negative CREDIT_TURNOVER",
        "changes": [("CREDIT_TURNOVER", -1.00)]
    },
    "TC254_CREDIT_TURNOVER_OVERFLOW": {
        "description": "Reject CREDIT_TURNOVER exceeding DECIMAL(16,2)",
        "changes": [("CREDIT_TURNOVER", 100000000000000.00)]
    },
    # ============================================================
    # 59. DEBIT_TURNOVER (DECIMAL 16,2, OPTIONAL)
    # ============================================================
    "TC255_DEBIT_TURNOVER_VALID": {
        "description": "Accept max valid DEBIT_TURNOVER",
        "changes": [("DEBIT_TURNOVER", 99999999999999.99)]
    },
    "TC256_DEBIT_TURNOVER_ZERO": {
        "description": "Accept DEBIT_TURNOVER zero value",
        "changes": [("DEBIT_TURNOVER", 0.00)]
    },
    "TC257_DEBIT_TURNOVER_EMPTY": {
        "description": "Accept empty DEBIT_TURNOVER",
        "changes": [("DEBIT_TURNOVER", "")]
    },
    "TC258_DEBIT_TURNOVER_NEGATIVE": {
        "description": "Reject negative DEBIT_TURNOVER",
        "changes": [("DEBIT_TURNOVER", -1.00)]
    },
    "TC259_DEBIT_TURNOVER_OVERFLOW": {
        "description": "Reject DEBIT_TURNOVER exceeding DECIMAL(16,2)",
        "changes": [("DEBIT_TURNOVER", 100000000000000.00)]
    },

    # ============================================================
    # 60. TURNOVER_FROM_DATE (DATE YYYYMMDD, OPTIONAL)
    # ============================================================
    "TC260_TURNOVER_FROM_DATE_VALID": {
        "description": "Accept valid TURNOVER_FROM_DATE",
        "changes": [("TURNOVER_FROM_DATE", "20240101")]
    },
    "TC261_TURNOVER_FROM_DATE_EMPTY": {
        "description": "Accept empty TURNOVER_FROM_DATE",
        "changes": [("TURNOVER_FROM_DATE", "")]
    },
    "TC262_TURNOVER_FROM_DATE_INVALID_FORMAT": {
        "description": "Reject TURNOVER_FROM_DATE with invalid format",
        "changes": [("TURNOVER_FROM_DATE", "2024-01-01")]
    },
    "TC263_TURNOVER_FROM_DATE_INVALID_DATE": {
        "description": "Reject TURNOVER_FROM_DATE with invalid calendar date",
        "changes": [("TURNOVER_FROM_DATE", "20240230")]
    },
    # ============================================================
    # 61. TURNOVER_TO_DATE (DATE YYYYMMDD, OPTIONAL)
    # ============================================================
    "TC264_TURNOVER_TO_DATE_VALID": {
        "description": "Accept valid TURNOVER_TO_DATE",
        "changes": [("TURNOVER_TO_DATE", "20241231")]
    },
    "TC265_TURNOVER_TO_DATE_EMPTY": {
        "description": "Accept empty TURNOVER_TO_DATE",
        "changes": [("TURNOVER_TO_DATE", "")]
    },
    "TC266_TURNOVER_TO_DATE_INVALID_FORMAT": {
        "description": "Reject TURNOVER_TO_DATE with invalid format",
        "changes": [("TURNOVER_TO_DATE", "2024-12-31")]
    },
    "TC267_TURNOVER_TO_DATE_INVALID_DATE": {
        "description": "Reject TURNOVER_TO_DATE with invalid calendar date",
        "changes": [("TURNOVER_TO_DATE", "20240230")]
    },

    # ============================================================
    # 62. HOLDING_BANK_NAME (STRING 80, OPTIONAL)
    # ============================================================
    "TC268_HOLDING_BANK_NAME_VALID": {
        "description": "Accept valid HOLDING_BANK_NAME",
        "changes": [("HOLDING_BANK_NAME", "Reyl Holding Bank SA")]
    },
    "TC269_HOLDING_BANK_NAME_MAX_SIZE_EXACT": {
        "description": "Accept HOLDING_BANK_NAME with exact max size",
        "changes": [("HOLDING_BANK_NAME", "H" * 80)]
    },
    "TC270_HOLDING_BANK_NAME_EMPTY": {
        "description": "Accept empty HOLDING_BANK_NAME",
        "changes": [("HOLDING_BANK_NAME", "")]
    },
    "TC271_HOLDING_BANK_NAME_OVERFLOW": {
        "description": "Reject HOLDING_BANK_NAME overflow",
        "changes": [("HOLDING_BANK_NAME", "H" * 81)]
    },

    # ============================================================
    # 63. SALARY_LODGED_FLAG (STRING 1, OPTIONAL, FLAG Y/N)
    # ============================================================
    "TC272_SALARY_LODGED_FLAG_Y": {
        "description": "Accept SALARY_LODGED_FLAG value Y",
        "changes": [("SALARY_LODGED_FLAG", "Y")]
    },
    "TC273_SALARY_LODGED_FLAG_N": {
        "description": "Accept SALARY_LODGED_FLAG value N",
        "changes": [("SALARY_LODGED_FLAG", "N")]
    },
    "TC274_SALARY_LODGED_FLAG_EMPTY": {
        "description": "Accept empty SALARY_LODGED_FLAG",
        "changes": [("SALARY_LODGED_FLAG", "")]
    },
    "TC275_SALARY_LODGED_FLAG_OVERFLOW": {
        "description": "Reject SALARY_LODGED_FLAG with more than one character",
        "changes": [("SALARY_LODGED_FLAG", "YN")]
    },
    # ============================================================
    # 64. ACCOUNT_ON_HOLD_FLAG (STRING 1, OPTIONAL, FLAG Y/N)
    # ============================================================
    "TC276_ACCOUNT_ON_HOLD_FLAG_Y": {
        "description": "Accept ACCOUNT_ON_HOLD_FLAG value Y",
        "changes": [("ACCOUNT_ON_HOLD_FLAG", "Y")]
    },
    "TC277_ACCOUNT_ON_HOLD_FLAG_N": {
        "description": "Accept ACCOUNT_ON_HOLD_FLAG value N",
        "changes": [("ACCOUNT_ON_HOLD_FLAG", "N")]
    },
    "TC278_ACCOUNT_ON_HOLD_FLAG_EMPTY": {
        "description": "Accept empty ACCOUNT_ON_HOLD_FLAG",
        "changes": [("ACCOUNT_ON_HOLD_FLAG", "")]
    },
    "TC279_ACCOUNT_ON_HOLD_FLAG_OVERFLOW": {
        "description": "Reject ACCOUNT_ON_HOLD_FLAG with more than one character",
        "changes": [("ACCOUNT_ON_HOLD_FLAG", "YY")]
    },

    # ============================================================
    # 65. SENT_CORRESPONDENCE_FLAG (STRING 1, OPTIONAL, FLAG Y/N)
    # ============================================================
    "TC280_SENT_CORRESPONDENCE_FLAG_Y": {
        "description": "Accept SENT_CORRESPONDENCE_FLAG value Y",
        "changes": [("SENT_CORRESPONDENCE_FLAG", "Y")]
    },
    "TC281_SENT_CORRESPONDENCE_FLAG_N": {
        "description": "Accept SENT_CORRESPONDENCE_FLAG value N",
        "changes": [("SENT_CORRESPONDENCE_FLAG", "N")]
    },
    "TC282_SENT_CORRESPONDENCE_FLAG_EMPTY": {
        "description": "Accept empty SENT_CORRESPONDENCE_FLAG",
        "changes": [("SENT_CORRESPONDENCE_FLAG", "")]
    },
    "TC283_SENT_CORRESPONDENCE_FLAG_OVERFLOW": {
        "description": "Reject SENT_CORRESPONDENCE_FLAG with more than one character",
        "changes": [("SENT_CORRESPONDENCE_FLAG", "NN")]
    },

    # ============================================================
    # 66. ACCOUNT_PURPOSE (STRING 5000, OPTIONAL)
    # ============================================================
    "TC284_ACCOUNT_PURPOSE_VALID": {
        "description": "Accept valid ACCOUNT_PURPOSE",
        "changes": [("ACCOUNT_PURPOSE", "Investment and savings account purposes")]
    },
    "TC285_ACCOUNT_PURPOSE_MAX_SIZE_EXACT": {
        "description": "Accept ACCOUNT_PURPOSE with exact max size",
        "changes": [("ACCOUNT_PURPOSE", "A" * 5000)]
    },
    "TC286_ACCOUNT_PURPOSE_EMPTY": {
        "description": "Accept empty ACCOUNT_PURPOSE",
        "changes": [("ACCOUNT_PURPOSE", "")]
    },
    "TC287_ACCOUNT_PURPOSE_OVERFLOW": {
        "description": "Reject ACCOUNT_PURPOSE overflow",
        "changes": [("ACCOUNT_PURPOSE", "A" * 5001)]
    },

    # ============================================================
    # 67. PRIMARY_CUSTOMER_CATEGORY_CODE (STRING 20, OPTIONAL, LOOKUP)
    # ============================================================
    "TC288_PRIMARY_CUSTOMER_CATEGORY_CODE_VALID": {
        "description": "Accept valid PRIMARY_CUSTOMER_CATEGORY_CODE",
        "changes": [("PRIMARY_CUSTOMER_CATEGORY_CODE", "RETAIL")]
    },
    "TC289_PRIMARY_CUSTOMER_CATEGORY_CODE_MAX_SIZE_EXACT": {
        "description": "Accept PRIMARY_CUSTOMER_CATEGORY_CODE with exact max size",
        "changes": [("PRIMARY_CUSTOMER_CATEGORY_CODE", "C" * 20)]
    },
    "TC290_PRIMARY_CUSTOMER_CATEGORY_CODE_EMPTY": {
        "description": "Accept empty PRIMARY_CUSTOMER_CATEGORY_CODE",
        "changes": [("PRIMARY_CUSTOMER_CATEGORY_CODE", "")]
    },
    "TC291_PRIMARY_CUSTOMER_CATEGORY_CODE_OVERFLOW": {
        "description": "Reject PRIMARY_CUSTOMER_CATEGORY_CODE overflow",
        "changes": [("PRIMARY_CUSTOMER_CATEGORY_CODE", "C" * 21)]
    },

    # ============================================================
    # 68. COLLECTED_BALANCE (DECIMAL 16,2, OPTIONAL)
    # ============================================================
    "TC292_COLLECTED_BALANCE_VALID": {
        "description": "Accept max valid COLLECTED_BALANCE",
        "changes": [("COLLECTED_BALANCE", 99999999999999.99)]
    },
    "TC293_COLLECTED_BALANCE_ZERO": {
        "description": "Accept COLLECTED_BALANCE zero value",
        "changes": [("COLLECTED_BALANCE", 0.00)]
    },
    "TC294_COLLECTED_BALANCE_EMPTY": {
        "description": "Accept empty COLLECTED_BALANCE",
        "changes": [("COLLECTED_BALANCE", "")]
    },
    "TC295_COLLECTED_BALANCE_NEGATIVE": {
        "description": "Reject negative COLLECTED_BALANCE",
        "changes": [("COLLECTED_BALANCE", -1.00)]
    },
    "TC296_COLLECTED_BALANCE_OVERFLOW": {
        "description": "Reject COLLECTED_BALANCE exceeding DECIMAL(16,2)",
        "changes": [("COLLECTED_BALANCE", 100000000000000.00)]
    },
    # ============================================================
    # 69. OTHER_HOLD_AMOUNT (DECIMAL 16,2, OPTIONAL)
    # ============================================================
    "TC297_OTHER_HOLD_AMOUNT_VALID": {
        "description": "Accept max valid OTHER_HOLD_AMOUNT",
        "changes": [("OTHER_HOLD_AMOUNT", 99999999999999.99)]
    },
    "TC298_OTHER_HOLD_AMOUNT_ZERO": {
        "description": "Accept OTHER_HOLD_AMOUNT zero value",
        "changes": [("OTHER_HOLD_AMOUNT", 0.00)]
    },
    "TC299_OTHER_HOLD_AMOUNT_EMPTY": {
        "description": "Accept empty OTHER_HOLD_AMOUNT",
        "changes": [("OTHER_HOLD_AMOUNT", "")]
    },
    "TC300_OTHER_HOLD_AMOUNT_NEGATIVE": {
        "description": "Reject negative OTHER_HOLD_AMOUNT",
        "changes": [("OTHER_HOLD_AMOUNT", -1.00)]
    },
    "TC301_OTHER_HOLD_AMOUNT_OVERFLOW": {
        "description": "Reject OTHER_HOLD_AMOUNT exceeding DECIMAL(16,2)",
        "changes": [("OTHER_HOLD_AMOUNT", 100000000000000.00)]
    },

    # ============================================================
    # 70. REPORTING_REGION (STRING 64, OPTIONAL)
    # ============================================================
    "TC302_REPORTING_REGION_VALID": {
        "description": "Accept valid REPORTING_REGION",
        "changes": [("REPORTING_REGION", "EUROPE_CENTRAL")]
    },
    "TC303_REPORTING_REGION_MAX_SIZE_EXACT": {
        "description": "Accept REPORTING_REGION with exact max size",
        "changes": [("REPORTING_REGION", "R" * 64)]
    },
    "TC304_REPORTING_REGION_EMPTY": {
        "description": "Accept empty REPORTING_REGION",
        "changes": [("REPORTING_REGION", "")]
    },
    "TC305_REPORTING_REGION_OVERFLOW": {
        "description": "Reject REPORTING_REGION overflow",
        "changes": [("REPORTING_REGION", "R" * 65)]
    },

    # ============================================================
    # 71. ACCOUNT_OPEN_CHANNEL (STRING 10, OPTIONAL)
    # ============================================================
    "TC306_ACCOUNT_OPEN_CHANNEL_VALID": {
        "description": "Accept valid ACCOUNT_OPEN_CHANNEL",
        "changes": [("ACCOUNT_OPEN_CHANNEL", "ONLINE")]
    },
    "TC307_ACCOUNT_OPEN_CHANNEL_MAX_SIZE_EXACT": {
        "description": "Accept ACCOUNT_OPEN_CHANNEL with exact max size",
        "changes": [("ACCOUNT_OPEN_CHANNEL", "C" * 10)]
    },
    "TC308_ACCOUNT_OPEN_CHANNEL_EMPTY": {
        "description": "Accept empty ACCOUNT_OPEN_CHANNEL",
        "changes": [("ACCOUNT_OPEN_CHANNEL", "")]
    },
    "TC309_ACCOUNT_OPEN_CHANNEL_OVERFLOW": {
        "description": "Reject ACCOUNT_OPEN_CHANNEL overflow",
        "changes": [("ACCOUNT_OPEN_CHANNEL", "C" * 11)]
    },

    # ============================================================
    # 72. ACCOUNT_CHANNEL_REMOTE_FLAG (STRING 1, OPTIONAL, FLAG Y/N)
    # ============================================================
    "TC310_ACCOUNT_CHANNEL_REMOTE_FLAG_Y": {
        "description": "Accept ACCOUNT_CHANNEL_REMOTE_FLAG value Y",
        "changes": [("ACCOUNT_CHANNEL_REMOTE_FLAG", "Y")]
    },
    "TC311_ACCOUNT_CHANNEL_REMOTE_FLAG_N": {
        "description": "Accept ACCOUNT_CHANNEL_REMOTE_FLAG value N",
        "changes": [("ACCOUNT_CHANNEL_REMOTE_FLAG", "N")]
    },
    "TC312_ACCOUNT_CHANNEL_REMOTE_FLAG_EMPTY": {
        "description": "Accept empty ACCOUNT_CHANNEL_REMOTE_FLAG",
        "changes": [("ACCOUNT_CHANNEL_REMOTE_FLAG", "")]
    },
    "TC313_ACCOUNT_CHANNEL_REMOTE_FLAG_OVERFLOW": {
        "description": "Reject ACCOUNT_CHANNEL_REMOTE_FLAG with more than one character",
        "changes": [("ACCOUNT_CHANNEL_REMOTE_FLAG", "YN")]
    }
}


def generate_prefixed_32char_id(test_id: str) -> str:
    prefix = test_id[:5].upper() + "_"

    random_len = 32 - len(prefix)
    random_part = uuid.uuid4().hex.upper()[:random_len]

    return prefix + random_part


def generate_and_print_test_rows():
    bf = BF(feed_type="accounts")

    for test_id, test in TEST_CASES.items():
        bf.read_data(BASE_BATCH_ROW)

        account_uid = generate_prefixed_32char_id(test_id)
        account_ref_id = generate_prefixed_32char_id(test_id)

        # Apply ONLY if test case does not explicitly override them
        if not any(f == "ACCOUNT_SOURCE_UNIQUE_ID" for f, _ in test["changes"]):
            bf.edit_field_by_name("ACCOUNT_SOURCE_UNIQUE_ID", account_uid)

        if not any(f == "ACCOUNT_SOURCE_REF_ID" for f, _ in test["changes"]):
            bf.edit_field_by_name("ACCOUNT_SOURCE_REF_ID", account_ref_id)

        # --- NEW: CUSTOMER_SOURCE_UNIQUE_ID ---
        if not any(f == "CUSTOMER_SOURCE_UNIQUE_ID" for f, _ in test["changes"]):
            bf.edit_field_by_name(
                "CUSTOMER_SOURCE_UNIQUE_ID",
                "PB1_TC_REYL_01"
            )

        for field_name, new_value in test["changes"]:
            bf.edit_field_by_name(field_name, new_value)

        # print("=" * 80)
        # print(f"{test_id}")
        # print(f"Description: {test['description']}")
        # print("Batch Row:")
        print(bf.dump_data())


generate_and_print_test_rows()
