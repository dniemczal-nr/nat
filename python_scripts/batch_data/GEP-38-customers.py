"""Generate CUSTOMERS rows for ISPREYLGEP-38 using dict-style case definitions.

Risk is driven by test country codes (same convention as other GEP scripts):
- LOW -> T1
- MEDIUM_LOW -> T2
- MEDIUM_HIGH -> T3
- HIGH -> T4
"""

from BatchFeed import BatchFeed as BF

BASE_BATCH_ROW = "20200531000000|PB1_TC_REYL_01|11|PB1_TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y"

RISK_TO_TEST_COUNTRY = {
    "LOW": "T1",
    "MEDIUM_LOW": "T2",
    "MEDIUM_HIGH": "T3",
    "HIGH": "T4",
}


def case_updates(risk_key: str, name_tag: str, category: str = "CONNECTED_PARTY", status: str = "ACTIVE") -> dict:
    risk_country = RISK_TO_TEST_COUNTRY[risk_key]
    return {
        "CustomerCategoryCode": category,
        "CustomerStatusCode": status,
        "IncorporationCountryCode": risk_country,
        "CountryOfOrigin": risk_country,
        "CustomerName": name_tag,
    }


def mandate_updates(name_tag: str, status: str = "ACTIVE") -> dict:
    # Mandates are loaded via CUSTOMERS feed with RETAIL category.
    return {
        "CustomerCategoryCode": "RETAIL",
        "CustomerStatusCode": status,
        "CustomerName": name_tag,
    }


TEST_CASES = {
    "GEP38_CUST_LOW_0001": {
        "description": "Low risk customer",
        "updates": case_updates("LOW", "GEP38_LOW"),
    },
    "GEP38_CUST_MEDLOW_01": {
        "description": "Medium-Low risk customer",
        "updates": case_updates("MEDIUM_LOW", "GEP38_MEDLOW"),
    },
    "GEP38_CUST_MEDHGH_01": {
        "description": "Medium-High risk customer",
        "updates": case_updates("MEDIUM_HIGH", "GEP38_MEDHIGH"),
    },
    "GEP38_CUST_HIGH_0001": {
        "description": "High risk customer",
        "updates": case_updates("HIGH", "GEP38_HIGH"),
    },
    "MANDATE_PERIODIC_REVIEW_01": {
        "description": "Mandate entity for periodic review links",
        "updates": mandate_updates("MANDATE_PERIODIC_REVIEW_01"),
    },
}

def generate_and_print_test_rows():
    bf = BF(feed_type="CUSTOMERS")
    for cust_id, test_case in TEST_CASES.items():
        bf.read_data(BASE_BATCH_ROW)
        bf.edit_field_by_name("CustomerSourceUniqueId", cust_id)
        bf.edit_field_by_name("CustomerSourceRefId", cust_id)

        for field_name, value in test_case["updates"].items():
            bf.edit_field_by_name(field_name, value)

        print(bf.dump_data())

if __name__ == "__main__":
    generate_and_print_test_rows()


