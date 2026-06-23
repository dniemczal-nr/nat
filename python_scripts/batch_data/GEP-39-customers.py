from pathlib import Path
import hashlib
import json
import sys

from BatchFeed import BatchFeed as BF


BASE_BATCH_ROW = "20200531000000|PB1_TC_REYL_01|11|PB1_TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y"

OUT_DIR = Path(__file__).resolve().parent / "out"
MAP_FILE = OUT_DIR / "CUSTOMERS_YYYYMMDD_GEP39_MAP.json"
CUSTOMERS_FILE = OUT_DIR / "CUSTOMERS_YYYYMMDD_GEP39_PRE.txt"


def make_id(role: str, customer_type: str, orgunit: str, purpose: str) -> str:
    seed = f"{role}|{customer_type}|{orgunit}|{purpose}".encode("ascii")
    h6 = hashlib.sha1(seed).hexdigest().upper()[:6]
    return f"G39_{role}_{customer_type}_{orgunit}_{purpose}_{h6}"


CUSTOMER_BLUEPRINTS = [
    ("TC01_CP1_CCS", "CP for CCS scenario (+M1;-M2 and linked to M3)", "CP", "P", "11", "CCS", "CONNECTED_PARTY"),
    ("TC02_CP2_KYC", "CP for KYC positive scenario (linked to M4)", "CP", "C", "44", "KYC", "CONNECTED_PARTY"),
    ("TC03_CP3_BOTH", "CP for CCS+KYC combined scenario", "CP", "P", "22", "BOTH", "CONNECTED_PARTY"),
    ("TC04_CP4_KYCN", "CP for KYC negative scenario UPDATED_KYC='N'", "CP", "C", "55", "KYCN", "CONNECTED_PARTY"),
    ("TC05_CP5_NOLINK", "CP with KYC update and no linked mandate", "CP", "P", "33", "NOLINK", "CONNECTED_PARTY"),
    ("TC06_CP6_BADMID", "CP for invalid mandate id in CCS", "CP", "C", "66", "BADMID", "CONNECTED_PARTY"),
    ("TC07_CP7_NONAML1", "CP with non-AML link (entity link visibility)", "CP", "P", "11", "NONAML1", "CONNECTED_PARTY"),
    ("TC08_CP8_NONAML2", "CP with non-AML link (entity link visibility)", "CP", "C", "44", "NONAML2", "CONNECTED_PARTY"),
    ("TC09_M1", "Mandate M1 for CCS/BOTH scope", "M", "C", "11", "M1", "RETAIL"),
    ("TC10_M2", "Mandate M2 for CCS removal scope", "M", "C", "11", "M2", "RETAIL"),
    ("TC11_M3", "Mandate M3 for no-propagation check", "M", "C", "11", "M3", "RETAIL"),
    ("TC12_M4", "Mandate M4 for KYC/BOTH positive scope", "M", "C", "44", "M4", "RETAIL"),
    ("TC13_M5", "Mandate M5 for KYC negative scope", "M", "C", "55", "M5", "RETAIL"),
    ("TC14_M6", "Mandate M6 for open/closed alert balancing", "M", "C", "66", "M6", "RETAIL"),
]


def build_test_cases():
    cases = {}
    for test_id, description, role, customer_type, orgunit, purpose, category in CUSTOMER_BLUEPRINTS:
        customer_id = make_id(role, customer_type, orgunit, purpose)
        cases[test_id] = {
            "description": description,
            "customer_id": customer_id,
            "changes": [
                ("CustomerSourceUniqueId", customer_id),
                ("CustomerSourceRefId", customer_id),
                ("CustomerName", customer_id),
                ("OrgUnitCode", orgunit),
                ("CustomerTypeCode", customer_type),
                ("CustomerCategoryCode", category),
                ("CustomerStatusCode", "ACTIVE"),
            ],
        }
    return cases


TEST_CASES = build_test_cases()


def generate_and_print_test_rows():
    bf = BF(feed_type="CUSTOMERS")
    generated = []
    rows = []

    for test_id, test in TEST_CASES.items():
        bf.read_data(BASE_BATCH_ROW)

        for field_name, new_value in test["changes"]:
            bf.edit_field_by_name(field_name, new_value)

        row = bf.dump_data()
        print(row)
        rows.append(row)
        generated.append(
            {
                "test_id": test_id,
                "description": test["description"],
                "customer_id": test["customer_id"],
            }
        )

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    CUSTOMERS_FILE.write_text("\n".join(rows) + "\n", encoding="utf-8")
    MAP_FILE.write_text(json.dumps(generated, indent=2), encoding="utf-8")

    print("", file=sys.stderr)
    print("[GEP-39 CUSTOMERS REFERENCE] description: customer_id", file=sys.stderr)
    for item in generated:
        print(f"{item['description']}: {item['customer_id']}", file=sys.stderr)
    print(f"Customers file saved to: {CUSTOMERS_FILE}", file=sys.stderr)
    print(f"Map saved to: {MAP_FILE}", file=sys.stderr)


if __name__ == "__main__":
    generate_and_print_test_rows()
