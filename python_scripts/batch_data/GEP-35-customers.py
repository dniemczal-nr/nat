"""
Generate full CUSTOMERS files for ISPREYLGEP-35 (Next Review Date propagation/recalculation).

Pattern intentionally mirrors GEP-32:
- writes PRE and POST full files
- uses deterministic identifiers per placeholder key
- emits a JSON map with generated ids and risk metadata
- optionally generates INITIAL and CHANGED batch files for rescore scenarios

Output:
  ./out/CUSTOMERS_YYYYMMDD_GEP35_PRE.txt
  ./out/CUSTOMERS_YYYYMMDD_GEP35_POST.txt
  ./out/CUSTOMERS_YYYYMMDD_GEP35_MAP.json
  ./out/CUSTOMER_RESCORE_INITIAL_YYYYMMDD.txt (optional, with --rescore flag)
  ./out/CUSTOMER_RESCORE_CHANGED_YYYYMMDD.txt (optional, with --rescore flag)
"""

from pathlib import Path
import hashlib
import json

from BatchFeed import BatchFeed as BF


BASE_BATCH_ROW = "20200531000000|PB1_TC_REYL_01|11|PB1_TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y"


RISK_PROFILES = {
    # Score bands from business rules:
    # Low: -1..1499, Medium-Low: 1499..4999, Medium-High: 4999..54999, High: 54999..999999
    # Representative scores avoid boundary overlap.
    "LOW": {"score": "1000", "review_days": 2555},
    "MEDIUM_LOW": {"score": "3000", "review_days": 1460},
    "MEDIUM_HIGH": {"score": "10000", "review_days": 730},
    "HIGH": {"score": "70000", "review_days": 365},
}

# GEP-32-style test country markers for assigned risk level.
# T1..T4 are synthetic country codes used in tests only.
RISK_TO_TEST_COUNTRY = {
    "LOW": "T1",
    "MEDIUM_LOW": "T2",
    "MEDIUM_HIGH": "T3",
    "HIGH": "T4",
}


def case_updates(org_unit: str, risk_key: str, name_tag: str, category: str = "RETAIL", status: str = "ACTIVE") -> dict:
    profile = RISK_PROFILES[risk_key]
    test_country = RISK_TO_TEST_COUNTRY[risk_key]
    return {
        "OrgUnitCode": org_unit,
        "CustomerCategoryCode": category,
        "CustomerStatusCode": status,
        "RiskScore": profile["score"],
        "IncorporationCountryCode": test_country,
        "CountryOfOrigin": test_country,
        "CustomerName": name_tag,
    }


# PRE dataset aligned to 07_35_NextReviewDate.feature placeholders.
TEST_CASES_PRE = {
    # Empty mandate / own risk
    "MANDATE_NO_LINKS_ID": case_updates("11", "MEDIUM_HIGH", "GEP35_MANDATE_NO_LINKS", "RETAIL"),

    # Conservative soonest-wins propagation
    "MANDATE_PROPAGATION_ID": case_updates("11", "LOW", "GEP35_MANDATE_PROPAGATION", "RETAIL"),
    "CUSTOMER_EARLIER_NRD_ID": case_updates("11", "HIGH", "GEP35_CUSTOMER_EARLIER", "CONNECTED_PARTY"),

    "MANDATE_NO_CHANGE_ID": case_updates("22", "HIGH", "GEP35_MANDATE_NO_CHANGE", "RETAIL"),
    "CUSTOMER_LATER_NRD_ID": case_updates("22", "LOW", "GEP35_CUSTOMER_LATER", "CONNECTED_PARTY"),

    "MANDATE_MULTI_LINKS_ID": case_updates("33", "LOW", "GEP35_MANDATE_MULTI", "RETAIL"),
    "CUSTOMER_A_ID": case_updates("33", "MEDIUM_HIGH", "GEP35_CUSTOMER_A", "CONNECTED_PARTY"),
    "CUSTOMER_B_ID": case_updates("33", "HIGH", "GEP35_CUSTOMER_B", "CONNECTED_PARTY"),
    "CUSTOMER_C_ID": case_updates("33", "MEDIUM_LOW", "GEP35_CUSTOMER_C", "CONNECTED_PARTY"),

    "MANDATE_NON_AML_ID": case_updates("44", "MEDIUM_LOW", "GEP35_MANDATE_NON_AML", "RETAIL"),
    "CUSTOMER_NON_AML_ID": case_updates("44", "HIGH", "GEP35_CUSTOMER_NON_AML", "CONNECTED_PARTY"),

    # No chain propagation
    "MANDATE_SOURCE_ID": case_updates("55", "HIGH", "GEP35_MANDATE_SOURCE", "RETAIL"),
    "MANDATE_TARGET_ID": case_updates("55", "LOW", "GEP35_MANDATE_TARGET", "RETAIL"),

    "CUSTOMER_BASE_ID": case_updates("66", "HIGH", "GEP35_CUSTOMER_BASE", "CONNECTED_PARTY"),
    "MANDATE_HOP1_ID": case_updates("66", "LOW", "GEP35_MANDATE_HOP1", "RETAIL"),
    "MANDATE_HOP2_ID": case_updates("66", "LOW", "GEP35_MANDATE_HOP2", "RETAIL"),

    # Trigger customers (baseline)
    "CUSTOMER_RESCORE_BATCH_ID": case_updates("11", "MEDIUM_LOW", "GEP35_RESCORE_BATCH", "RETAIL"),
    "CUSTOMER_NEED_RESCORE_ID": case_updates("11", "MEDIUM_LOW", "GEP35_NEED_RESCORE", "RETAIL"),
    "CUSTOMER_LINKED_RESCORE_ID": case_updates("11", "MEDIUM_LOW", "GEP35_LINKED_RESCORE", "RETAIL"),
    "CUSTOMER_MANUAL_RESCORE_ID": case_updates("11", "MEDIUM_LOW", "GEP35_MANUAL_RESCORE", "RETAIL"),
    "CUSTOMER_WLM_FLAG_ID": case_updates("22", "MEDIUM_LOW", "GEP35_WLM_FLAG", "RETAIL"),
    "CUSTOMER_RESCORE_ALL_ID": case_updates("22", "MEDIUM_LOW", "GEP35_RESCORE_ALL", "RETAIL"),
    "CUSTOMER_PERIODIC_ID": case_updates("22", "MEDIUM_LOW", "GEP35_PERIODIC", "RETAIL"),
    "CUSTOMER_WLM_SCREEN_ID": case_updates("22", "MEDIUM_LOW", "GEP35_WLM_SCREEN", "RETAIL"),
    "CUSTOMER_SAR_3Y_ID": case_updates("33", "MEDIUM_LOW", "GEP35_SAR_3Y", "RETAIL"),

    "CUSTOMER_EDR_EXISTING_ALERT_ID": case_updates("33", "HIGH", "GEP35_EDR_EXISTING_ALERT", "RETAIL"),
    "CUSTOMER_EDR_NO_ALERT_ID": case_updates("33", "MEDIUM_LOW", "GEP35_EDR_NO_ALERT", "RETAIL"),

    "CUSTOMER_MANUAL_SCORE_ID": case_updates("44", "MEDIUM_LOW", "GEP35_MANUAL_SCORE", "RETAIL"),
    "CUSTOMER_ALERT_CLOSED_ID": case_updates("44", "HIGH", "GEP35_ALERT_CLOSED", "RETAIL"),

    "CUSTOMER_SAR_DATE_ID": case_updates("44", "MEDIUM_LOW", "GEP35_SAR_DATE", "RETAIL"),
    "CUSTOMER_NEG_NEWS_ID": case_updates("55", "MEDIUM_LOW", "GEP35_NEG_NEWS", "RETAIL"),
    "CUSTOMER_COMPLEX_STRUCT_ID": case_updates("55", "MEDIUM_LOW", "GEP35_COMPLEX_STRUCT", "RETAIL"),
    "CUSTOMER_CRIMINAL_ID": case_updates("55", "HIGH", "GEP35_CRIMINAL", "RETAIL"),
    "CUSTOMER_OPCO_ID": case_updates("66", "MEDIUM_LOW", "GEP35_OPCO", "RETAIL"),
    "CUSTOMER_PEP_RCA_ID": case_updates("66", "HIGH", "GEP35_PEP_RCA", "RETAIL"),

    # Explicit change scenarios
    "CUSTOMER_MANUAL_ADJ_ID": case_updates("11", "MEDIUM_LOW", "GEP35_MANUAL_ADJ_PRE", "RETAIL"),
    "MANDATE_ADJ_ID": case_updates("11", "LOW", "GEP35_MANDATE_ADJ", "RETAIL"),

    "CUSTOMER_IFS_ID": case_updates("22", "MEDIUM_LOW", "GEP35_IFS_PRE", "RETAIL"),
    "MANDATE_IFS_ID": case_updates("22", "LOW", "GEP35_MANDATE_IFS", "RETAIL"),

    # Scenario-outline buckets used directly in 07_35_NextReviewDate.feature
    # BATCH
    "HIGH_ID": case_updates("11", "HIGH", "GEP35_BATCH_HIGH", "RETAIL"),
    "MEDIUM_HIGH_ID": case_updates("11", "MEDIUM_HIGH", "GEP35_BATCH_MEDIUM_HIGH", "RETAIL"),
    "MEDIUM_LOW_ID": case_updates("11", "MEDIUM_LOW", "GEP35_BATCH_MEDIUM_LOW", "RETAIL"),
    "LOW_ID": case_updates("11", "LOW", "GEP35_BATCH_LOW", "RETAIL"),

    # REAL-TIME
    "HIGH_ID_RT": case_updates("22", "HIGH", "GEP35_RT_HIGH", "RETAIL"),
    "MEDIUM_HIGH_ID_RT": case_updates("22", "MEDIUM_HIGH", "GEP35_RT_MEDIUM_HIGH", "RETAIL"),
    "MEDIUM_LOW_ID_RT": case_updates("22", "MEDIUM_LOW", "GEP35_RT_MEDIUM_LOW", "RETAIL"),
    "LOW_ID_RT": case_updates("22", "LOW", "GEP35_RT_LOW", "RETAIL"),
}


# POST is mostly same; only include updates that are actually fed by batch.
# Manual adjustment is a UI action and is intentionally NOT represented as a batch POST change.
TEST_CASES_POST = {k: dict(v) for k, v in TEST_CASES_PRE.items()}
TEST_CASES_POST["CUSTOMER_IFS_ID"] = case_updates("22", "HIGH", "GEP35_IFS_POST", "RETAIL")


def deterministic_id(test_key: str, length: int = 26) -> str:
    # Stable id for PRE/POST updates and DB assertions.
    digest = hashlib.sha1(f"GEP35_{test_key}".encode("utf-8")).hexdigest().upper()
    return digest[:length]


def ensure_nl(s: str) -> str:
    return s if s.endswith("\n") else s + "\n"


def dump_row(feed_type: str, base_row: str, stable_id: str, updates: dict) -> str:
    bf = BF(feed_type=feed_type)
    bf.read_data(base_row)

    bf.edit_field_by_name("CustomerSourceUniqueId", stable_id)
    bf.edit_field_by_name("CustomerSourceRefId", stable_id)

    for field_name, value in updates.items():
        bf.edit_field_by_name(field_name, value)

    return bf.dump_data()


def review_days_from_score(score_value: str) -> int:
    score = int(score_value)
    if score <= 1499:
        return 2555
    if score <= 4999:
        return 1460
    if score <= 54999:
        return 730
    return 365


def generate_rescore_files(out_dir: str = "./out"):
    """
    Generate INITIAL and CHANGED batch files for batch rescore scenario.
    Simulates customer data change (name update) that triggers risk rescore.
    
    INITIAL: Customer with LOW risk (T1), name = GEP35_RESCORE_BATCH_INITIAL
    CHANGED: Same customer with LOW risk (T1), name = GEP35_RESCORE_BATCH_CHANGED
    
    Risk level is unchanged (both LOW). Rescore is triggered by the name change alone.
    The system will re-evaluate the customer's risk profile when it detects the name
    has been updated, triggering a full recalculation including NRD.
    """
    out_path = Path(out_dir)
    out_path.mkdir(parents=True, exist_ok=True)

    test_key = "BATCH_RESCORE"
    stable_id = deterministic_id(test_key)

    # INITIAL: LOW risk (T1 country), initial name
    initial_updates = {
        "OrgUnitCode": "11",
        "CustomerCategoryCode": "RETAIL",
        "CustomerStatusCode": "ACTIVE",
        "IncorporationCountryCode": "T1",  # LOW risk
        "CountryOfOrigin": "T1",            # LOW risk
        "CustomerName": "GEP35_RESCORE_BATCH_INITIAL",
    }
    
    # CHANGED: Same LOW risk (T1 country), updated name - triggers rescore
    changed_updates = {
        "OrgUnitCode": "11",
        "CustomerCategoryCode": "RETAIL",
        "CustomerStatusCode": "ACTIVE",
        "IncorporationCountryCode": "T1",  # Same LOW risk (no change)
        "CountryOfOrigin": "T1",            # Same LOW risk (no change)
        "CustomerName": "GEP35_RESCORE_BATCH_CHANGED",
    }

    initial_file = out_path / "CUSTOMER_RESCORE_INITIAL_YYYYMMDD.txt"
    changed_file = out_path / "CUSTOMER_RESCORE_CHANGED_YYYYMMDD.txt"

    initial_row = dump_row("CUSTOMERS", BASE_BATCH_ROW, stable_id, initial_updates)
    changed_row = dump_row("CUSTOMERS", BASE_BATCH_ROW, stable_id, changed_updates)

    with open(initial_file, "w", encoding="utf-8") as f:
        f.write(ensure_nl(initial_row))
    with open(changed_file, "w", encoding="utf-8") as f:
        f.write(ensure_nl(changed_row))

    print(
        f"[RESCORE INITIAL] {test_key} -> CustomerSourceUniqueId={stable_id} "
        f"Name={initial_updates.get('CustomerName')} RiskCountry={initial_updates.get('IncorporationCountryCode')} (LOW)"
    )
    print(
        f"[RESCORE CHANGED] {test_key} -> CustomerSourceUniqueId={stable_id} "
        f"Name={changed_updates.get('CustomerName')} RiskCountry={changed_updates.get('IncorporationCountryCode')} (LOW) - Rescore triggered by name change"
    )
    print(f"\nWrote:\n - {initial_file}\n - {changed_file}")


def generate_files(pre: dict, post: dict, out_dir: str = "./out"):
    out_path = Path(out_dir)
    out_path.mkdir(parents=True, exist_ok=True)

    pre_file = out_path / "CUSTOMERS_YYYYMMDD_GEP35_PRE.txt"
    post_file = out_path / "CUSTOMERS_YYYYMMDD_GEP35_POST.txt"
    map_file = out_path / "CUSTOMERS_YYYYMMDD_GEP35_MAP.json"

    mapping = {
        "date": "YYYYMMDD",
        "feature": "ISPREYLGEP-35",
        "idField": "CustomerSourceUniqueId",
        "cases": {},
    }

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
            stable = deterministic_id(test_key)

            pre_updates = pre[test_key]
            post_updates = post[test_key]

            print(
                f"[PRE ] {test_key} -> CustomerSourceUniqueId={stable} "
                f"OrgUnit={pre_updates.get('OrgUnitCode')} "
                f"Category={pre_updates.get('CustomerCategoryCode')} "
                f"Status={pre_updates.get('CustomerStatusCode')} "
                f"RiskScore={pre_updates.get('RiskScore')}"
            )
            print(
                f"[POST] {test_key} -> CustomerSourceUniqueId={stable} "
                f"OrgUnit={post_updates.get('OrgUnitCode')} "
                f"Category={post_updates.get('CustomerCategoryCode')} "
                f"Status={post_updates.get('CustomerStatusCode')} "
                f"RiskScore={post_updates.get('RiskScore')}"
            )

            pre_row = dump_row("CUSTOMERS", BASE_BATCH_ROW, stable, pre_updates)
            post_row = dump_row("CUSTOMERS", BASE_BATCH_ROW, stable, post_updates)

            f_pre.write(ensure_nl(pre_row))
            f_post.write(ensure_nl(post_row))

            mapping["cases"][test_key] = {
                "customerId": stable,
                "pre": pre_updates,
                "post": post_updates,
                "preReviewPeriodDays": review_days_from_score(pre_updates["RiskScore"]),
                "postReviewPeriodDays": review_days_from_score(post_updates["RiskScore"]),
            }

    with open(map_file, "w", encoding="utf-8") as f_map:
        f_map.write(json.dumps(mapping, indent=2))

    print(f"\nWrote:\n - {pre_file}\n - {post_file}\n - {map_file}")


if __name__ == "__main__":
    import sys
    generate_files(TEST_CASES_PRE, TEST_CASES_POST, out_dir="./out")
    
    # Generate batch rescore files if --rescore flag is provided
    if "--rescore" in sys.argv:
        generate_rescore_files(out_dir="./out")


