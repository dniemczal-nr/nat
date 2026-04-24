from BatchFeed import BatchFeed as BF

"""
Feed Type: Country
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
BASE_BATCH_ROW = "POL|Poland|POL|N|N|N|N|N|N|N|Y|N|Europe|EU|N|10|0|N|0|N|N|N|N"
TEST_CASES = {
    "TC01_VALID_BASELINE": {
        "description": "Valid baseline record",
        "changes": []
    },
    "TC02_COUNTRY_CODE_TOO_LONG": {
        "description": "COUNTRY_CODE exceeds max length",
        "changes": [
            ("COUNTRY_CODE", "POLAND")
        ]
    },
    "TC03_EMPTY_COUNTRY_NAME": {
        "description": "Mandatory COUNTRY_NAME empty",
        "changes": [
            ("COUNTRY_NAME", "")
        ]
    },
    "TC04_INVALID_REGION_CODE": {
        "description": "REGION_CODE not from allowed list",
        "changes": [
            ("REGION_CODE", "XX")
        ]
    },
    "TC05_TAX_HAVEN_AND_HIGH_RISK": {
        "description": "Country marked as tax haven and high risk",
        "changes": [
            ("TAX_HAVEN_FLAG", "Y"),
            ("HIGHRISK_FLAG", "Y")
        ]
    },
    "TC06_OFAC_COUNTRY": {
        "description": "Country on OFAC list",
        "changes": [
            ("OFAC_FLAG", "Y")
        ]
    },
    "TC07_NEGATIVE_RISK_SCORE": {
        "description": "Negative FRDDC risk score",
        "changes": [
            ("FRDDC_RISK", "-5")
        ]
    },
    "TC08_INVALID_FLAG_VALUE": {
        "description": "Invalid flag value for EUROPE_FLAG",
        "changes": [
            ("EUROPE_FLAG", "X")
        ]
    },
    "TC09_EU_HIGH_RISK_NON_EU": {
        "description": "EU high risk flag set for non-EU country",
        "changes": [
            ("REGION_CODE", "NA"),
            ("EU_HIGH_RISK_3RD_COUNTRY_FLAG", "Y")
        ]
    }
}

def generate_and_print_test_rows():
    bf = BF(feed_type="country")

    for test_id, test in TEST_CASES.items():
        # Load base row
        bf.read_data(BASE_BATCH_ROW)

        # Apply changes
        for field_name, new_value in test["changes"]:
            bf.edit_field_by_name(field_name, new_value)

        # Print result
        print("=" * 80)
        print(f"{test_id}")
        print(f"Description: {test['description']}")
        print("Batch Row:")
        print(bf.dump_data())


generate_and_print_test_rows()