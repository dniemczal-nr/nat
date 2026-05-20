import uuid
from BatchFeed import BatchFeed as BF

"""
Feed Type: Accounts
"""

BASE_BATCH_ROW = "TC01_AS112|Account_St_D"

TEST_CASES = {
    "TC01_VALID_BASELINE": {
        "description": "Valid baseline account status record with all fields populated",
        "changes": []
    },

    # ============================================================
    # 1. ACCOUNT_STATUS_CODE (STRING 10, REQUIRED, PK)
    # ============================================================
    "TC02_ACCOUNT_STATUS_CODE_VALID": {
        "description": "Accept valid ACCOUNT_STATUS_CODE",
        "changes": [("ACCOUNT_STATUS_CODE", "TC02_AS111")]
    },
    "TC03_ACCOUNT_STATUS_CODE_MAX_SIZE_EXACT": {
        "description": "Accept ACCOUNT_STATUS_CODE with exact max size",
        "changes": [("ACCOUNT_STATUS_CODE", "A" * 10)]
    },
    "TC04_ACCOUNT_STATUS_CODE_MISSING": {
        "description": "Reject missing ACCOUNT_STATUS_CODE",
        "changes": [("ACCOUNT_STATUS_CODE", "")]
    },
    "TC05_ACCOUNT_STATUS_CODE_OVERFLOW": {
        "description": "Reject ACCOUNT_STATUS_CODE overflow",
        "changes": [("ACCOUNT_STATUS_CODE", "A" * 11)]
    },
    "TC06_ACCOUNT_STATUS_CODE_DUPLICATE": {
        "description": "Reject duplicate ACCOUNT_STATUS_CODE (PK violation)",
        "changes": [("ACCOUNT_STATUS_CODE", "ACTIVE")]
    },

    # ============================================================
    # 2. ACCOUNT_STATUS_DESC (STRING 30, OPTIONAL)
    # ============================================================
    "TC07_ACCOUNT_STATUS_DESC_VALID": {
        "description": "Accept valid ACCOUNT_STATUS_DESC",
        "changes": [("ACCOUNT_STATUS_DESC", "Active account")]
    },
    "TC08_ACCOUNT_STATUS_DESC_MAX_SIZE_EXACT": {
        "description": "Accept ACCOUNT_STATUS_DESC with exact max size",
        "changes": [("ACCOUNT_STATUS_DESC", "D" * 30)]
    },
    "TC09_ACCOUNT_STATUS_DESC_EMPTY": {
        "description": "Accept empty ACCOUNT_STATUS_DESC",
        "changes": [("ACCOUNT_STATUS_DESC", "")]
    },
    "TC10_ACCOUNT_STATUS_DESC_OVERFLOW": {
        "description": "Reject ACCOUNT_STATUS_DESC overflow",
        "changes": [("ACCOUNT_STATUS_DESC", "D" * 31)]
    }
}


# ✅ GENERATOR PK (STRING 10)
def generate_status_code(test_id: str) -> str:
    prefix = test_id[:5].upper()  # np. TC01_
    remaining = 10 - len(prefix)

    if remaining > 0:
        return (prefix + uuid.uuid4().hex.upper()[:remaining])[:10]
    return prefix[:10]


# ✅ MAIN
def generate_and_print_test_rows():
    bf = BF(feed_type="account_status")

    for test_id, test in TEST_CASES.items():
        bf.read_data(BASE_BATCH_ROW)

        # ✅ DLA TC01 NIE GENERUJ — zostaw BASE_BATCH_ROW
        if test_id != "TC01_VALID_BASELINE":
            if not any(f == "ACCOUNT_STATUS_CODE" for f, _ in test["changes"]):
                bf.edit_field_by_name(
                    "ACCOUNT_STATUS_CODE",
                    generate_status_code(test_id)
                )

        # ✅ APPLY TEST CASE CHANGES
        for field_name, new_value in test["changes"]:
            bf.edit_field_by_name(field_name, new_value)

        # ✅ OUTPUT
        print(bf.dump_data())


generate_and_print_test_rows()