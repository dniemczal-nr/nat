"""
Generate CUSTOMER_CUSTOMER_LINKS feed for ISPREYLGEP-39 EDR scenarios.

Pattern aligned with GEP-39-customers.py:
- deterministic identifiers from role/type/orgunit/purpose
- BASE_LINK_ROW + TEST_CASES iteration
- print rows to stdout
- save generated PRE file and a JSON reference map
"""

from pathlib import Path
import json
import sys

from BatchFeed import BatchFeed as BF


BASE_LINK_ROW = "CUST1_ID|CUST2_ID|Investor|60|N|19000101000000|99991231000000|-1||"

OUT_DIR = Path(__file__).resolve().parent / "out"
LINKS_FILE = OUT_DIR / "CUSTOMER_CUSTOMER_LINK_YYYYMMDD_GEP39.txt"
LINKS_MAP_FILE = OUT_DIR / "CUSTOMER_CUSTOMER_LINK_YYYYMMDD_GEP39_MAP.json"


CUSTOMER_IDS = {
    # Connected parties (from GEP-39-customers.py output)
    "CP1": "G39_CP_P_11_CCS_6B1123",
    "CP2": "G39_CP_C_44_KYC_00C42A",
    "CP3": "G39_CP_P_22_BOTH_8B4093",
    "CP4": "G39_CP_C_55_KYCN_02191A",
    "CP7": "G39_CP_P_11_NONAML1_3ECE89",
    "CP8": "G39_CP_C_44_NONAML2_D7578F",
    # Mandates (from GEP-39-customers.py output)
    "M1": "G39_M_C_11_M1_E5052E",
    "M3": "G39_M_C_11_M3_1F1A95",
    "M4": "G39_M_C_44_M4_F0DF7B",
    "M5": "G39_M_C_55_M5_9FCD7A",
}


TEST_CASE_BLUEPRINTS = [
    (
        "L01_CP1_TO_M3_AML",
        "CP1 linked to M3 (Investor role, AML relevant) for CCS no-propagation verification",
        "CP1",
        "M3",
        "Investor",
        "60",
    ),
    (
        "L02_CP2_TO_M4_AML",
        "CP2 linked to M4 (Investor role, AML relevant) for KYC positive scope",
        "CP2",
        "M4",
        "Investor",
        "60",
    ),
    (
        "L03_CP3_TO_M4_AML",
        "CP3 linked to M4 (Investor role, AML relevant) for combined CCS+KYC scope",
        "CP3",
        "M4",
        "Investor",
        "60",
    ),
    (
        "L04_CP4_TO_M5_AML",
        "CP4 linked to M5 (Investor role, AML relevant) for KYC negative UPDATED_KYC='N' case",
        "CP4",
        "M5",
        "Investor",
        "60",
    ),
    (
        "L05_CP7_TO_M1_NONAML",
        "CP7 linked to M1 (non-AML) for entity-link visibility coverage",
        "CP7",
        "M1",
        "DEMENTOR",
        "10",
    ),
    (
        "L06_CP8_TO_M4_NONAML",
        "CP8 linked to M4 (non-AML) for entity-link visibility coverage",
        "CP8",
        "M4",
        "DEMENTOR",
        "10",
    ),
]


def resolve_entity_id(entity_key: str) -> str:
    return CUSTOMER_IDS[entity_key]


def build_test_cases() -> dict:
    cases = {}
    for test_id, description, customer1_key, customer2_key, link_type, percentage_ownership in TEST_CASE_BLUEPRINTS:
        customer1_id = resolve_entity_id(customer1_key)
        customer2_id = resolve_entity_id(customer2_key)

        cases[test_id] = {
            "description": description,
            "customer1_id": customer1_id,
            "customer2_id": customer2_id,
            "changes": [
                ("CustomerSourceUniqueId1", customer1_id),
                ("CustomerSourceUniqueId2", customer2_id),
                ("LinkType", link_type),
                ("PercentageOwnership", percentage_ownership),
                ("UltimateBeneficialOwnerFlag", "N"),
                ("FromTimestamp", "19000101000000"),
                ("ToTimestamp", "99991231000000"),
                ("ParentId", "-1"),
                ("ParentLinkType", ""),
                ("ParentPercentageOwnership", ""),
            ],
        }
    return cases


TEST_CASES = build_test_cases()


def generate_and_print_link_rows() -> None:
    bf = BF(feed_type="CUSTOMER_CUSTOMER_LINKS")
    generated = []
    rows = []

    for test_id, test in TEST_CASES.items():
        bf.read_data(BASE_LINK_ROW)

        for field_name, new_value in test["changes"]:
            bf.edit_field_by_name(field_name, new_value)

        row = bf.dump_data()
        print(row)
        rows.append(row)

        generated.append(
            {
                "test_id": test_id,
                "description": test["description"],
                "customer1_id": test["customer1_id"],
                "customer2_id": test["customer2_id"],
            }
        )

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    LINKS_FILE.write_text("\n".join(rows) + "\n", encoding="utf-8")
    LINKS_MAP_FILE.write_text(json.dumps(generated, indent=2), encoding="utf-8")

    print("", file=sys.stderr)
    print("[GEP-39 CCL REFERENCE] description: customer1_id -> customer2_id", file=sys.stderr)
    for item in generated:
        print(
            f"{item['description']}: {item['customer1_id']} -> {item['customer2_id']}",
            file=sys.stderr,
        )
    print(f"Links file saved to: {LINKS_FILE}", file=sys.stderr)
    print(f"Map saved to: {LINKS_MAP_FILE}", file=sys.stderr)


if __name__ == "__main__":
    generate_and_print_link_rows()





