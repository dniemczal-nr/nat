from BatchFeed import BatchFeed as BF
BASE_BATCH_ROW = "20200531000000|PB1_TC_REYL_01|11|PB1_TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y"
TEST_CASES = {
    "TC00_SCORING_POSITIVE_PROSPECT_ACTIVE": {
        "description": "Scoring respects customer category and status - positive PROSPECT, ACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "PROSPECT"),
            ("CustomerStatusCode", "ACTIVE"),
        ]
    },
    "TC01_SCORING_POSITIVE_RETAIL_ACTIVE": {
        "description": "Scoring respects customer category and status - positive RETAIL, ACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "RETAIL"),
            ("CustomerStatusCode", "ACTIVE"),
        ]
    },
    "TC02_SCORING_POSITIVE_CONNECTED_ACTIVE": {
        "description": "Scoring respects customer category and status - positive CONNECTED_PARTY, ACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "CONNECTED_PARTY"),
            ("CustomerStatusCode", "ACTIVE"),
        ]
    },
    "TC03_SCORING_POSITIVE_NONE_ACTIVE": {
        "description": "Scoring respects customer category and status - positive None, ACTIVE case",
        "changes": [
            ("CustomerCategoryCode", ""),
            ("CustomerStatusCode", "ACTIVE"),
        ]
    },
    "TC04_SCORING_POSITIVE_PROSPECT_INACTIVE": {
        "description": "Scoring respects customer category and status - positive PROSPECT, INACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "PROSPECT"),
            ("CustomerStatusCode", "INACTIVE"),
        ]
    },
    "TC05_SCORING_POSITIVE_RETAIL_INACTIVE": {
        "description": "Scoring respects customer category and status - positive RETAIL, INACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "RETAIL"),
            ("CustomerStatusCode", "INACTIVE"),
        ]
    },
    "TC06_SCORING_POSITIVE_CONNECTED_INACTIVE": {
        "description": "Scoring respects customer category and status - positive CONNECTED_PARTY, INACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "CONNECTED_PARTY"),
            ("CustomerStatusCode", "INACTIVE"),
        ]
    },
    "TC07_SCORING_POSITIVE_NONE_INACTIVE": {
        "description": "Scoring respects customer category and status - positive None, INACTIVE case",
        "changes": [
            ("CustomerCategoryCode", ""),
            ("CustomerStatusCode", "INACTIVE"),
        ]
    },
    "TC08_SCORING_NEGATIVE_RESPONDENT_ACTIVE": {
        "description": "Scoring respects customer category and status - negative RESPONDENT, ACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "RESPONDENT"),
            ("CustomerStatusCode", "ACTIVE"),
        ]
    },
    "TC09_SCORING_NEGATIVE_SUBCUSTOMER_ACTIVE": {
        "description": "Scoring respects customer category and status - negative SUBCUSTOMER, ACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "SUBCUSTOMER"),
            ("CustomerStatusCode", "ACTIVE"),
        ]
    },
    "TC10_SCORING_NEGATIVE_CONDUCTOR_ACTIVE": {
        "description": "Scoring respects customer category and status - negative CONDUCTOR, ACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "CONDUCTOR"),
            ("CustomerStatusCode", "ACTIVE"),
        ]
    },
    "TC11_SCORING_NEGATIVE_RESPONDENT_INACTIVE": {
        "description": "Scoring respects customer category and status - negative RESPONDENT, INACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "RESPONDENT"),
            ("CustomerStatusCode", "INACTIVE"),
        ]
    },
    "TC12_SCORING_NEGATIVE_SUBCUSTOMER_INACTIVE": {
        "description": "Scoring respects customer category and status - negative SUBCUSTOMER, INACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "SUBCUSTOMER"),
            ("CustomerStatusCode", "INACTIVE"),
        ]
    },
    "TC13_SCORING_NEGATIVE_CONDUCTOR_INACTIVE": {
        "description": "Scoring respects customer category and status - negative CONDUCTOR, INACTIVE case",
        "changes": [
            ("CustomerCategoryCode", "CONDUCTOR"),
            ("CustomerStatusCode", "INACTIVE"),
        ]
    },
    "TC14_SCORING_NEGATIVE_PROSPECT_REJECTED": {
        "description": "Scoring respects customer category and status - negative PROSPECT, REJECTED case",
        "changes": [
            ("CustomerCategoryCode", "PROSPECT"),
            ("CustomerStatusCode", "REJECTED"),
        ]
    },
    "TC15_SCORING_NEGATIVE_RETAIL_REJECTED": {
        "description": "Scoring respects customer category and status - negative RETAIL, REJECTED case",
        "changes": [
            ("CustomerCategoryCode", "RETAIL"),
            ("CustomerStatusCode", "REJECTED"),
        ]
    },
    "TC16_SCORING_NEGATIVE_CONNECTED_REJECTED": {
        "description": "Scoring respects customer category and status - negative CONNECTED_PARTY, REJECTED case",
        "changes": [
            ("CustomerCategoryCode", "CONNECTED_PARTY"),
            ("CustomerStatusCode", "REJECTED"),
        ]
    },
    "TC17_SCORING_NEGATIVE_NONE_REJECTED": {
        "description": "Scoring respects customer category and status - negative None, REJECTED case",
        "changes": [
            ("CustomerCategoryCode", ""),
            ("CustomerStatusCode", "REJECTED"),
        ]
    },
    "TC18_SCORING_NEGATIVE_PROSPECT_CLOSED": {
        "description": "Scoring respects customer category and status - negative PROSPECT, CLOSED case",
        "changes": [
            ("CustomerCategoryCode", "PROSPECT"),
            ("CustomerStatusCode", "CLOSED"),
        ]
    },
    "TC19_SCORING_NEGATIVE_RETAIL_CLOSED": {
        "description": "Scoring respects customer category and status - negative RETAIL, CLOSED case",
        "changes": [
            ("CustomerCategoryCode", "RETAIL"),
            ("CustomerStatusCode", "CLOSED"),
        ]
    },
    "TC20_SCORING_NEGATIVE_CONNECTED_CLOSED": {
        "description": "Scoring respects customer category and status - negative CONNECTED_PARTY, CLOSED case",
        "changes": [
            ("CustomerCategoryCode", "CONNECTED_PARTY"),
            ("CustomerStatusCode", "CLOSED"),
        ]
    },
    "TC21_SCORING_NEGATIVE_NONE_CLOSED": {
        "description": "Scoring respects customer category and status - negative None, CLOSED case",
        "changes": [
            ("CustomerCategoryCode", ""),
            ("CustomerStatusCode", "CLOSED"),
        ]
    },
    "TC22_SCORING_NEGATIVE_RESPONDENT_REJECTED": {
        "description": "Scoring respects customer category and status - negative RESPONDENT, REJECTED case",
        "changes": [
            ("CustomerCategoryCode", "RESPONDENT"),
            ("CustomerStatusCode", "REJECTED"),
        ]
    },
    "TC23_SCORING_NEGATIVE_SUBCUSTOMER_REJECTED": {
        "description": "Scoring respects customer category and status - negative SUBCUSTOMER, REJECTED case",
        "changes": [
            ("CustomerCategoryCode", "SUBCUSTOMER"),
            ("CustomerStatusCode", "REJECTED"),
        ]
    },
    "TC24_SCORING_NEGATIVE_CONDUCTOR_REJECTED": {
        "description": "Scoring respects customer category and status - negative CONDUCTOR, REJECTED case",
        "changes": [
            ("CustomerCategoryCode", "CONDUCTOR"),
            ("CustomerStatusCode", "REJECTED"),
        ]
    },
    "TC25_SCORING_NEGATIVE_RESPONDENT_CLOSED": {
        "description": "Scoring respects customer category and status - negative RESPONDENT, CLOSED case",
        "changes": [
            ("CustomerCategoryCode", "RESPONDENT"),
            ("CustomerStatusCode", "CLOSED"),
        ]
    },
    "TC26_SCORING_NEGATIVE_SUBCUSTOMER_CLOSED": {
        "description": "Scoring respects customer category and status - negative SUBCUSTOMER, CLOSED case",
        "changes": [
            ("CustomerCategoryCode", "SUBCUSTOMER"),
            ("CustomerStatusCode", "CLOSED"),
        ]
    },
    "TC27_SCORING_NEGATIVE_CONDUCTOR_CLOSED": {
        "description": "Scoring respects customer category and status - negative CONDUCTOR, CLOSED case",
        "changes": [
            ("CustomerCategoryCode", "CONDUCTOR"),
            ("CustomerStatusCode", "CLOSED"),
        ]
    },
}
def random_string(length):
    import random
    import string
    return ''.join(random.choices(string.ascii_uppercase + string.digits, k=length))

def generate_and_print_test_rows():
    bf = BF(feed_type="CUSTOMERS")

    for test_id, test in TEST_CASES.items():
        identifier = random_string(26)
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


generate_and_print_test_rows()
