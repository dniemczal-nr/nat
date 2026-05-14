"""
Generate CUSTOMERS batch rows for ISPREYLGEP-33 - To Be Reviewed Flag tests.

Scenarios covered (05_33_ToBeReviewedFlag.feature):
  CUSTOMER_NRD_EXPIRY    - Scenario 2: NRD expiry sets TO_BE_REVIEWED_FLAG to 'Y'
  CUSTOMER_ALERT_CLOSURE - Scenario 3: Alert closure sets TO_BE_REVIEWED_FLAG to 'N' (pre-state: Y)
  CUSTOMER_LINKED_TO_MANDATE - Scenario 4: Customer linked to mandate with new alert
  MANDATE_LINKED_CUSTOMER    - Scenario 4: Mandate entity linked to CUSTOMER_LINKED_TO_MANDATE
  CUSTOMER_FINGERPRINT   - Scenario 5: Fingerprinted customer (identified via CustomerName)
  MANDATE_FINGERPRINT    - Scenario 5: Mandate used for CCS role link
  REAL_CUSTOMER          - Scenario 6: Real customer linked to blocked mandate
  MANDATE_BLOCKED        - Scenario 6: Mandate with TO_BE_REVIEWED_FLAG Y (blocks CDD workflow)

Identifiers are deterministic (hash-based) so the same customer can be referenced consistently.
"""

import hashlib
from BatchFeed import BatchFeed as BF

BASE_BATCH_ROW = "20200531000000|PB1_TC_REYL_01|11|PB1_TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y"

# Each key matches the placeholder used in the feature file (without the _ID suffix)
TEST_CASES = {
    # Scenario 2 - NRD expiry sets TO_BE_REVIEWED_FLAG to 'Y'
    "CUSTOMER_NRD_EXPIRY": {
        "description": "Customer used for NRD expiry test - flag expected to become Y after NRD expiry batch",
        "changes": [
            ("CustomerCategoryCode", "RETAIL"),
            ("CustomerStatusCode", "ACTIVE"),
        ],
    },
    # Scenario 3 - Alert closure sets TO_BE_REVIEWED_FLAG to 'N'
    "CUSTOMER_ALERT_CLOSURE": {
        "description": "Customer pre-set with active CDD alert - flag expected to become N after alert closure batch",
        "changes": [
            ("CustomerCategoryCode", "RETAIL"),
            ("CustomerStatusCode", "ACTIVE"),
        ],
    },
    # Scenario 4 - Customer linked to mandate with new alert
    "CUSTOMER_LINKED_TO_MANDATE": {
        "description": "Customer linked to mandate that has a new alert - flag expected to be Y",
        "changes": [
            ("CustomerCategoryCode", "CONNECTED_PARTY"),
            ("CustomerStatusCode", "ACTIVE"),
        ],
    },
    # Scenario 4 - Mandate entity linked to CUSTOMER_LINKED_TO_MANDATE
    "MANDATE_LINKED_CUSTOMER": {
        "description": "Mandate linked to CUSTOMER_LINKED_TO_MANDATE - a new alert on this mandate triggers the flag",
        "changes": [
            ("CustomerCategoryCode", "RETAIL"),
            ("CustomerStatusCode", "ACTIVE"),
        ],
    },
    # Scenario 5 - Fingerprinted customer with relevant role links
    # Update existing customer by changing only CustomerName.
    "CUSTOMER_FINGERPRINT": {
        "description": "Fingerprinted customer update - existing customer loaded with changed CustomerName; flag expected to become Y after CCS role link",
        "changes": [
            ("CustomerName", "GEP33_FINGERPRINT_CUSTOMER"),
        ],
    },
    # Scenario 5 - Mandate entity used in CCS role link
    "MANDATE_FINGERPRINT": {
        "description": "Mandate linked to fingerprinted customer via CCS AML_ROLE",
        "changes": [
            ("CustomerCategoryCode", "RETAIL"),
            ("CustomerStatusCode", "ACTIVE"),
            ("CustomerName", "GEP33_FINGERPRINT_MANDATE"),
        ],
    },
    # Scenario 6 - Real customer whose CDD workflow is blocked
    "REAL_CUSTOMER": {
        "description": "Real customer linked to blocked mandate - CDD workflow must be blocked when mandate flag is Y",
        "changes": [
            ("CustomerCategoryCode", "CONNECTED_PARTY"),
            ("CustomerStatusCode", "ACTIVE"),
        ],
    },
    # Scenario 6 - Mandate with TO_BE_REVIEWED_FLAG set to 'Y'
    "MANDATE_BLOCKED": {
        "description": "Mandate with TO_BE_REVIEWED_FLAG Y - blocks CDD workflow for linked real customer",
        "changes": [
            ("CustomerCategoryCode", "RETAIL"),
            ("CustomerStatusCode", "ACTIVE"),
        ],
    },
}


def deterministic_id(test_key: str, length: int = 26) -> str:
    """Generate a stable, deterministic identifier from the test case key."""
    h = hashlib.sha1(f"GEP33_{test_key}".encode("utf-8")).hexdigest().upper()
    return h[:length]


def generate_and_print_test_rows():
    bf = BF(feed_type="CUSTOMERS")

    for test_id, test in TEST_CASES.items():
        stable_id = deterministic_id(test_id)

        # Load base row
        bf.read_data(BASE_BATCH_ROW)

        # Set deterministic identifiers
        bf.edit_field_by_name("CustomerSourceUniqueId", stable_id)
        bf.edit_field_by_name("CustomerSourceRefId", stable_id)

        # Apply test-case-specific changes
        for field_name, new_value in test["changes"]:
            bf.edit_field_by_name(field_name, new_value)

        # Print result
        print(bf.dump_data())


if __name__ == "__main__":
    generate_and_print_test_rows()
