"""
Generate full CUSTOMERS files for PRE/POST transition coverage.

- Writes one full file for PRE rows and one full file for POST rows.
- Deterministic identifiers per test key so the same customer can be updated:
    CustomerSourceUniqueId, CustomerSourceRefId

Output:
  ./out/CUSTOMERS_<YYYYMMDD>_PRE.txt
  ./out/CUSTOMERS_<YYYYMMDD>_POST.txt
"""

from pathlib import Path
import hashlib
import json

from BatchFeed import BatchFeed as BF


# --------------------------------------------------------------------------------------
# Base row used as template (pipe-delimited)
# --------------------------------------------------------------------------------------
BASE_BATCH_ROW = "20200531000000|PB1_TC_REYL_01|11|PB1_TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp;amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y"


# --------------------------------------------------------------------------------------
# Transition coverage: ALL->ALL for T1..T4 (16) x Personal/Corporate (2) = 32
#
# Dict values are plain field names only (no initial/updated, no ExpectedRiskCode).
# For each test key:
#   - PRE uses the "from" T-code in both country fields
#   - POST uses the "to"   T-code in both country fields
#
# CUSTOMER_CATEGORY_CODE:
#   P = Personal
#   C = Corporate
# --------------------------------------------------------------------------------------

TEST_CASES_PRE = {
    # =========================
    # PERSONAL ("P") — 16 cases
    # =========================
    "TC_P_T1_TO_T1_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_P_T1_TO_T2_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_P_T1_TO_T3_OU33": {"OrgUnitCode": "33", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_P_T1_TO_T4_OU44": {"OrgUnitCode": "44", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T1", "country_of_origin": "T1"},

    "TC_P_T2_TO_T1_OU55": {"OrgUnitCode": "55", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_P_T2_TO_T2_OU66": {"OrgUnitCode": "66", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_P_T2_TO_T3_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_P_T2_TO_T4_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T2", "country_of_origin": "T2"},

    "TC_P_T3_TO_T1_OU33": {"OrgUnitCode": "33", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_P_T3_TO_T2_OU44": {"OrgUnitCode": "44", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_P_T3_TO_T3_OU55": {"OrgUnitCode": "55", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_P_T3_TO_T4_OU66": {"OrgUnitCode": "66", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T3", "country_of_origin": "T3"},

    "TC_P_T4_TO_T1_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T4", "country_of_origin": "T4"},
    "TC_P_T4_TO_T2_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T4", "country_of_origin": "T4"},
    "TC_P_T4_TO_T3_OU33": {"OrgUnitCode": "33", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T4", "country_of_origin": "T4"},
    "TC_P_T4_TO_T4_OU44": {"OrgUnitCode": "44", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T4", "country_of_origin": "T4"},

    # ==========================
    # CORPORATE ("C") — 16 cases
    # ==========================
    "TC_C_T1_TO_T1_OU55": {"OrgUnitCode": "55", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_C_T1_TO_T2_OU66": {"OrgUnitCode": "66", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_C_T1_TO_T3_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_C_T1_TO_T4_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T1", "country_of_origin": "T1"},

    "TC_C_T2_TO_T1_OU33": {"OrgUnitCode": "33", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_C_T2_TO_T2_OU44": {"OrgUnitCode": "44", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_C_T2_TO_T3_OU55": {"OrgUnitCode": "55", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_C_T2_TO_T4_OU66": {"OrgUnitCode": "66", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T2", "country_of_origin": "T2"},

    "TC_C_T3_TO_T1_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_C_T3_TO_T2_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_C_T3_TO_T3_OU33": {"OrgUnitCode": "33", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_C_T3_TO_T4_OU44": {"OrgUnitCode": "44", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T3", "country_of_origin": "T3"},

    "TC_C_T4_TO_T1_OU55": {"OrgUnitCode": "55", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T4", "country_of_origin": "T4"},
    "TC_C_T4_TO_T2_OU66": {"OrgUnitCode": "66", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T4", "country_of_origin": "T4"},
    "TC_C_T4_TO_T3_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T4", "country_of_origin": "T4"},
    "TC_C_T4_TO_T4_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T4", "country_of_origin": "T4"},
}


TEST_CASES_POST = {
    # =========================
    # PERSONAL ("P") — 16 cases
    # =========================
    "TC_P_T1_TO_T1_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_P_T1_TO_T2_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_P_T1_TO_T3_OU33": {"OrgUnitCode": "33", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_P_T1_TO_T4_OU44": {"OrgUnitCode": "44", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T4", "country_of_origin": "T4"},

    "TC_P_T2_TO_T1_OU55": {"OrgUnitCode": "55", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_P_T2_TO_T2_OU66": {"OrgUnitCode": "66", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_P_T2_TO_T3_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_P_T2_TO_T4_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T4", "country_of_origin": "T4"},

    "TC_P_T3_TO_T1_OU33": {"OrgUnitCode": "33", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_P_T3_TO_T2_OU44": {"OrgUnitCode": "44", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_P_T3_TO_T3_OU55": {"OrgUnitCode": "55", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_P_T3_TO_T4_OU66": {"OrgUnitCode": "66", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T4", "country_of_origin": "T4"},

    "TC_P_T4_TO_T1_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_P_T4_TO_T2_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_P_T4_TO_T3_OU33": {"OrgUnitCode": "33", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_P_T4_TO_T4_OU44": {"OrgUnitCode": "44", "CUSTOMER_CATEGORY_CODE": "P", "incorporation_country_code": "T4", "country_of_origin": "T4"},

    # ==========================
    # CORPORATE ("C") — 16 cases
    # ==========================
    "TC_C_T1_TO_T1_OU55": {"OrgUnitCode": "55", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_C_T1_TO_T2_OU66": {"OrgUnitCode": "66", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_C_T1_TO_T3_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_C_T1_TO_T4_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T4", "country_of_origin": "T4"},

    "TC_C_T2_TO_T1_OU33": {"OrgUnitCode": "33", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_C_T2_TO_T2_OU44": {"OrgUnitCode": "44", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_C_T2_TO_T3_OU55": {"OrgUnitCode": "55", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_C_T2_TO_T4_OU66": {"OrgUnitCode": "66", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T4", "country_of_origin": "T4"},

    "TC_C_T3_TO_T1_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_C_T3_TO_T2_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_C_T3_TO_T3_OU33": {"OrgUnitCode": "33", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_C_T3_TO_T4_OU44": {"OrgUnitCode": "44", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T4", "country_of_origin": "T4"},

    "TC_C_T4_TO_T1_OU55": {"OrgUnitCode": "55", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T1", "country_of_origin": "T1"},
    "TC_C_T4_TO_T2_OU66": {"OrgUnitCode": "66", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T2", "country_of_origin": "T2"},
    "TC_C_T4_TO_T3_OU11": {"OrgUnitCode": "11", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T3", "country_of_origin": "T3"},
    "TC_C_T4_TO_T4_OU22": {"OrgUnitCode": "22", "CUSTOMER_CATEGORY_CODE": "C", "incorporation_country_code": "T4", "country_of_origin": "T4"},
}

def deterministic_id(test_key: str, length: int = 26) -> str:
    h = hashlib.sha1(test_key.encode("utf-8")).hexdigest().upper()
    return h[:length]


def ensure_nl(s: str) -> str:
    return s if s.endswith("\n") else s + "\n"


def dump_row(feed_type: str, base_row: str, stable_id: str, updates: dict) -> str:
    bf = BF(feed_type=feed_type)
    bf.read_data(base_row)

    # stable identity so PRE and POST refer to same customer
    bf.edit_field_by_name("CustomerSourceUniqueId", stable_id)
    bf.edit_field_by_name("CustomerSourceRefId", stable_id)

    # apply plain updates
    for field_name, value in updates.items():
        bf.edit_field_by_name(field_name, value)

    return bf.dump_data()


def generate_files(pre: dict, post: dict, out_dir: str = "./out"):
    out_path = Path(out_dir)
    out_path.mkdir(parents=True, exist_ok=True)

    pre_file = out_path / "CUSTOMERS_YYYYMMDD_PRE.txt"
    post_file = out_path / "CUSTOMERS_YYYYMMDD_POST.txt"
    map_file = out_path / "CUSTOMERS_YYYYMMDD_MAP.json"

    mapping = {
        "date": "YYYYMMDD",
        "idField": "CustomerSourceUniqueId",
        "cases": {}
    }

    # sanity: keys must match
    pre_keys = set(pre.keys())
    post_keys = set(post.keys())
    if pre_keys != post_keys:
        missing_in_post = sorted(pre_keys - post_keys)
        missing_in_pre = sorted(post_keys - pre_keys)
        raise ValueError(
            "PRE/POST keys mismatch. "
            f"Missing in POST: {missing_in_post[:10]} "
            f"Missing in PRE: {missing_in_pre[:10]}"
        )

    with open(pre_file, "w", encoding="utf-8") as f_pre, open(post_file, "w", encoding="utf-8") as f_post:
        for test_key in sorted(pre_keys):
            stable = deterministic_id(test_key, 26)

            pre_updates = pre[test_key]
            post_updates = post[test_key]

            # Log FIRST (as requested)
            print(f"[PRE ] {test_key} -> CustomerSourceUniqueId={stable} "
                  f"OrgUnit={pre_updates.get('OrgUnitCode')} "
                  f"Category={pre_updates.get('CUSTOMER_CATEGORY_CODE')} "
                  f"inc={pre_updates.get('incorporation_country_code')} "
                  f"coo={pre_updates.get('country_of_origin')}")
            print(f"[POST] {test_key} -> CustomerSourceUniqueId={stable} "
                  f"OrgUnit={post_updates.get('OrgUnitCode')} "
                  f"Category={post_updates.get('CUSTOMER_CATEGORY_CODE')} "
                  f"inc={post_updates.get('incorporation_country_code')} "
                  f"coo={post_updates.get('country_of_origin')}")

            # Dump rows
            pre_row = dump_row("CUSTOMERS", BASE_BATCH_ROW, stable, pre_updates)
            post_row = dump_row("CUSTOMERS", BASE_BATCH_ROW, stable, post_updates)

            f_pre.write(ensure_nl(pre_row))
            f_post.write(ensure_nl(post_row))

            # Mapping entry used by runtime / step defs
            mapping["cases"][test_key] = {
                "customerId": stable,
                "pre": pre_updates,
                "post": post_updates
            }

    with open(map_file, "w", encoding="utf-8") as f_map:
        json.dump(mapping, f_map, indent=2)

    print(f"\nWrote:\n - {pre_file}\n - {post_file}\n - {map_file}")


if __name__ == "__main__":
    generate_files(TEST_CASES_PRE, TEST_CASES_POST, out_dir="./out")
