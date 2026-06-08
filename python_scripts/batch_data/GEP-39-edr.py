"""
Generate EDR feed files for ISPREYLGEP-39 using deterministic customer/mandate IDs.

Outputs:
- ./out/EDR_YYYYMMDD_GEP39.txt
- ./out/EDR_YYYYMMDD_GEP39_MAP.json
"""

from pathlib import Path
import json

OUT_DIR = Path(__file__).resolve().parent / "out"

IDS = {
    "CP1": "G39_CP_P_11_CCS_6B1123",
    "CP2": "G39_CP_C_44_KYC_00C42A",
    "CP3": "G39_CP_P_22_BOTH_8B4093",
    "CP4": "G39_CP_C_55_KYCN_02191A",
    "CP5": "G39_CP_P_33_NOLINK_D7058C",
    "CP6": "G39_CP_C_66_BADMID_453598",
    "M1": "G39_M_C_11_M1_E5052E",
    "M2": "G39_M_C_11_M2_A14A1E",
    "M3": "G39_M_C_11_M3_1F1A95",
    "M4": "G39_M_C_44_M4_F0DF7B",
    "M5": "G39_M_C_55_M5_9FCD7A",
}


def row(customer_id: str, orgunit: str, ccs: str = "", kyc: str = "") -> str:
    return f"{customer_id}|{orgunit}|{ccs}|{kyc}"


CORE_CASES = [
    {
        "id": "E01_CCS_CP1",
        "description": "CP1 CCS +M1 -M2",
        "row": row(IDS["CP1"], "11", f"+ {IDS['M1']} ; - {IDS['M2']}", ""),
    },
    {
        "id": "E02_KYC_CP2",
        "description": "CP2 KYC=Y",
        "row": row(IDS["CP2"], "44", "", "Y"),
    },
    {
        "id": "E03_BOTH_CP3",
        "description": "CP3 CCS +M1 and KYC=Y",
        "row": row(IDS["CP3"], "22", f"+ {IDS['M1']}", "Y"),
    },
    {
        "id": "E04_KYC_NEG_CP4",
        "description": "CP4 KYC=N",
        "row": row(IDS["CP4"], "55", "", "N"),
    },
    {
        "id": "E05_KYC_NOLINK_CP5",
        "description": "CP5 KYC=Y no linked mandate",
        "row": row(IDS["CP5"], "33", "", "Y"),
    },
    {
        "id": "E06_CCS_BADMID_CP6",
        "description": "CP6 CCS invalid mandate",
        "row": row(IDS["CP6"], "66", "+ INVALID_MANDATE", ""),
    },
]

OPEN_ALERT_REPLAY_CASES = [
    {
        "id": "R01_REPLAY_CCS_CP1",
        "description": "Replay CP1 CCS",
        "row": row(IDS["CP1"], "11", f"+ {IDS['M1']} ; - {IDS['M2']}", ""),
    },
    {
        "id": "R02_REPLAY_KYC_CP2",
        "description": "Replay CP2 KYC=Y",
        "row": row(IDS["CP2"], "44", "", "Y"),
    },
    {
        "id": "R03_REPLAY_BOTH_CP3",
        "description": "Replay CP3 CCS+KYC",
        "row": row(IDS["CP3"], "22", f"+ {IDS['M1']}", "Y"),
    },
]

UNIT_PATTERN_CASES = [
    {"id": "U01_EMPTY", "description": "EMPTY", "row": row(IDS["CP1"], "11", "", "")},
    {"id": "U02_PLUS", "description": "+", "row": row(IDS["CP1"], "11", f"+ {IDS['M1']}", "")},
    {"id": "U03_MINUS", "description": "-", "row": row(IDS["CP1"], "11", f"- {IDS['M2']}", "")},
    {
        "id": "U04_PLUS_PLUS",
        "description": "++",
        "row": row(IDS["CP1"], "11", f"+ {IDS['M1']} ; + {IDS['M3']}", ""),
    },
    {
        "id": "U05_PLUS_MINUS",
        "description": "+-",
        "row": row(IDS["CP1"], "11", f"+ {IDS['M1']} ; - {IDS['M2']}", ""),
    },
    {
        "id": "U06_MINUS_MINUS",
        "description": "--",
        "row": row(IDS["CP1"], "11", f"- {IDS['M2']} ; - {IDS['M3']}", ""),
    },
]


def write_rows(path: Path, cases: list[dict]) -> None:
    path.write_text("\n".join(case["row"] for case in cases) + "\n", encoding="utf-8")


def main() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)

    merged_file = OUT_DIR / "EDR_YYYYMMDD_GEP39.txt"
    map_file = OUT_DIR / "EDR_YYYYMMDD_GEP39_MAP.json"

    merged_cases = CORE_CASES + OPEN_ALERT_REPLAY_CASES + UNIT_PATTERN_CASES
    write_rows(merged_file, merged_cases)

    payload = {
        "feature": "ISPREYLGEP-39",
        "files": {
            "merged": merged_file.name,
        },
        "ids": IDS,
        "merged_cases": merged_cases,
        "core_cases": CORE_CASES,
        "open_alert_replay_cases": OPEN_ALERT_REPLAY_CASES,
        "unit_pattern_cases": UNIT_PATTERN_CASES,
    }
    map_file.write_text(json.dumps(payload, indent=2), encoding="utf-8")

    print(f"Merged EDR feed: {merged_file}")
    print(f"Map: {map_file}")


if __name__ == "__main__":
    main()

