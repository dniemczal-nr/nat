"""
Generate CUSTOMERS batch files for ISPREYLGEP-69 – Fingerprint field coverage.

PURPOSE
-------
Verify that a change to each fingerprint field triggers a new fingerprint value and
new fingerprint timestamp, while a change to non-fingerprint fields does not.

FINGERPRINT FIELDS (as requested) → filespec field name / note
--------------------------------------------------------------
  CustomerTypeCode           → CustomerTypeCode        (field 40)
  CustomerName               → CustomerName            (field 10)
  NNMitigationAFC            → NegativeNewsMitigation  (field 117)  ⚠ no AFC-specific variant in feed; best available match
  BusinessRelations          → BusinessRelations       (field 120)
  ClassOfBeneficiaries       → ClassOfBeneficiaries    (field 121)
  CountryOfOperation         → CountriesOfOperation    (field 114)  ⚠ feed name differs (plural)
  PepFlagIngested            → PepFlag                 (field 70)   ⚠ "Ingested" = taken directly from batch feed
  RcaFlagIngested            → PepRelatedFlag          (field 87)   ⚠ "Ingested" = taken directly from batch feed
  RelationshipNature         → RelationshipNature      (field 122)
  RelationshipScope          → RelationshipScope       (field 123)
  CountriesTradedWith        → CountriesTradedWith     (field 111)
  SourceOfFunds              → SourceOfFunds           (field 60)
  SourceOfWealth             → SourceOfWealth          (field 113)
  MarketSensitiveInformation → MarketSensitiveInformation (field 124)
  SAR                        → Sar                     (field 125)
  NoSafeDepositBoxes         → NoSafeDepositBoxes      (field 126)
  IncorporationCountryCode   → IncorporationCountryCode (field 15)
  CountryOfOrigin            → CountryOfOrigin         (field 27)
  Occupation                 → Occupation              (field 36)
  PublicFundsFO              → PublicFundsFo           (field 195)
  PublicFundsAFC             → PublicFunds             (field 127)  ⚠ no AFC-specific variant in feed; PublicFundsFo(195) is the FO variant
  BusinessClassificationCode → BusinessClassificationCode (field 101)
  NationalityCode            → NationalityCode         (field 28)
  CountryOfResidence         → CountryOfResidence      (field 26)
  CriminalLegalProceedingFO  → CriminalLegalProceedingFO (field 128)
  BearerShare                → BearerShare             (field 130)
  ArmamentsFlag              → ArmamentsFlag           (field 131)
  ComplexStructure           → ComplexStructure        (field 61)
  ComplexStructureAFC        → ComplexStructureAfc     (field 196)
  FaceToFaceFlag             → FaceToFaceFlag          (field 55)
  CompanyForm                → CompanyForm             (field 12)
  Opco                       → OpcoFo (field 132) + OpcoAfc (field 133)  ⚠ split into two feed fields

FIELDS REQUIRING FURTHER INVESTIGATION
--------------------------------------
  The fields below are present in the feed but the mapping is an approximation.
  Please confirm before using these test-cases in regression:
    - NNMitigationAFC   : only NegativeNewsMitigation (field 117) exists; no separate AFC variant
    - PepFlagIngested   : mapped to PepFlag (field 70) — verify "Ingested" semantics
    - RcaFlagIngested   : mapped to PepRelatedFlag (field 87) — verify "Ingested" semantics
    - PublicFundsAFC    : mapped to PublicFunds (field 127) — confirm this is the AFC variant
    - Opco              : split into OpcoFo (132) + OpcoAfc (133) in the feed

TEST STRUCTURE
--------------
  SET_A  — one customer per fingerprint field (32 positive test cases).
           PRE row: fingerprint field has an initial value.
           POST row: same customer, same ids, fingerprint field changed.
           Expected: fingerprint value changes, fingerprint timestamp changes.

  SET_B  — one customer per non-fingerprint field (negative test cases).
           PRE row: exactly one non-fingerprint field has an initial value.
           POST row: same customer, same ids, that non-fingerprint field changed.
           Expected: fingerprint value does NOT change, fingerprint timestamp does NOT change.

  SET_C  — one bulk negative customer.
           PRE/POST differ on multiple non-fingerprint fields only.
           Expected: fingerprint value does NOT change, fingerprint timestamp does NOT change.

OUTPUT
------
  ./out/CUSTOMERS_YYYYMMDD_GEP69_PRE.txt
  ./out/CUSTOMERS_YYYYMMDD_GEP69_POST.txt
  ./out/CUSTOMERS_YYYYMMDD_GEP69_MAP.json
"""

from pathlib import Path
import hashlib
import json
import re

from BatchFeed import BatchFeed as BF


BASE_BATCH_ROW = "20200531000000|PB1_TC_REYL_01|11|PB1_TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y"

FILESPEC_PATH = Path(__file__).resolve().parent / "filespecs" / "filespec_CUSTOMERS.json"
BULK_NEGATIVE_CASE_KEY = "NON_FP_CHANGE_BULK"
NEGATIVE_EXCLUDED_FIELDS = {
    "RunTimestamp",
    "CustomerSourceUniqueId",
    "CustomerSourceRefId",
    "OrgUnitCode",
}


FINGERPRINT_FIELD_CASES = [
    {
        "key": "FP_CUSTOMER_TYPE_CODE",
        "label": "CustomerTypeCode",
        "fp_field": "CustomerTypeCode",
        "note": "Direct feed field (field 40). PRE=P (Personal), POST=C (Corporate).",
        "pre_value": "P",
        "post_value": "C",
    },
    {
        "key": "FP_CUSTOMER_NAME",
        "label": "CustomerName",
        "fp_field": "CustomerName",
        "note": "Direct feed field (field 10).",
        "pre_value": "GEP69_NAME_PRE",
        "post_value": "GEP69_NAME_POST",
    },
    {
        "key": "FP_NN_MITIGATION_AFC",
        "label": "NNMitigationAFC",
        "fp_field": "NegativeNewsMitigation",
        "note": "⚠ Mapped to NegativeNewsMitigation (field 117). No AFC-specific variant in feed — confirm mapping.",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_BUSINESS_RELATIONS",
        "label": "BusinessRelations",
        "fp_field": "BusinessRelations",
        "note": "Direct feed field (field 120).",
        "pre_value": "GEP69_BR_PRE",
        "post_value": "GEP69_BR_POST",
    },
    {
        "key": "FP_CLASS_OF_BENEFICIARIES",
        "label": "ClassOfBeneficiaries",
        "fp_field": "ClassOfBeneficiaries",
        "note": "Direct feed field (field 121).",
        "pre_value": "GEP69_COB_PRE",
        "post_value": "GEP69_COB_POST",
    },
    {
        "key": "FP_COUNTRY_OF_OPERATION",
        "label": "CountryOfOperation",
        "fp_field": "CountriesOfOperation",
        "note": "⚠ Mapped to CountriesOfOperation (field 114). Feed uses plural name — confirm mapping.",
        "pre_value": "DE",
        "post_value": "CH",
    },
    {
        "key": "FP_PEP_FLAG_INGESTED",
        "label": "PepFlagIngested",
        "fp_field": "PepFlag",
        "note": "⚠ Mapped to PepFlag (field 70). 'Ingested' = raw value from batch feed — confirm semantics.",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_RCA_FLAG_INGESTED",
        "label": "RcaFlagIngested",
        "fp_field": "PepRelatedFlag",
        "note": "⚠ Mapped to PepRelatedFlag (field 87). 'Ingested' = raw value from batch feed — confirm semantics.",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_RELATIONSHIP_NATURE",
        "label": "RelationshipNature",
        "fp_field": "RelationshipNature",
        "note": "Direct feed field (field 122).",
        "pre_value": "GEP69_RN_PRE",
        "post_value": "GEP69_RN_POST",
    },
    {
        "key": "FP_RELATIONSHIP_SCOPE",
        "label": "RelationshipScope",
        "fp_field": "RelationshipScope",
        "note": "Direct feed field (field 123).",
        "pre_value": "GEP69_RS_PRE",
        "post_value": "GEP69_RS_POST",
    },
    {
        "key": "FP_COUNTRIES_TRADED_WITH",
        "label": "CountriesTradedWith",
        "fp_field": "CountriesTradedWith",
        "note": "Direct feed field (field 111).",
        "pre_value": "DE",
        "post_value": "CH",
    },
    {
        "key": "FP_SOURCE_OF_FUNDS",
        "label": "SourceOfFunds",
        "fp_field": "SourceOfFunds",
        "note": "Direct feed field (field 60).",
        "pre_value": "GEP69_SOF_PRE",
        "post_value": "GEP69_SOF_POST",
    },
    {
        "key": "FP_SOURCE_OF_WEALTH",
        "label": "SourceOfWealth",
        "fp_field": "SourceOfWealth",
        "note": "Direct feed field (field 113).",
        "pre_value": "GEP69_SOW_PRE",
        "post_value": "GEP69_SOW_POST",
    },
    {
        "key": "FP_MARKET_SENSITIVE_INFO",
        "label": "MarketSensitiveInformation",
        "fp_field": "MarketSensitiveInformation",
        "note": "Direct feed field (field 124).",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_SAR",
        "label": "SAR",
        "fp_field": "Sar",
        "note": "Direct feed field (field 125). Feed field name is 'Sar'.",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_NO_SAFE_DEPOSIT_BOXES",
        "label": "NoSafeDepositBoxes",
        "fp_field": "NoSafeDepositBoxes",
        "note": "Direct feed field (field 126).",
        "pre_value": "1",
        "post_value": "2",
    },
    {
        "key": "FP_INCORPORATION_COUNTRY",
        "label": "IncorporationCountryCode",
        "fp_field": "IncorporationCountryCode",
        "note": "Direct feed field (field 15).",
        "pre_value": "DE",
        "post_value": "CH",
    },
    {
        "key": "FP_COUNTRY_OF_ORIGIN",
        "label": "CountryOfOrigin",
        "fp_field": "CountryOfOrigin",
        "note": "Direct feed field (field 27).",
        "pre_value": "DE",
        "post_value": "CH",
    },
    {
        "key": "FP_OCCUPATION",
        "label": "Occupation",
        "fp_field": "Occupation",
        "note": "Direct feed field (field 36).",
        "pre_value": "GEP69_OCC_PRE",
        "post_value": "GEP69_OCC_POST",
    },
    {
        "key": "FP_PUBLIC_FUNDS_FO",
        "label": "PublicFundsFO",
        "fp_field": "PublicFundsFo",
        "note": "Direct feed field (field 195). Feed field name is 'PublicFundsFo'.",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_PUBLIC_FUNDS_AFC",
        "label": "PublicFundsAFC",
        "fp_field": "PublicFunds",
        "note": "⚠ Mapped to PublicFunds (field 127). No AFC-specific variant in feed — confirm this is the AFC field.",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_BUSINESS_CLASSIFICATION",
        "label": "BusinessClassificationCode",
        "fp_field": "BusinessClassificationCode",
        "note": "Direct feed field (field 101).",
        "pre_value": "GEP69_BCC_PRE",
        "post_value": "GEP69_BCC_POST",
    },
    {
        "key": "FP_NATIONALITY_CODE",
        "label": "NationalityCode",
        "fp_field": "NationalityCode",
        "note": "Direct feed field (field 28).",
        "pre_value": "DE",
        "post_value": "CH",
    },
    {
        "key": "FP_COUNTRY_OF_RESIDENCE",
        "label": "CountryOfResidence",
        "fp_field": "CountryOfResidence",
        "note": "Direct feed field (field 26).",
        "pre_value": "DE",
        "post_value": "CH",
    },
    {
        "key": "FP_CRIMINAL_LEGAL_PROCEEDING_FO",
        "label": "CriminalLegalProceedingFO",
        "fp_field": "CriminalLegalProceedingFO",
        "note": "Direct feed field (field 128).",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_BEARER_SHARE",
        "label": "BearerShare",
        "fp_field": "BearerShare",
        "note": "Direct feed field (field 130).",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_ARMAMENTS_FLAG",
        "label": "ArmamentsFlag",
        "fp_field": "ArmamentsFlag",
        "note": "Direct feed field (field 131).",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_COMPLEX_STRUCTURE",
        "label": "ComplexStructure",
        "fp_field": "ComplexStructure",
        "note": "Direct feed field (field 61).",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_COMPLEX_STRUCTURE_AFC",
        "label": "ComplexStructureAFC",
        "fp_field": "ComplexStructureAfc",
        "note": "Direct feed field (field 196). Feed field name is 'ComplexStructureAfc'.",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_FACE_TO_FACE_FLAG",
        "label": "FaceToFaceFlag",
        "fp_field": "FaceToFaceFlag",
        "note": "Direct feed field (field 55).",
        "pre_value": "Y",
        "post_value": "N",
    },
    {
        "key": "FP_COMPANY_FORM",
        "label": "CompanyForm",
        "fp_field": "CompanyForm",
        "note": "Direct feed field (field 12).",
        "pre_value": "GEP69_CF_PRE",
        "post_value": "GEP69_CF_POST",
    },
    {
        "key": "FP_OPCO",
        "label": "Opco",
        "fp_field": "OpcoFo",
        "fp_field_alt": "OpcoAfc",
        "note": "⚠ 'Opco' maps to OpcoFo (field 132) AND OpcoAfc (field 133). Both updated together.",
        "pre_value": "OPCO_PRE",
        "post_value": "OPCO_POST",
        "pre_value_alt": "OPCO_AFC_PRE",
        "post_value_alt": "OPCO_AFC_POST",
    },
]


def deterministic_id(test_key: str, length: int = 26) -> str:
    h = hashlib.sha1(f"GEP69_{test_key}".encode("utf-8")).hexdigest().upper()
    return h[:length]


def ensure_nl(s: str) -> str:
    return s if s.endswith("\n") else s + "\n"


def build_row(stable_id: str, updates: dict) -> str:
    bf = BF(feed_type="CUSTOMERS")
    bf.read_data(BASE_BATCH_ROW)
    bf.edit_field_by_name("CustomerSourceUniqueId", stable_id)
    bf.edit_field_by_name("CustomerSourceRefId", stable_id)
    for field_name, value in updates.items():
        bf.edit_field_by_name(field_name, value)
    return bf.dump_data()


def load_customer_fields():
    with open(FILESPEC_PATH, "r", encoding="utf-8") as f_spec:
        filespec = json.load(f_spec)
    return [field_name for _, field_name in sorted(filespec.items(), key=lambda item: int(item[0]))]


def build_fingerprint_feed_fields():
    fields = set()
    for case in FINGERPRINT_FIELD_CASES:
        fields.add(case["fp_field"])
        if "fp_field_alt" in case:
            fields.add(case["fp_field_alt"])
    return fields


def case_key_from_field(field_name: str) -> str:
    normalized = re.sub(r"(?<!^)(?=[A-Z])", "_", field_name).upper()
    return f"NEG_{normalized}"


def sample_values_for_field(field_name: str):
    lower = field_name.lower()

    special_values = {
        "GenderCode": ("M", "F"),
        "MaritalStatus": ("SINGLE", "MARRIED"),
        "CustomerStatusCode": ("ACTIVE", "INACTIVE"),
        "CustomerCategoryCode": ("RETAIL", "PRIVATE"),
        "EmployeeNumber": ("11", "22"),
        "RiskScore": ("1000", "5000"),
    }
    if field_name in special_values:
        return special_values[field_name]

    if field_name in {
        "AddressValidFrom", "AddressValidTo", "EmailValidFrom", "EmailValidTo", "PhoneValidFrom", "PhoneValidTo",
    }:
        return "20200101000000", "20210101000000"

    if "date" in lower:
        return "20200101", "20210101"

    if "timestamp" in lower:
        return "20200101000000", "20210101000000"

    if "email" in lower:
        return "gep69.pre@example.com", "gep69.post@example.com"

    if "country" in lower or "nationality" in lower or "jurisdiction" in lower:
        return "DE", "CH"

    if "phone" in lower:
        if "extension" in lower:
            return "10", "20"
        return "111111111", "222222222"

    if "flag" in lower or field_name in {
        "NegativeNews", "NegativeNewsMitigation", "CriminalLegalProceedingAFC", "TaxComplianceDocProvided", "UsCitizen", "IsBank",
    }:
        return "Y", "N"

    if any(token in lower for token in (
        "amount", "volume", "number", "score", "age", "aum", "turnover", "duration", "total", "income", "value", "deposit", "mandates"
    )):
        return "100", "200"

    if lower.endswith(("code", "type", "status", "system", "level")):
        prefix = re.sub(r"[^A-Z]", "", field_name.upper())[:8] or "VAL"
        return f"{prefix}_A", f"{prefix}_B"

    return f"GEP69_{field_name[:16]}_PRE", f"GEP69_{field_name[:16]}_POST"


def build_negative_field_cases():
    fingerprint_feed_fields = build_fingerprint_feed_fields()
    cases = []

    for field_name in load_customer_fields():
        if field_name in fingerprint_feed_fields or field_name in NEGATIVE_EXCLUDED_FIELDS:
            continue

        pre_value, post_value = sample_values_for_field(field_name)
        cases.append(
            {
                "key": case_key_from_field(field_name),
                "label": field_name,
                "field": field_name,
                "note": "Negative case: field changes, fingerprint and timestamp must stay unchanged.",
                "pre_value": pre_value,
                "post_value": post_value,
                "expectFingerprintChange": False,
            }
        )

    return cases


def build_test_dicts():
    pre = {}
    post = {}
    case_meta = {}

    for case in FINGERPRINT_FIELD_CASES:
        key = case["key"]
        pre_updates = {case["fp_field"]: case["pre_value"]}
        post_updates = {case["fp_field"]: case["post_value"]}

        if "fp_field_alt" in case:
            pre_updates[case["fp_field_alt"]] = case["pre_value_alt"]
            post_updates[case["fp_field_alt"]] = case["post_value_alt"]

        pre[key] = pre_updates
        post[key] = post_updates
        case_meta[key] = dict(case)
        case_meta[key]["expectFingerprintChange"] = True

    negative_cases = build_negative_field_cases()
    for case in negative_cases:
        key = case["key"]
        pre[key] = {case["field"]: case["pre_value"]}
        post[key] = {case["field"]: case["post_value"]}
        case_meta[key] = case

    pre[BULK_NEGATIVE_CASE_KEY] = {
        "FirstName": "GEP69_NONFP_PRE",
        "LastName": "GEP69_NONFP_PRE",
        "Comments": "GEP69_COMMENT_PRE",
        "CustomerCategoryCode": "RETAIL",
        "CustomerStatusCode": "ACTIVE",
        "RiskScore": "1000",
        "GenderCode": "M",
        "MaritalStatus": "SINGLE",
        "Address": "1 PRE STREET",
        "City": "PRE CITY",
        "PostalCode": "PRE_PC",
        "Email": "pre@gep69.test",
    }
    post[BULK_NEGATIVE_CASE_KEY] = {
        "FirstName": "GEP69_NONFP_POST",
        "LastName": "GEP69_NONFP_POST",
        "Comments": "GEP69_COMMENT_POST",
        "CustomerCategoryCode": "PRIVATE",
        "CustomerStatusCode": "INACTIVE",
        "RiskScore": "5000",
        "GenderCode": "F",
        "MaritalStatus": "MARRIED",
        "Address": "2 POST AVENUE",
        "City": "POST CITY",
        "PostalCode": "POST_PC",
        "Email": "post@gep69.test",
    }
    case_meta[BULK_NEGATIVE_CASE_KEY] = {
        "key": BULK_NEGATIVE_CASE_KEY,
        "label": "NON_FINGERPRINT_FIELDS_BULK",
        "field": "MULTIPLE",
        "note": "Negative bulk case: multiple non-fingerprint fields change together, fingerprint and timestamp must stay unchanged.",
        "expectFingerprintChange": False,
    }

    return pre, post, case_meta, negative_cases


def generate_files(out_dir: str = "./out"):
    out_path = Path(out_dir)
    out_path.mkdir(parents=True, exist_ok=True)

    pre_file = out_path / "CUSTOMERS_YYYYMMDD_GEP69_PRE.txt"
    post_file = out_path / "CUSTOMERS_YYYYMMDD_GEP69_POST.txt"
    map_file = out_path / "CUSTOMERS_YYYYMMDD_GEP69_MAP.json"

    pre_dict, post_dict, case_meta, negative_cases = build_test_dicts()

    pre_keys = set(pre_dict.keys())
    post_keys = set(post_dict.keys())
    if pre_keys != post_keys:
        missing_in_post = sorted(pre_keys - post_keys)
        missing_in_pre = sorted(post_keys - pre_keys)
        raise ValueError(
            "PRE/POST key mismatch. "
            f"Missing in POST: {missing_in_post} "
            f"Missing in PRE: {missing_in_pre}"
        )

    mapping = {
        "date": "YYYYMMDD",
        "feature": "ISPREYLGEP-69",
        "description": "Fingerprint field coverage – PRE/POST batch files",
        "idField": "CustomerSourceUniqueId",
        "negativeExcludedFields": sorted(NEGATIVE_EXCLUDED_FIELDS),
        "fingerprintFieldsNeedingConfirmation": [
            "NNMitigationAFC → NegativeNewsMitigation (field 117): no AFC-specific variant in feed",
            "PepFlagIngested → PepFlag (field 70): confirm 'Ingested' semantics",
            "RcaFlagIngested → PepRelatedFlag (field 87): confirm 'Ingested' semantics",
            "PublicFundsAFC → PublicFunds (field 127): confirm AFC variant mapping",
            "Opco → OpcoFo (field 132) + OpcoAfc (field 133): single logical field split across two feed fields",
        ],
        "cases": {},
    }

    with open(pre_file, "w", encoding="utf-8") as f_pre, open(post_file, "w", encoding="utf-8") as f_post:
        for key in sorted(pre_keys):
            stable = deterministic_id(key)
            pre_updates = pre_dict[key]
            post_updates = post_dict[key]
            meta = case_meta.get(key, {})
            expect_fingerprint_change = meta.get("expectFingerprintChange", key.startswith("FP_"))
            set_label = "SET_A (fingerprint field)" if expect_fingerprint_change else "SET_B/C (non-fingerprint)"

            print(
                f"[{set_label}] {key}\n"
                f"  id      : {stable}\n"
                f"  PRE     : {pre_updates}\n"
                f"  POST    : {post_updates}\n"
                f"  note    : {meta.get('note', '')}"
            )

            pre_row = build_row(stable, pre_updates)
            post_row = build_row(stable, post_updates)

            f_pre.write(ensure_nl(pre_row))
            f_post.write(ensure_nl(post_row))

            mapping["cases"][key] = {
                "customerId": stable,
                "label": meta.get("label", key),
                "feedField": meta.get("fp_field", meta.get("field", "")),
                "feedFieldAlt": meta.get("fp_field_alt", ""),
                "note": meta.get("note", ""),
                "expectFingerprintChange": expect_fingerprint_change,
                "pre": pre_updates,
                "post": post_updates,
            }

    with open(map_file, "w", encoding="utf-8") as f_map:
        f_map.write(json.dumps(mapping, indent=2))

    print(f"\nWrote:\n  {pre_file}\n  {post_file}\n  {map_file}")
    print(f"\nTotal test cases : {len(pre_keys)}")
    print(f"  SET_A (fingerprint field changes)    : {len(FINGERPRINT_FIELD_CASES)}")
    print(f"  SET_B (single-field negative cases)  : {len(negative_cases)}")
    print("  SET_C (bulk non-fingerprint case)    : 1")


if __name__ == "__main__":
    generate_files(out_dir="./out")


