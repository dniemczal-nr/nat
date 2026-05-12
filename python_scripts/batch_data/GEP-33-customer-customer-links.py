"""
Generate CUSTOMER_CUSTOMER_LINKS batch rows for ISPREYLGEP-33 - To Be Reviewed Flag tests.

Links covered (05_33_ToBeReviewedFlag.feature):
  CUSTOMER_LINKED_TO_MANDATE → MANDATE_LINKED_CUSTOMER
    Scenario 4: Customer linked to mandate - when mandate gets a new alert, customer flag becomes Y.

  REAL_CUSTOMER → MANDATE_BLOCKED
    Scenario 6: Real customer linked to mandate with TO_BE_REVIEWED_FLAG Y -
    CDD workflow for REAL_CUSTOMER must be blocked.

Field layout (CUSTOMER_CUSTOMER_LINKS):
  1.  CustomerSourceUniqueId1    - REYL real customer
  2.  CustomerSourceUniqueId2    - REYL mandate
  3.  LinkType
  4.  PercentageOwnership
  5.  UltimateBeneficialOwnerFlag
  6.  FromTimestamp               - default 19000101000000
  7.  ToTimestamp                 - default 99991231000000
  8.  ParentId                    - default -1
  9.  ParentLinkType
  10. ParentPercentageOwnership

Identifiers are derived with the same deterministic function used in GEP-33-customers.py,
so they always resolve to the same CustomerSourceUniqueId values.
"""

import hashlib
from BatchFeed import BatchFeed as BF

# Base row: two placeholder IDs, link type, empty ownership, no UBO flag,
# open-ended timestamps, default parent.
BASE_LINK_ROW = "CUST1_ID|CUST2_ID|Connected_Party||N|19000101000000|99991231000000|-1||"

# Link definitions
# customer1 = real customer (REYL convention: field 1)
# customer2 = mandate      (REYL convention: field 2)
LINK_CASES = {
    # Scenario 4 - customer linked to mandate that will receive a new alert
    "LINKED_TO_MANDATE": {
        "description": "CUSTOMER_LINKED_TO_MANDATE → MANDATE_LINKED_CUSTOMER; "
                       "new alert on mandate triggers TO_BE_REVIEWED_FLAG Y on customer",
        "customer1_key": "CUSTOMER_LINKED_TO_MANDATE",
        "customer2_key": "MANDATE_LINKED_CUSTOMER",
        "changes": [
            ("LinkType", "Connected_Party"),
        ],
    },
    # Scenario 6 - real customer linked to blocked mandate (flag Y blocks CDD workflow)
    "REAL_TO_BLOCKED_MANDATE": {
        "description": "REAL_CUSTOMER → MANDATE_BLOCKED; "
                       "CDD workflow for real customer must be blocked when mandate TO_BE_REVIEWED_FLAG = Y",
        "customer1_key": "REAL_CUSTOMER",
        "customer2_key": "MANDATE_BLOCKED",
        "changes": [
            ("LinkType", "Connected_Party"),
        ],
    },
}


def deterministic_id(test_key: str, length: int = 26) -> str:
    """Mirrors the same function in GEP-33-customers.py for consistent IDs."""
    h = hashlib.sha1(f"GEP33_{test_key}".encode("utf-8")).hexdigest().upper()
    return h[:length]


def generate_and_print_link_rows():
    bf = BF(feed_type="CUSTOMER_CUSTOMER_LINKS")

    for link_id, link in LINK_CASES.items():
        cust1_id = deterministic_id(link["customer1_key"])
        cust2_id = deterministic_id(link["customer2_key"])

        # Load base row
        bf.read_data(BASE_LINK_ROW)

        # Set customer IDs
        bf.edit_field_by_name("CustomerSourceUniqueId1", cust1_id)
        bf.edit_field_by_name("CustomerSourceUniqueId2", cust2_id)

        # Apply link-specific changes
        for field_name, new_value in link["changes"]:
            bf.edit_field_by_name(field_name, new_value)

        # Print result
        print(bf.dump_data())


if __name__ == "__main__":
    generate_and_print_link_rows()

