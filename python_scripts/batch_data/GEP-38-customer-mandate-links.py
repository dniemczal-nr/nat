"""
Generate CUSTOMER_CUSTOMER_LINKS batch rows for GEP-38 Periodic Review test data.
Links all seeded customers to mandate with Investor link type.
"""

from BatchFeed import BatchFeed as BF

BASE_LINK_ROW = "CUST_ID|MANDATE_ID|Investor||N|19000101000000|99991231000000|-1||"

LINK_CASES = {
    "MEDIUM_LOW_TO_MANDATE": {
        "description": "Medium-Low risk customer linked to mandate with Investor",
        "customer1_id": "GEP38_CUST_MEDLOW_01",
        "customer2_id": "MANDATE_PERIODIC_REVIEW_01",
        "changes": [
            ("LinkType", "Investor"),
        ],
    },
    "MEDIUM_HIGH_TO_MANDATE": {
        "description": "Medium-High risk customer linked to mandate with Investor",
        "customer1_id": "GEP38_CUST_MEDHGH_01",
        "customer2_id": "MANDATE_PERIODIC_REVIEW_01",
        "changes": [
            ("LinkType", "Investor"),
        ],
    },
    "HIGH_TO_MANDATE": {
        "description": "High risk trigger customer linked to mandate with Investor",
        "customer1_id": "GEP38_CUST_HIGH_0001",
        "customer2_id": "MANDATE_PERIODIC_REVIEW_01",
        "changes": [
            ("LinkType", "Investor"),
        ],
    },
}


def generate_and_print_test_rows():
    bf = BF(feed_type="CUSTOMER_CUSTOMER_LINKS")
    for _, link in LINK_CASES.items():
        bf.read_data(BASE_LINK_ROW)
        bf.edit_field_by_name("CustomerSourceUniqueId1", link["customer1_id"])
        bf.edit_field_by_name("CustomerSourceUniqueId2", link["customer2_id"])

        for field_name, new_value in link["changes"]:
            bf.edit_field_by_name(field_name, new_value)

        print(bf.dump_data())

if __name__ == "__main__":
    generate_and_print_test_rows()



