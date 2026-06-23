"""
Generate REAL-TIME Kafka envelope/payload files for ISPREYLGEP-35 from the customer map.

Expected input:
  ./out/CUSTOMERS_YYYYMMDD_GEP35_MAP.json

Output:
  ../../testFiles/IFS-RT/CDD/07-35/envelope_HI01.xml
  ../../testFiles/IFS-RT/CDD/07-35/envelope_MH01.xml
  ../../testFiles/IFS-RT/CDD/07-35/envelope_ML01.xml
  ../../testFiles/IFS-RT/CDD/07-35/envelope_LO01.xml
  ../../testFiles/IFS-RT/CDD/07-35/payload_HI01.xml
  ../../testFiles/IFS-RT/CDD/07-35/payload_MH01.xml
  ../../testFiles/IFS-RT/CDD/07-35/payload_ML01.xml
  ../../testFiles/IFS-RT/CDD/07-35/payload_LO01.xml

Notes:
- Prefers dedicated *_RT keys from the map.
- Falls back to existing equivalent keys if *_RT keys are not present.
"""

from pathlib import Path
import json

ENVELOPE_TEMPLATE = """{
  "partition_id": 0,
  "key": {
    "type": "STRING",
    "data": "%identifier%"
  },
  "value": {
    "type": "STRING",
    "data": "%payload%"
  }
}
"""

PAYLOAD_TEMPLATE = (
    "<Message><Id>{message_id}</Id><Type>CDDAAS_XMLObjectGraph</Type>"
    "<Sequence>CDDAAS_ApplicationAdaptationService</Sequence><Data><txn>"
    "<RequestType>OB</RequestType><SourceSystem>OB</SourceSystem><RunTimestamp>20260514090000</RunTimestamp>"
    "<CustomerSourceUniqueId>{customer_id}</CustomerSourceUniqueId>"
    "<OrgUnitCode>{org_unit}</OrgUnitCode>"
    "<CustomerSourceRefId>{customer_id}</CustomerSourceRefId>"
    "<CustomerName>{customer_name}</CustomerName>"
    "<IncorporationCountryCode>{inc_country}</IncorporationCountryCode>"
    "<CountryOfOrigin>{origin_country}</CountryOfOrigin>"
    "<CustomerTypeCode>P</CustomerTypeCode><CustomerStatusCode>{status}</CustomerStatusCode>"
    "<RiskScore>{risk_score}</RiskScore><CustomerCategoryCode>{category}</CustomerCategoryCode>"
    "</txn></Data></Message>"
)

# file suffix -> preferred map key, fallback map key
RT_CASES = {
    "HI01": ("HIGH_ID_RT", "CUSTOMER_EDR_EXISTING_ALERT_ID"),
    "MH01": ("MEDIUM_HIGH_ID_RT", "CUSTOMER_A_ID"),
    "ML01": ("MEDIUM_LOW_ID_RT", "CUSTOMER_IFS_ID"),
    "LO01": ("LOW_ID_RT", "CUSTOMER_LATER_NRD_ID"),
}


def load_map(map_path: Path) -> dict:
    with open(map_path, "r", encoding="utf-8") as fh:
        return json.load(fh)


def case_data(cases: dict, preferred_key: str, fallback_key: str) -> tuple[str, dict]:
    if preferred_key in cases:
        return preferred_key, cases[preferred_key]
    if fallback_key in cases:
        return fallback_key, cases[fallback_key]
    raise KeyError(f"Neither '{preferred_key}' nor '{fallback_key}' exists in customers map.")


def write_files(map_data: dict, target_dir: Path) -> None:
    target_dir.mkdir(parents=True, exist_ok=True)
    cases = map_data.get("cases", {})

    for suffix, (preferred_key, fallback_key) in RT_CASES.items():
        selected_key, selected = case_data(cases, preferred_key, fallback_key)
        customer_id = selected["customerId"]
        pre = selected["pre"]

        envelope_path = target_dir / f"envelope_{suffix}.xml"
        payload_path = target_dir / f"payload_{suffix}.xml"

        envelope_path.write_text(ENVELOPE_TEMPLATE, encoding="utf-8")
        payload_xml = PAYLOAD_TEMPLATE.format(
            message_id=suffix,
            customer_id=customer_id,
            org_unit=pre.get("OrgUnitCode", "11"),
            customer_name=pre.get("CustomerName", f"GEP35_RT_{suffix}"),
            inc_country=pre.get("IncorporationCountryCode", "T1"),
            origin_country=pre.get("CountryOfOrigin", "T1"),
            status=pre.get("CustomerStatusCode", "ACTIVE"),
            risk_score=pre.get("RiskScore", "1000"),
            category=pre.get("CustomerCategoryCode", "RETAIL"),
        )
        payload_path.write_text(payload_xml, encoding="utf-8")

        print(
            f"Prepared {payload_path.name} using map key '{selected_key}' "
            f"with customerId={customer_id}"
        )


def main() -> None:
    script_dir = Path(__file__).resolve().parent
    map_path = script_dir / "out" / "CUSTOMERS_YYYYMMDD_GEP35_MAP.json"
    target_dir = script_dir.parent.parent / "testFiles" / "IFS-RT" / "CDD" / "07-35"

    data = load_map(map_path)
    write_files(data, target_dir)
    print(f"\nWrote realtime message files to: {target_dir}")


if __name__ == "__main__":
    main()


