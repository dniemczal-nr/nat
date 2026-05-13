"""Generate CUSTOMER_CUSTOMER_LINKS rows for ISPREYLGEP-41 across all REYL org units.

Per org unit we generate:
- SUBJECT1 -> MANDATE
- SUBJECT2 -> MANDATE
"""

from BatchFeed import BatchFeed as BF

# Base row: two placeholder IDs, link type, empty ownership, no UBO flag,
# open-ended timestamps, default parent.
BASE_LINK_ROW = "CUST1_ID|CUST2_ID|Connected_Party||N|19000101000000|99991231000000|-1||"

ORG_UNIT_CODES = ["11", "44", "22", "55", "33", "66"]


def customer_id(role: str, org_code: str) -> str:
    role_prefix = {
        "MANDATE": "M",
        "SUBJECT1": "S1",
        "SUBJECT2": "S2",
    }[role]
    fill = {
        "MANDATE": "A",
        "SUBJECT1": "B",
        "SUBJECT2": "C",
    }[role]
    prefix = f"G41{role_prefix}{org_code}"
    return prefix + (fill * (26 - len(prefix)))


def generate_and_print_link_rows():
    bf = BF(feed_type="CUSTOMER_CUSTOMER_LINKS")

    for org_code in ORG_UNIT_CODES:
        for subject_role in ("SUBJECT1", "SUBJECT2"):
            bf.read_data(BASE_LINK_ROW)
            bf.edit_field_by_name("CustomerSourceUniqueId1", customer_id(subject_role, org_code))
            bf.edit_field_by_name("CustomerSourceUniqueId2", customer_id("MANDATE", org_code))
            bf.edit_field_by_name("LinkType", "Connected_Party")
            print(bf.dump_data())


if __name__ == "__main__":
    generate_and_print_link_rows()

