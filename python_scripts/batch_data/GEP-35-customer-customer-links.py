"""
Generate full CUSTOMER_CUSTOMER_LINKS files for ISPREYLGEP-35.

Pattern mirrors GEP-32/GEP-35 customer generators:
- writes PRE and POST full files
- uses deterministic customer identifiers aligned with GEP-35-customers.py
- emits a JSON map with generated link payload

Business note:
- INVESTOR is treated as AML-relevant link type.
- DEMENTOR is treated as non-AML-relevant link type.

Output:
  ./out/CUSTOMER_CUSTOMER_LINKS_YYYYMMDD_GEP35_PRE.txt
  ./out/CUSTOMER_CUSTOMER_LINKS_YYYYMMDD_GEP35_POST.txt
  ./out/CUSTOMER_CUSTOMER_LINKS_YYYYMMDD_GEP35_MAP.json
"""

from pathlib import Path
import hashlib
import json

from BatchFeed import BatchFeed as BF


# 1..10 fields from filespec_CUSTOMER_CUSTOMER_LINKS.json
BASE_LINK_ROW = "CUST1_ID|CUST2_ID|INVESTOR|60|N|19000101000000|99991231000000|-1||"


def link_updates(
    customer1_key: str,
    customer2_key: str,
    link_type: str,
    percentage_ownership: str = "60",
    ubo_flag: str = "N",
    from_timestamp: str = "19000101000000",
    to_timestamp: str = "99991231000000",
    parent_source_unique_id: str = "-1",
    parent_link_type: str = "",
    parent_percentage_ownership: str = "",
) -> dict:
    return {
        "customer1Key": customer1_key,
        "customer2Key": customer2_key,
        "LinkType": link_type,
        "PercentageOwnership": percentage_ownership,
        "UltimateBeneficialOwnerFlag": ubo_flag,
        "FromTimestamp": from_timestamp,
        "ToTimestamp": to_timestamp,
        "ParentId": parent_source_unique_id,
        "ParentLinkType": parent_link_type,
        "ParentPercentageOwnership": parent_percentage_ownership,
    }


# PRE links for NRD propagation scenarios.
LINK_CASES_PRE = {
    # Conservative propagation - AML relevant (INVESTOR)
    "L01_EARLIER_TO_MANDATE_PROPAGATION": link_updates(
        "CUSTOMER_EARLIER_NRD_ID", "MANDATE_PROPAGATION_ID", "INVESTOR", "70"
    ),
    "L02_LATER_TO_MANDATE_NO_CHANGE": link_updates(
        "CUSTOMER_LATER_NRD_ID", "MANDATE_NO_CHANGE_ID", "INVESTOR", "65"
    ),
    "L03_MULTI_A_TO_MANDATE": link_updates(
        "CUSTOMER_A_ID", "MANDATE_MULTI_LINKS_ID", "INVESTOR", "25"
    ),
    "L04_MULTI_B_TO_MANDATE": link_updates(
        "CUSTOMER_B_ID", "MANDATE_MULTI_LINKS_ID", "INVESTOR", "40"
    ),
    "L05_MULTI_C_TO_MANDATE": link_updates(
        "CUSTOMER_C_ID", "MANDATE_MULTI_LINKS_ID", "INVESTOR", "15"
    ),

    # Non-AML role - must not propagate
    "L06_NON_AML_TO_MANDATE": link_updates(
        "CUSTOMER_NON_AML_ID", "MANDATE_NON_AML_ID", "DEMENTOR", "80"
    ),

    # No-chain scenarios
    "L07_CUSTOMER_BASE_TO_HOP1": link_updates(
        "CUSTOMER_BASE_ID", "MANDATE_HOP1_ID", "INVESTOR", "60"
    ),
    "L08_MANDATE_SOURCE_TO_TARGET": link_updates(
        "MANDATE_SOURCE_ID", "MANDATE_TARGET_ID", "INVESTOR", "60"
    ),
    "L09_MANDATE_HOP1_TO_HOP2": link_updates(
        "MANDATE_HOP1_ID", "MANDATE_HOP2_ID", "INVESTOR", "60"
    ),

    # Mandate re-evaluation after customer NRD changes
    "L10_MANUAL_ADJ_TO_MANDATE": link_updates(
        "CUSTOMER_MANUAL_ADJ_ID", "MANDATE_ADJ_ID", "INVESTOR", "55"
    ),
    "L11_IFS_TO_MANDATE": link_updates(
        "CUSTOMER_IFS_ID", "MANDATE_IFS_ID", "INVESTOR", "55"
    ),
}


# No structural link changes needed in POST for this feature.
LINK_CASES_POST = {k: dict(v) for k, v in LINK_CASES_PRE.items()}


def deterministic_customer_id(test_key: str, length: int = 26) -> str:
    # Must stay aligned with GEP-35-customers.py
    digest = hashlib.sha1(f"GEP35_{test_key}".encode("utf-8")).hexdigest().upper()
    return digest[:length]


def ensure_nl(s: str) -> str:
    return s if s.endswith("\n") else s + "\n"


def dump_row(base_row: str, updates: dict) -> str:
    bf = BF(feed_type="CUSTOMER_CUSTOMER_LINKS")
    bf.read_data(base_row)

    customer1_id = deterministic_customer_id(updates["customer1Key"])
    customer2_id = deterministic_customer_id(updates["customer2Key"])

    bf.edit_field_by_name("CustomerSourceUniqueId1", customer1_id)
    bf.edit_field_by_name("CustomerSourceUniqueId2", customer2_id)
    bf.edit_field_by_name("LinkType", updates["LinkType"])
    bf.edit_field_by_name("PercentageOwnership", updates["PercentageOwnership"])
    bf.edit_field_by_name("UltimateBeneficialOwnerFlag", updates["UltimateBeneficialOwnerFlag"])
    bf.edit_field_by_name("FromTimestamp", updates["FromTimestamp"])
    bf.edit_field_by_name("ToTimestamp", updates["ToTimestamp"])
    bf.edit_field_by_name("ParentId", updates["ParentId"])
    bf.edit_field_by_name("ParentLinkType", updates["ParentLinkType"])
    bf.edit_field_by_name("ParentPercentageOwnership", updates["ParentPercentageOwnership"])

    return bf.dump_data()


def generate_files(pre: dict, post: dict, out_dir: str = "./out"):
    out_path = Path(out_dir)
    out_path.mkdir(parents=True, exist_ok=True)

    pre_file = out_path / "CUSTOMER_CUSTOMER_LINKS_YYYYMMDD_GEP35_PRE.txt"
    post_file = out_path / "CUSTOMER_CUSTOMER_LINKS_YYYYMMDD_GEP35_POST.txt"
    map_file = out_path / "CUSTOMER_CUSTOMER_LINKS_YYYYMMDD_GEP35_MAP.json"

    mapping = {
        "date": "YYYYMMDD",
        "feature": "ISPREYLGEP-35",
        "amlRelevantLinkTypes": ["INVESTOR"],
        "nonAmlRelevantLinkTypes": ["DEMENTOR"],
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
        for case_key in sorted(pre_keys):
            pre_updates = pre[case_key]
            post_updates = post[case_key]

            pre_row = dump_row(BASE_LINK_ROW, pre_updates)
            post_row = dump_row(BASE_LINK_ROW, post_updates)

            f_pre.write(ensure_nl(pre_row))
            f_post.write(ensure_nl(post_row))

            c1 = deterministic_customer_id(pre_updates["customer1Key"])
            c2 = deterministic_customer_id(pre_updates["customer2Key"])
            print(
                f"[PRE ] {case_key} -> c1={pre_updates['customer1Key']}({c1}) "
                f"c2={pre_updates['customer2Key']}({c2}) "
                f"linkType={pre_updates['LinkType']} ownership={pre_updates['PercentageOwnership']}"
            )
            print(
                f"[POST] {case_key} -> c1={post_updates['customer1Key']}({c1}) "
                f"c2={post_updates['customer2Key']}({c2}) "
                f"linkType={post_updates['LinkType']} ownership={post_updates['PercentageOwnership']}"
            )

            mapping["cases"][case_key] = {
                "pre": {
                    "customer1Key": pre_updates["customer1Key"],
                    "customer1Id": c1,
                    "customer2Key": pre_updates["customer2Key"],
                    "customer2Id": c2,
                    "linkType": pre_updates["LinkType"],
                    "percentageOwnership": pre_updates["PercentageOwnership"],
                    "ultimateBeneficialOwnerFlag": pre_updates["UltimateBeneficialOwnerFlag"],
                    "fromTimestamp": pre_updates["FromTimestamp"],
                    "toTimestamp": pre_updates["ToTimestamp"],
                    "parentId": pre_updates["ParentId"],
                    "parentLinkType": pre_updates["ParentLinkType"],
                    "parentPercentageOwnership": pre_updates["ParentPercentageOwnership"],
                },
                "post": {
                    "customer1Key": post_updates["customer1Key"],
                    "customer1Id": c1,
                    "customer2Key": post_updates["customer2Key"],
                    "customer2Id": c2,
                    "linkType": post_updates["LinkType"],
                    "percentageOwnership": post_updates["PercentageOwnership"],
                    "ultimateBeneficialOwnerFlag": post_updates["UltimateBeneficialOwnerFlag"],
                    "fromTimestamp": post_updates["FromTimestamp"],
                    "toTimestamp": post_updates["ToTimestamp"],
                    "parentId": post_updates["ParentId"],
                    "parentLinkType": post_updates["ParentLinkType"],
                    "parentPercentageOwnership": post_updates["ParentPercentageOwnership"],
                },
            }

    with open(map_file, "w", encoding="utf-8") as f_map:
        f_map.write(json.dumps(mapping, indent=2))

    print(f"\nWrote:\n - {pre_file}\n - {post_file}\n - {map_file}")


if __name__ == "__main__":
    generate_files(LINK_CASES_PRE, LINK_CASES_POST, out_dir="./out")


