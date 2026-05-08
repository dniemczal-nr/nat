from BatchFeed import BatchFeed as BF
BASE_BATCH_ROW = "20200531000000|PB1_TC_REYL_01|11|PB1_TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y"

# Scope rule used for this matrix:
# IN SCOPE  -> category=PROSPECT, OR (status in [ACTIVE, INACTIVE] and category in [RETAIL, CONNECTED_PARTY])
# OUT SCOPE -> status in [REJECTED, CLOSED], and all other combinations not matching IN SCOPE
TEST_CASES = {
    "C1_OUT_RETAIL_REJECTED": {
        "description": "C1 - OUT OF SCOPE - RETAIL + REJECTED",
        "changes": [("CustomerCategoryCode", "RETAIL"), ("CustomerStatusCode", "REJECTED")],
    },
    "C2_OUT_CONNECTED_PARTY_CLOSED": {
        "description": "C2 - OUT OF SCOPE - CONNECTED_PARTY + CLOSED",
        "changes": [("CustomerCategoryCode", "CONNECTED_PARTY"), ("CustomerStatusCode", "CLOSED")],
    },
    "C3_IN_RETAIL_ACTIVE": {
        "description": "C3 - IN SCOPE - RETAIL + ACTIVE",
        "changes": [("CustomerCategoryCode", "RETAIL"), ("CustomerStatusCode", "ACTIVE")],
    },
    "C4_OUT_CONNECTED_PARTY_REJECTED": {
        "description": "C4 - OUT OF SCOPE - CONNECTED_PARTY + REJECTED",
        "changes": [("CustomerCategoryCode", "CONNECTED_PARTY"), ("CustomerStatusCode", "REJECTED")],
    },
    "C5_OUT_CORPORATE_ACTIVE": {
        "description": "C5 - OUT OF SCOPE - CORPORATE + ACTIVE",
        "changes": [("CustomerCategoryCode", "CORPORATE"), ("CustomerStatusCode", "ACTIVE")],
    },
    "C6_IN_PROSPECT_ACTIVE": {
        "description": "C6 - IN SCOPE - PROSPECT + ACTIVE",
        "changes": [("CustomerCategoryCode", "PROSPECT"), ("CustomerStatusCode", "ACTIVE")],
    },
    "C7_IN_PROSPECT_INACTIVE": {
        "description": "C7 - IN SCOPE - PROSPECT + INACTIVE",
        "changes": [("CustomerCategoryCode", "PROSPECT"), ("CustomerStatusCode", "INACTIVE")],
    },
    "C8_OUT_CORPORATE_INACTIVE": {
        "description": "C8 - OUT OF SCOPE - CORPORATE + INACTIVE",
        "changes": [("CustomerCategoryCode", "CORPORATE"), ("CustomerStatusCode", "INACTIVE")],
    },
    "C9_IN_CONNECTED_PARTY_ACTIVE": {
        "description": "C9 - IN SCOPE - CONNECTED_PARTY + ACTIVE",
        "changes": [("CustomerCategoryCode", "CONNECTED_PARTY"), ("CustomerStatusCode", "ACTIVE")],
    },
    "C10_OUT_INSTITUTIONAL_REJECTED": {
        "description": "C10 - OUT OF SCOPE - INSTITUTIONAL + REJECTED",
        "changes": [("CustomerCategoryCode", "INSTITUTIONAL"), ("CustomerStatusCode", "REJECTED")],
    },
    "C11_IN_RETAIL_INACTIVE": {
        "description": "C11 - IN SCOPE - RETAIL + INACTIVE",
        "changes": [("CustomerCategoryCode", "RETAIL"), ("CustomerStatusCode", "INACTIVE")],
    },
    "C12_OUT_PRIVATE_CLOSED": {
        "description": "C12 - OUT OF SCOPE - PRIVATE + CLOSED",
        "changes": [("CustomerCategoryCode", "PRIVATE"), ("CustomerStatusCode", "CLOSED")],
    },
    "C13_IN_CONNECTED_PARTY_INACTIVE": {
        "description": "C13 - IN SCOPE - CONNECTED_PARTY + INACTIVE",
        "changes": [("CustomerCategoryCode", "CONNECTED_PARTY"), ("CustomerStatusCode", "INACTIVE")],
    },
    "C14_OUT_CORPORATE_REJECTED": {
        "description": "C14 - OUT OF SCOPE - CORPORATE + REJECTED",
        "changes": [("CustomerCategoryCode", "CORPORATE"), ("CustomerStatusCode", "REJECTED")],
    },
    "C15_IN_RETAIL_ACTIVE": {
        "description": "C15 - IN SCOPE - RETAIL + ACTIVE",
        "changes": [("CustomerCategoryCode", "RETAIL"), ("CustomerStatusCode", "ACTIVE")],
    },
    "C16_OUT_CONNECTED_PARTY_CLOSED": {
        "description": "C16 - OUT OF SCOPE - CONNECTED_PARTY + CLOSED",
        "changes": [("CustomerCategoryCode", "CONNECTED_PARTY"), ("CustomerStatusCode", "CLOSED")],
    },
    "C17_IN_PROSPECT_INACTIVE": {
        "description": "C17 - IN SCOPE - PROSPECT + INACTIVE",
        "changes": [("CustomerCategoryCode", "PROSPECT"), ("CustomerStatusCode", "INACTIVE")],
    },
    "C18_OUT_CORPORATE_CLOSED": {
        "description": "C18 - OUT OF SCOPE - CORPORATE + CLOSED",
        "changes": [("CustomerCategoryCode", "CORPORATE"), ("CustomerStatusCode", "CLOSED")],
    },
}
def random_string(length):
    import random
    import string
    return ''.join(random.choices(string.ascii_uppercase + string.digits, k=length))

def generate_and_print_test_rows():
    bf = BF(feed_type="CUSTOMERS")

    for test_id, test in TEST_CASES.items():
        identifier = test_id[0:12] + random_string(8)  # Unique identifier for this test case
        # Load base row
        bf.read_data(BASE_BATCH_ROW)

        #change identifiers
        bf.edit_field_by_name("CustomerSourceUniqueId", identifier)
        bf.edit_field_by_name("CustomerSourceRefId", identifier)

        # Apply changes
        for field_name, new_value in test["changes"]:
            bf.edit_field_by_name(field_name, new_value)

        # Print result
        # print("=" * 80)
        # print(f"{test_id}")
        # print(f"Description: {test['description']}")
        # print("Batch Row:")
        print(bf.dump_data())

if __name__ == "__main__":
    generate_and_print_test_rows()
