"""Generate CUSTOMERS rows for ISPREYLGEP-41 across all REYL org units.

For each org unit we generate:
- 1 mandate customer (RETAIL, ACTIVE)
- 2 subject customers (RETAIL, ACTIVE)

This avoids creating multiple active alerts on the same mandate across org units.
"""

from BatchFeed import BatchFeed as BF

BASE_BATCH_ROW = "20200531000000|PB1_TC_REYL_01|11|PB1_TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y"

ORG_UNITS = [
    ("11", "Switzerland"),
    ("44", "Dubai"),
    ("22", "HR Swiss"),
    ("55", "HR Dubai"),
    ("33", "Procurement Swiss"),
    ("66", "Procurement Dubai"),
]


def customer_id(role: str, org_code: str) -> str:
    role_prefix = {
        "MANDATE": "M",
        "SUBJECT1": "S1",
        "SUBJECT2": "S2",
    }[role]
    fill = {
        "MANDATE": "A",
        "SUBJECT1": "B",
        "SUBJECT2": "C",
    }[role]
    # 26 chars total
    # examples: G41M11AAAAAAAAAAAAAAAAAAAA, G41S111BBBBBBBBBBBBBBBBBBB
    prefix = f"G41{role_prefix}{org_code}"
    return prefix + (fill * (26 - len(prefix)))


def generate_and_print_test_rows():
    bf = BF(feed_type="CUSTOMERS")

    for org_code, org_name in ORG_UNITS:
        for role in ("MANDATE", "SUBJECT1", "SUBJECT2"):
            identifier = customer_id(role, org_code)
            bf.read_data(BASE_BATCH_ROW)

            bf.edit_field_by_name("CustomerSourceUniqueId", identifier)
            bf.edit_field_by_name("CustomerSourceRefId", identifier)
            bf.edit_field_by_name("OrgUnitCode", org_code)
            bf.edit_field_by_name("CustomerName", f"GEP41_{role}_{org_code}_{org_name}")
            bf.edit_field_by_name("CustomerCategoryCode", "RETAIL")
            bf.edit_field_by_name("CustomerStatusCode", "ACTIVE")

            print(bf.dump_data())


if __name__ == "__main__":
    generate_and_print_test_rows()

