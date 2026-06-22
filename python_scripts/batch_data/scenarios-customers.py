"""
Generate CUSTOMERS batch rows for ISPREYLGEP-33 - To Be Reviewed Flag tests.

Scenarios covered (05_33_ToBeReviewedFlag.feature):
  CUSTOMER_NRD_EXPIRY    - Scenario 2: NRD expiry sets TO_BE_REVIEWED_FLAG to 'Y'
  CUSTOMER_ALERT_CLOSURE - Scenario 3: Alert closure sets TO_BE_REVIEWED_FLAG to 'N' (pre-state: Y)
  CUSTOMER_LINKED_TO_MANDATE - Scenario 4: Customer linked to mandate with new alert
  MANDATE_LINKED_CUSTOMER    - Scenario 4: Mandate entity linked to CUSTOMER_LINKED_TO_MANDATE
  CUSTOMER_FINGERPRINT   - Scenario 5: Fingerprinted customer (identified via CustomerName)
  MANDATE_FINGERPRINT    - Scenario 5: Mandate used for CCS role link
  REAL_CUSTOMER          - Scenario 6: Real customer linked to blocked mandate
  MANDATE_BLOCKED        - Scenario 6: Mandate with TO_BE_REVIEWED_FLAG Y (blocks CDD workflow)

Identifiers are deterministic (hash-based) so the same customer can be referenced consistently.
"""

import hashlib
import os
import uuid

from BatchFeed import BatchFeed as BF

# BASE_BATCH_ROW = "20200531000000|TC_REYL_01|11|TC_REYL_01_REF|Mr|Tomasz|Wiesiek|Kowalski|Senior|TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|RETAIL|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|https://group.intesasanpaolo.com/en/,https://www.reyl.com/"

BASE_BATCH_ROW = "20200531000000|TC_REYL_01|11|TC_REYL_01_REF||||||TC_REYL_01_NAME||||||||||||||||FR|FR|FR||||||||||||P|ACTIVE||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||"

# Each key matches the placeholder used in the feature file (without the _ID suffix)
TEST_CASES = {
    # Scenario 7.8.1. Bad News Risk - Personal customer with NegativeNewsMitigation sets to 'Y'
    "CUSTOMER_7.8.1_P1": {
        "description": "Personal customer with NegativeNewsMitigation sets to 'Y' after batch acquisition",
        "contribution": "Bad News Risk:1000",
        "changes": [("NegativeNewsMitigation", "Y")],
    },
    # Scenario 7.8.1. Bad News Risk - Personal customer with NegativeNewsMitigation sets to 'N'
    "CUSTOMER_7.8.1_P2": {
        "description": "Personal customer with NegativeNewsMitigation sets to 'Y' after batch acquisition",
        "contribution": "Bad News Risk:1",
        "changes": [("NegativeNewsMitigation", "N")],
    },
    # Scenario 7.8.1. Bad News Risk - Personal customer with NegativeNewsMitigation sets to None
    "CUSTOMER_7.8.1_P3": {
        "description": "Personal customer with NegativeNewsMitigation sets to None after batch acquisition",
        "contribution": "Bad News Risk:0",
        "changes": [("NegativeNewsMitigation", None)],
    },
    # Scenario 7.8.1. Bad News Risk - Corporate customer with NegativeNewsMitigation sets to 'Y'
    "CUSTOMER_7.8.1_C1": {
        "description": "Corporate customer with NegativeNewsMitigation sets to 'Y' after batch acquisition",
        "contribution": "Bad News Risk:1000",
        "changes": [("NegativeNewsMitigation", "Y")],
    },
    # Scenario 7.8.1. Bad News Risk - Corporate customer with NegativeNewsMitigation sets to 'N'
    "CUSTOMER_7.8.1_C2": {
        "description": "Corporate customer with NegativeNewsMitigation sets to 'Y' after batch acquisition",
        "contribution": "Bad News Risk:1",
        "changes": [("NegativeNewsMitigation", "N")],
    },
    # Scenario 7.8.1. Bad News Risk - Corporate customer with NegativeNewsMitigation sets to None
    "CUSTOMER_7.8.1_C3": {
        "description": "Corporate customer with NegativeNewsMitigation sets to None after batch acquisition",
        "contribution": "Bad News Risk:0",
        "changes": [("NegativeNewsMitigation", None)],
    },
    # 7.8.2. Business relations with main customers and providers Risk - Corporate customer, BusinessRelations=None
    "CUSTOMER_7.8.2_C1": {
        "description": "Corporate customer with BusinessRelations set to None after batch acquisition",
        "contribution": "Business relations with main customers and providers Risk:0",
        "changes": [("BusinessRelations", None)],
    },
    # 7.8.2. Business relations with main customers and providers Risk - Corporate customer, used car dealership
    "CUSTOMER_7.8.2_C2": {
        "description": "Corporate customer with BusinessRelations set to '03' (used car dealership)",
        "contribution": "Business relations with main customers and providers Risk:4",
        "changes": [("BusinessRelations", "03")],
    },
    # 7.8.2. Business relations with main customers and providers Risk - Corporate customer, cryptocurrency exchange & high-value jewelry dealer
    "CUSTOMER_7.8.2_C3": {
        "description": "Corporate customer with BusinessRelations set to '05,02' (cryptocurrency exchange, high-value jewelry dealer)",
        "contribution": "Business relations with main customers and providers Risk:10",  # max(10,7)
        "changes": [("BusinessRelations", "05,02")],
    },
    # 7.8.2. Business relations with main customers and providers Risk - Corporate customer, private security provider
    "CUSTOMER_7.8.2_C4": {
        "description": "Corporate customer with BusinessRelations set to '07' (private security provider)",
        "contribution": "Business relations with main customers and providers Risk:5",
        "changes": [("BusinessRelations", "07")],
    },
    # 7.8.2. Business relations with main customers and providers Risk - Corporate customer, foreign import/export & cash-for-gold store
    "CUSTOMER_7.8.2_C5": {
        "description": "Corporate customer with BusinessRelations set to '08,01' (foreign import/export, cash-for-gold store)",
        "contribution": "Business relations with main customers and providers Risk:8",  # max(8,3)
        "changes": [("BusinessRelations", "08,01")],
    },
    # 7.8.2. Business relations with main customers and providers Risk - Personal customer, None
    "CUSTOMER_7.8.2_P1": {
        "description": "Personal customer with BusinessRelations set to None after batch acquisition",
        "contribution": "Business relations with main customers and providers Risk:0",
        "changes": [("BusinessRelations", None)],
    },
    # 7.8.2. Business relations with main customers and providers Risk - Personal customer, shell company affiliate
    "CUSTOMER_7.8.2_P2": {
        "description": "Personal customer with BusinessRelations set to '09' (shell company affiliate)",
        "contribution": "Business relations with main customers and providers Risk:0",
        "changes": [("BusinessRelations", "09")],
    },
    # 7.8.2. Business relations with main customers and providers Risk - Personal customer, antique art merchant & non-profit organization
    "CUSTOMER_7.8.2_P3": {
        "description": "Personal customer with BusinessRelations set to '06,10' (antique art merchant, non-profit organization)",
        "contribution": "Business relations with main customers and providers Risk:0",
        "changes": [("BusinessRelations", "06,10")],
    },
    # 7.8.2. Business relations with main customers and providers Risk - Personal customer, international money sender
    "CUSTOMER_7.8.2_P4": {
        "description": "Personal customer with BusinessRelations set to '04' (international money sender)",
        "contribution": "Business relations with main customers and providers Risk:0",
        "changes": [("BusinessRelations", "04")],
    },
    # 7.8.2. Business relations with main customers and providers Risk - Personal customer, high-value jewelry dealer & cryptocurrency exchange
    "CUSTOMER_7.8.2_P5": {
        "description": "Personal customer with BusinessRelations set to '02,05' (high-value jewelry dealer, cryptocurrency exchange)",
        "contribution": "Business relations with main customers and providers Risk:0",
        "changes": [("BusinessRelations", "02,05")],
    },
    # 7.8.3. Class of beneficiaries Risk - Corporate customer, None
    "CUSTOMER_7.8.3_C1": {
        "description": "Corporate customer with Classofbeneficiaries set to None",
        "contribution": "Class of beneficiaries Risk:0",
        "changes": [("CLASS_OF_BENEFICIARIES", None)],
    },
    # 7.8.3. Class of beneficiaries Risk - Corporate customer, humanitarian
    "CUSTOMER_7.8.3_C2": {
        "description": "Corporate customer with Classofbeneficiaries set to '02' (humanitarian)",
        "contribution": "Class of beneficiaries Risk:83",
        "changes": [("CLASS_OF_BENEFICIARIES", "02")],
    },
    # 7.8.3. Class of beneficiaries Risk - Corporate customer, cultural
    "CUSTOMER_7.8.3_C3": {
        "description": "Corporate customer with Classofbeneficiaries set to '06' (cultural)",
        "contribution": "Class of beneficiaries Risk:26",
        "changes": [("CLASS_OF_BENEFICIARIES", "06")],
    },
    # 7.8.3. Class of beneficiaries Risk - Corporate customer, healthcare
    "CUSTOMER_7.8.3_C4": {
        "description": "Corporate customer with Classofbeneficiaries set to '04' (healthcare)",
        "contribution": "Class of beneficiaries Risk:69",
        "changes": [("CLASS_OF_BENEFICIARIES", "04")],
    },
    # 7.8.3. Class of beneficiaries Risk - Corporate customer, scientific research
    "CUSTOMER_7.8.3_C5": {
        "description": "Corporate customer with Classofbeneficiaries set to '09' (scientific research)",
        "contribution": "Class of beneficiaries Risk:51",
        "changes": [("CLASS_OF_BENEFICIARIES", "09")],
    },
    # 7.8.3. Class of beneficiaries Risk - Personal customer, None
    "CUSTOMER_7.8.3_P1": {
        "description": "Personal customer with Classofbeneficiaries set to None",
        "contribution": "Class of beneficiaries Risk:0",
        "changes": [("CLASS_OF_BENEFICIARIES", None)],
    },
    # 7.8.3. Class of beneficiaries Risk - Personal customer, educational
    "CUSTOMER_7.8.3_P2": {
        "description": "Personal customer with Classofbeneficiaries set to '03' (educational)",
        "contribution": "Class of beneficiaries Risk:0",
        "changes": [("CLASS_OF_BENEFICIARIES", "03")],
    },
    # 7.8.3. Class of beneficiaries Risk - Personal customer, religious
    "CUSTOMER_7.8.3_P3": {
        "description": "Personal customer with Classofbeneficiaries set to '05' (religious)",
        "contribution": "Class of beneficiaries Risk:0",
        "changes": [("CLASS_OF_BENEFICIARIES", "05")],
    },
    # 7.8.3. Class of beneficiaries Risk - Personal customer, sports
    "CUSTOMER_7.8.3_P4": {
        "description": "Personal customer with Classofbeneficiaries set to '08' (sports)",
        "contribution": "Class of beneficiaries Risk:0",
        "changes": [("CLASS_OF_BENEFICIARIES", "08")],
    },
    # 7.8.3. Class of beneficiaries Risk - Personal customer, community development
    "CUSTOMER_7.8.3_P5": {
        "description": "Personal customer with Classofbeneficiaries set to '10' (community development)",
        "contribution": "Class of beneficiaries Risk:0",
        "changes": [("CLASS_OF_BENEFICIARIES", "10")],
    },
    # 7.8.4. Main place of Business risk - Corporate customer, None
    "CUSTOMER_7.8.4_C1": {
        "description": "Corporate customer with PlaceOfBusiness set to None",
        "contribution": "Main place of Business risk:0",
        "changes": [("PlaceOfBusiness", None)],
    },
    # 7.8.4. Main place of Business risk - Corporate customer, Afghanistan
    "CUSTOMER_7.8.4_C2": {
        "description": "Corporate customer with PlaceOfBusiness set to 'AF' (Afghanistan)",
        "contribution": "Main place of Business risk:123",
        "changes": [("PlaceOfBusiness", "AF")],
    },
    # 7.8.4. Main place of Business risk - Corporate customer, Albania & Armenia
    "CUSTOMER_7.8.4_C3": {
        "description": "Corporate customer with PlaceOfBusiness set to 'AL,AM' (Albania, Armenia)",
        "contribution": "Main place of Business risk:345",  # max(7, 345)
        "changes": [("PlaceOfBusiness", "AL,AM")],
    },
    # 7.8.4. Main place of Business risk - Corporate customer, Antigua & Barbuda and Angola
    "CUSTOMER_7.8.4_C4": {
        "description": "Corporate customer with PlaceOfBusiness set to 'AG,AO' (Antigua and Barbuda, Angola)",
        "contribution": "Main place of Business risk:410",  # max(234, 410)
        "changes": [("PlaceOfBusiness", "AG,AO")],
    },
    # 7.8.4. Main place of Business risk - Corporate customer, UAE
    "CUSTOMER_7.8.4_C5": {
        "description": "Corporate customer with PlaceOfBusiness set to 'AE' (United Arab Emirates)",
        "contribution": "Main place of Business risk:56",
        "changes": [("PlaceOfBusiness", "AE")],
    },
    # 7.8.4. Main place of Business risk - Personal customer, None
    "CUSTOMER_7.8.4_P1": {
        "description": "Personal customer with PlaceOfBusiness set to None",
        "contribution": "Main place of Business risk:0",
        "changes": [("PlaceOfBusiness", None)],
    },
    # 7.8.4. Main place of Business risk - Personal customer, Austria
    "CUSTOMER_7.8.4_P2": {
        "description": "Personal customer with PlaceOfBusiness set to 'AT' (Austria)",
        "contribution": "Main place of Business risk:275",
        "changes": [("PlaceOfBusiness", "AT")],
    },
    # 7.8.4. Main place of Business risk - Personal customer, Australia & Azerbaijan
    "CUSTOMER_7.8.4_P3": {
        "description": "Personal customer with PlaceOfBusiness set to 'AU,AZ' (Australia, Azerbaijan)",
        "contribution": "Main place of Business risk:500",  # max(1, 500)
        "changes": [("PlaceOfBusiness", "AU,AZ")],
    },
    # 7.8.4. Main place of Business risk - Personal customer, Argentina
    "CUSTOMER_7.8.4_P4": {
        "description": "Personal customer with PlaceOfBusiness set to 'AR' (Argentina)",
        "contribution": "Main place of Business risk:88",
        "changes": [("PlaceOfBusiness", "AR")],
    },
    # 7.8.4. Main place of Business risk - Personal customer, UAE & Armenia
    "CUSTOMER_7.8.4_P5": {
        "description": "Personal customer with PlaceOfBusiness set to 'AE,AM' (United Arab Emirates, Armenia)",
        "contribution": "Main place of Business risk:345",  # max(56, 345)
        "changes": [("PlaceOfBusiness", "AE,AM")],
    },
    # 7.8.5. PEP Self Declaration Risk - Corporate customer, None
    "CUSTOMER_7.8.5_C1": {
        "description": "Corporate customer with PepFlagIngested set to None",
        "contribution": "PEP Self Declaration Risk:0",
        "changes": [("PepFlagIngested", None)],
    },
    # 7.8.5. PEP Self Declaration Risk - Corporate customer, PEP
    "CUSTOMER_7.8.5_C2": {
        "description": "Corporate customer with PepFlagIngested set to 'Y' (PEP)",
        "contribution": "PEP Self Declaration Risk:0",
        "changes": [("PepFlagIngested", "Y")],
    },
    # 7.8.5. PEP Self Declaration Risk - Corporate customer, NO PEP
    "CUSTOMER_7.8.5_C3": {
        "description": "Corporate customer with PepFlagIngested set to 'N' (NO PEP)",
        "contribution": "PEP Self Declaration Risk:0",
        "changes": [("PepFlagIngested", "N")],
    },
    # 7.8.5. PEP Self Declaration Risk - Personal customer, None
    "CUSTOMER_7.8.5_P1": {
        "description": "Personal customer with PepFlagIngested set to None",
        "contribution": "PEP Self Declaration Risk:0",
        "changes": [("PepFlagIngested", None)],
    },
    # 7.8.5. PEP Self Declaration Risk - Personal customer, PEP
    "CUSTOMER_7.8.5_P2": {
        "description": "Personal customer with PepFlagIngested set to 'Y' (PEP)",
        "contribution": "PEP Self Declaration Risk:55",
        "changes": [("PepFlagIngested", "Y")],
    },
    # 7.8.5. PEP Self Declaration Risk - Personal customer, NO PEP
    "CUSTOMER_7.8.5_P3": {
        "description": "Personal customer with PepFlagIngested set to 'N' (NO PEP)",
        "contribution": "PEP Self Declaration Risk:1",
        "changes": [("PepFlagIngested", "N")],
    },
    # 7.8.6. Other PEP/RCA Risk - Corporate customer, None
    "CUSTOMER_7.8.6_C1": {
        "description": "Corporate customer with OtherPepRca set to None",
        "contribution": "Other PEP/RCA Risk:0",
        "changes": [("OtherPepRca", None)],
    },
    # 7.8.6. Other PEP/RCA Risk - Corporate customer, Other PEP RCA
    "CUSTOMER_7.8.6_C2": {
        "description": "Corporate customer with OtherPepRca set to 'Y' (Other PEP RCA)",
        "contribution": "Other PEP/RCA Risk:0",
        "changes": [("OtherPepRca", "Y")],
    },
    # 7.8.6. Other PEP/RCA Risk - Corporate customer, Not Other PEP RCA
    "CUSTOMER_7.8.6_C3": {
        "description": "Corporate customer with OtherPepRca set to 'N' (Not Other PEP RCA)",
        "contribution": "Other PEP/RCA Risk:0",
        "changes": [("OtherPepRca", "N")],
    },
    # 7.8.6. Other PEP/RCA Risk - Personal customer, None
    "CUSTOMER_7.8.6_P1": {
        "description": "Personal customer with OtherPepRca set to None",
        "contribution": "Other PEP/RCA Risk:0",
        "changes": [("OtherPepRca", None)],
    },
    # 7.8.6. Other PEP/RCA Risk - Personal customer, Other PEP RCA
    "CUSTOMER_7.8.6_P2": {
        "description": "Personal customer with OtherPepRca set to 'Y' (Other PEP RCA)",
        "contribution": "Other PEP/RCA Risk:100",
        "changes": [("OtherPepRca", "Y")],
    },
    # 7.8.6. Other PEP/RCA Risk - Personal customer, Not Other PEP RCA
    "CUSTOMER_7.8.6_P3": {
        "description": "Personal customer with OtherPepRca set to 'N' (Not Other PEP RCA)",
        "contribution": "Other PEP/RCA Risk:1",
        "changes": [("OtherPepRca", "N")],
    },
    # 7.8.7. RCA Status Risk - Corporate customer, None
    "CUSTOMER_7.8.7_C1": {
        "description": "Corporate customer with RcaFlagIngested set to None",
        "contribution": "RCA Status Risk:0",
        "changes": [("PepRelatedFlag", None)],
    },
    # 7.8.7. RCA Status Risk - Corporate customer, RCA
    "CUSTOMER_7.8.7_C2": {
        "description": "Corporate customer with RcaFlagIngested set to 'Y' (RCA)",
        "contribution": "RCA Status Risk:88",
        "changes": [("PepRelatedFlag", "Y")],
    },
    # 7.8.7. RCA Status Risk - Corporate customer, NO RCA
    "CUSTOMER_7.8.7_C3": {
        "description": "Corporate customer with RcaFlagIngested set to 'N' (NO RCA)",
        "contribution": "RCA Status Risk:1",
        "changes": [("PepRelatedFlag", "N")],
    },
    # 7.8.7. RCA Status Risk - Personal customer, None
    "CUSTOMER_7.8.7_P1": {
        "description": "Personal customer with RcaFlagIngested set to None",
        "contribution": "RCA Status Risk:0",
        "changes": [("PepRelatedFlag", None)],
    },
    # 7.8.7. RCA Status Risk - Personal customer, RCA
    "CUSTOMER_7.8.7_P2": {
        "description": "Personal customer with RcaFlagIngested set to 'Y' (RCA)",
        "contribution": "RCA Status Risk:88",
        "changes": [("PepRelatedFlag", "Y")],
    },
    # 7.8.7. RCA Status Risk - Personal customer, NO RCA
    "CUSTOMER_7.8.7_P3": {
        "description": "Personal customer with RcaFlagIngested set to 'N' (NO RCA)",
        "contribution": "RCA Status Risk:1",
        "changes": [("PepRelatedFlag", "N")],
    },
    # 7.8.8. Relationship Nature  Risk - Corporate customer, None
    "CUSTOMER_7.8.8_C1": {
        "description": "Corporate customer with RelationshipNature set to None",
        "contribution": "Relationship Nature Risk:0",
        "changes": [("RelationshipNature", None)],
    },
    # 7.8.8. Relationship Nature  Risk - Corporate customer, MORTGAGE,LOAN,INSURANCE POLICY (multi-value)
    "CUSTOMER_7.8.8_C2": {
        "description": "Corporate customer with RelationshipNature set to 'MORTGAGE,LOAN,INSURANCE POLICY' (multi-value)",
        "contribution": "Relationship Nature Risk:6",  # max(6,4,2)
        "changes": [("RelationshipNature", "MORTGAGE,LOAN,INSURANCE POLICY")],
    },
    # 7.8.8. Relationship Nature  Risk - Corporate customer, TRUST ACCOUNT,FOREIGN EXCHANGE,BANK ACCOUNT (multi-value)
    "CUSTOMER_7.8.8_C3": {
        "description": "Corporate customer with RelationshipNature set to 'TRUST ACCOUNT,FOREIGN EXCHANGE,BANK ACCOUNT' (multi-value)",
        "contribution": "Relationship Nature Risk:7",  # max(7,5,2)
        "changes": [("RelationshipNature", "TRUST ACCOUNT,FOREIGN EXCHANGE,BANK ACCOUNT")],
    },
    # 7.8.8. Relationship Nature  Risk - Corporate customer, CREDIT CARD (single value)
    "CUSTOMER_7.8.8_C4": {
        "description": "Corporate customer with RelationshipNature set to 'CREDIT CARD' (single value)",
        "contribution": "Relationship Nature Risk:3",
        "changes": [("RelationshipNature", "CREDIT CARD")],
    },
    # 7.8.8. Relationship Nature  Risk - Corporate customer, SAFE DEPOSIT BOX (single value)
    "CUSTOMER_7.8.8_C5": {
        "description": "Corporate customer with RelationshipNature set to 'SAFE DEPOSIT BOX' (single value)",
        "contribution": "Relationship Nature Risk:1",
        "changes": [("RelationshipNature", "SAFE DEPOSIT BOX")],
    },
    # 7.8.8. Relationship Nature  Risk - Personal customer, None
    "CUSTOMER_7.8.8_P1": {
        "description": "Personal customer with RelationshipNature set to None",
        "contribution": "Relationship Nature Risk:0",
        "changes": [("RelationshipNature", None)],
    },
    # 7.8.8. Relationship Nature  Risk - Personal customer, INVESTMENT ACCOUNT,BROKERAGE ACCOUNT,LOAN (multi-value)
    "CUSTOMER_7.8.8_P2": {
        "description": "Personal customer with RelationshipNature set to 'INVESTMENT ACCOUNT,BROKERAGE ACCOUNT,LOAN' (multi-value)",
        "contribution": "Relationship Nature  Risk:5",  # max(5,3,4)
        "changes": [("RelationshipNature", "INVESTMENT ACCOUNT,BROKERAGE ACCOUNT,LOAN")],
    },
    # 7.8.8. Relationship Nature  Risk - Personal customer, MORTGAGE,FOREIGN EXCHANGE,TRUST ACCOUNT (multi-value)
    "CUSTOMER_7.8.8_P3": {
        "description": "Personal customer with RelationshipNature set to 'MORTGAGE,FOREIGN EXCHANGE,TRUST ACCOUNT' (multi-value)",
        "contribution": "Relationship Nature Risk:7",  # max(6,5,7)
        "changes": [("RelationshipNature", "MORTGAGE,FOREIGN EXCHANGE,TRUST ACCOUNT")],
    },
    # 7.8.8. Relationship Nature  Risk - Personal customer, BANK ACCOUNT (single value)
    "CUSTOMER_7.8.8_P4": {
        "description": "Personal customer with RelationshipNature set to 'BANK ACCOUNT' (single value)",
        "contribution": "Relationship Nature Risk:2",
        "changes": [("RelationshipNature", "BANK ACCOUNT")],
    },
    # 7.8.8. Relationship Nature  Risk - Personal customer, INSURANCE POLICY (single value)
    "CUSTOMER_7.8.8_P5": {
        "description": "Personal customer with RelationshipNature set to 'INSURANCE POLICY' (single value)",
        "contribution": "Relationship Nature Risk:2",
        "changes": [("RelationshipNature", "INSURANCE POLICY")],
    },
    "CUSTOMER_7.8.9_C1": {
        "description": "Corporate customer with RelationshipScope set to None",
        "contribution": "Relationship Scope Risk:0",
        "changes": [("RelationshipScope", None)],
    },
    "CUSTOMER_7.8.9_C2": {
        "description": "Corporate customer with RelationshipScope set to 'CORPORATE INVESTMENT,ASSET MANAGEMENT,RETIREMENT PLANNING' (multi-value)",
        "contribution": "Relationship Scope Risk:15",  # max(15,8,7)
        "changes": [("RelationshipScope", "CORPORATE INVESTMENT,ASSET MANAGEMENT,RETIREMENT PLANNING")],
    },
    "CUSTOMER_7.8.9_C3": {
        "description": "Corporate customer with RelationshipScope set to 'INSURANCE COVERAGE,MORTGAGE PURPOSE,ESTATE PLANNING' (multi-value)",
        "contribution": "Relationship Scope Risk:21",  # max(12,21,5)
        "changes": [("RelationshipScope", "INSURANCE COVERAGE,MORTGAGE PURPOSE,ESTATE PLANNING")],
    },
    "CUSTOMER_7.8.9_C4": {
        "description": "Corporate customer with RelationshipScope set to 'EDUCATION FUNDING' (single value)",
        "contribution": "Relationship Scope Risk:4",
        "changes": [("RelationshipScope", "EDUCATION FUNDING")],
    },
    "CUSTOMER_7.8.9_C5": {
        "description": "Corporate customer with RelationshipScope set to 'TAX OPTIMIZATION' (single value)",
        "contribution": "Relationship Scope Risk:19",
        "changes": [("RelationshipScope", "TAX OPTIMIZATION")],
    },
    "CUSTOMER_7.8.9_P1": {
        "description": "Personal customer with RelationshipScope set to None",
        "contribution": "Relationship Scope Risk:0",
        "changes": [("RelationshipScope", None)],
    },
    "CUSTOMER_7.8.9_P2": {
        "description": "Personal customer with RelationshipScope set to 'RETIREMENT PLANNING,SHORT TERM LIQUIDITY,FAMILY/PERSONAL/PROFESSIONAL NEEDS' (multi-value)",
        "contribution": "Relationship Scope Risk:7",  # max(7,6,2)
        "changes": [
            ("RelationshipScope", "RETIREMENT PLANNING,SHORT TERM LIQUIDITY,FAMILY/PERSONAL/PROFESSIONAL NEEDS")],
    },
    "CUSTOMER_7.8.9_P3": {
        "description": "Personal customer with RelationshipScope set to 'ASSET MANAGEMENT,ESTATE PLANNING,INSURANCE COVERAGE' (multi-value)",
        "contribution": "Relationship Scope Risk:12",  # max(8,5,12)
        "changes": [("RelationshipScope", "ASSET MANAGEMENT,ESTATE PLANNING,INSURANCE COVERAGE")],
    },
    "CUSTOMER_7.8.9_P4": {
        "description": "Personal customer with RelationshipScope set to 'EDUCATION FUNDING' (single value)",
        "contribution": "Relationship Scope Risk:4",
        "changes": [("RelationshipScope", "EDUCATION FUNDING")],
    },
    "CUSTOMER_7.8.9_P5": {
        "description": "Personal customer with RelationshipScope set to 'MORTGAGE PURPOSE' (single value)",
        "contribution": "Relationship Scope Risk:21",
        "changes": [("RelationshipScope", "MORTGAGE PURPOSE")],
    },
    # 7.8.10. Relevant Links Risk - Corporate customer, None
    "CUSTOMER_7.8.10_C1": {
        "description": "Corporate customer with RelevantLinks set to None",
        "contribution": "Relevant Links Risk:0",
        "changes": [("RelevantLink", None)],
    },
    # 7.8.10. Relevant Links Risk - Corporate customer, AE,AF,AG (multi-value)
    "CUSTOMER_7.8.10_C2": {
        "description": "Corporate customer with RelevantLinks set to 'AE,AF,AG' (multi-value)",
        "contribution": "Relevant Links Risk:234",  # max(56,123,234)
        "changes": [("RelevantLink", "AE,AF,AG")],
    },
    # 7.8.10. Relevant Links Risk - Corporate customer, AL,AM,AO (multi-value)
    "CUSTOMER_7.8.10_C3": {
        "description": "Corporate customer with RelevantLinks set to 'AL,AM,AO' (multi-value)",
        "contribution": "Relevant Links Risk:410",  # max(7,345,410)
        "changes": [("RelevantLink", "AL,AM,AO")],
    },
    # 7.8.10. Relevant Links Risk - Corporate customer, AR (single value)
    "CUSTOMER_7.8.10_C4": {
        "description": "Corporate customer with RelevantLinks set to 'AR' (single value)",
        "contribution": "Relevant Links Risk:88",
        "changes": [("RelevantLink", "AR")],
    },
    # 7.8.10. Relevant Links Risk - Corporate customer, AT (single value)
    "CUSTOMER_7.8.10_C5": {
        "description": "Corporate customer with RelevantLinks set to 'AT' (single value)",
        "contribution": "Relevant Links Risk:275",
        "changes": [("RelevantLink", "AT")],
    },
    # 7.8.10. Relevant Links Risk - Personal customer, None
    "CUSTOMER_7.8.10_P1": {
        "description": "Personal customer with RelevantLinks set to None",
        "contribution": "Relevant Links Risk:0",
        "changes": [("RelevantLink", None)],
    },
    # 7.8.10. Relevant Links Risk - Personal customer, AU,AZ,AE (multi-value)
    "CUSTOMER_7.8.10_P2": {
        "description": "Personal customer with RelevantLinks set to 'AU,AZ,AE' (multi-value)",
        "contribution": "Relevant Links Risk:500",  # max(1,500,56)
        "changes": [("RelevantLink", "AU,AZ,AE")],
    },
    # 7.8.10. Relevant Links Risk - Personal customer, AF,AM,AO (multi-value)
    "CUSTOMER_7.8.10_P3": {
        "description": "Personal customer with RelevantLinks set to 'AF,AM,AO' (multi-value)",
        "contribution": "Relevant Links Risk:410",  # max(123,345,410)
        "changes": [("RelevantLink", "AF,AM,AO")],
    },
    # 7.8.10. Relevant Links Risk - Personal customer, AG (single value)
    "CUSTOMER_7.8.10_P4": {
        "description": "Personal customer with RelevantLinks set to 'AG' (single value)",
        "contribution": "Relevant Links Risk:234",
        "changes": [("RelevantLink", "AG")],
    },
    # 7.8.10. Relevant Links Risk - Personal customer, AL (single value)
    "CUSTOMER_7.8.10_P5": {
        "description": "Personal customer with RelevantLinks set to 'AL' (single value)",
        "contribution": "Relevant Links Risk:7",
        "changes": [("RelevantLink", "AL")],
    },
    # 7.8.11. Source Of Funds Risk - Corporate customer, None
    "CUSTOMER_7.8.11_C1": {
        "description": "Corporate customer with SourceOfFunds set to None",
        "contribution": "Source of Funds Risk:0",
        "changes": [("SourceOfFunds", None)],
    },
    # 7.8.11. Source Of Funds Risk - Corporate customer, 001,002,003 (multi-value)
    "CUSTOMER_7.8.11_C2": {
        "description": "Corporate customer with SourceOfFunds set to '001,002,003' (multi-value)",
        "contribution": "Source of Funds Risk:87",  # max(1,36,87)
        "changes": [("SourceOfFunds", "001,002,003")],
    },
    # 7.8.11. Source Of Funds Risk - Corporate customer, 004,005,006 (multi-value)
    "CUSTOMER_7.8.11_C3": {
        "description": "Corporate customer with SourceOfFunds set to '004,005,006' (multi-value)",
        "contribution": "Source of Funds Risk:78",  # max(2,59,78)
        "changes": [("SourceOfFunds", "004,005,006")],
    },
    # 7.8.11. Source Of Funds Risk - Corporate customer, 007 (single value)
    "CUSTOMER_7.8.11_C4": {
        "description": "Corporate customer with SourceOfFunds set to '007' (single value)",
        "contribution": "Source of Funds Risk:13",
        "changes": [("SourceOfFunds", "007")],
    },
    # 7.8.11. Source Of Funds Risk - Corporate customer, 008 (single value)
    "CUSTOMER_7.8.11_C5": {
        "description": "Corporate customer with SourceOfFunds set to '008' (single value)",
        "contribution": "Source of Funds Risk:47",
        "changes": [("SourceOfFunds", "008")],
    },
    # 7.8.11. Source Of Funds Risk - Personal customer, None
    "CUSTOMER_7.8.11_P1": {
        "description": "Personal customer with SourceOfFunds set to None",
        "contribution": "Source of Funds Risk:0",
        "changes": [("SourceOfFunds", None)],
    },
    # 7.8.11. Source Of Funds Risk - Personal customer, 009,010,002 (multi-value)
    "CUSTOMER_7.8.11_P2": {
        "description": "Personal customer with SourceOfFunds set to '009,010,002' (multi-value)",
        "contribution": "Source of Funds Risk:63",  # max(9,63,36)
        "changes": [("SourceOfFunds", "009,010,002")],
    },
    # 7.8.11. Source Of Funds Risk - Personal customer, 003,004,005 (multi-value)
    "CUSTOMER_7.8.11_P3": {
        "description": "Personal customer with SourceOfFunds set to '003,004,005' (multi-value)",
        "contribution": "Source of Funds Risk:87",  # max(87,2,59)
        "changes": [("SourceOfFunds", "003,004,005")],
    },
    # 7.8.11. Source Of Funds Risk - Personal customer, 006 (single value)
    "CUSTOMER_7.8.11_P4": {
        "description": "Personal customer with SourceOfFunds set to '006' (single value)",
        "contribution": "Source of Funds Risk:78",
        "changes": [("SourceOfFunds", "006")],
    },
    # 7.8.11. Source Of Funds Risk - Personal customer, 001 (single value)
    "CUSTOMER_7.8.11_P5": {
        "description": "Personal customer with SourceOfFunds set to '001' (single value)",
        "contribution": "Source of Funds Risk:1",
        "changes": [("SourceOfFunds", "001")],
    },
    # 7.8.12. Source Of Wealth Risk - Corporate customer, None
    "CUSTOMER_7.8.12_C1": {
        "description": "Corporate customer with SourceOfWealth set to None",
        "contribution": "Source Of Wealth Risk:0",
        "changes": [("SourceOfWealth", None)],
    },
    # 7.8.12. Source Of Wealth Risk - Corporate customer, 002,003,004 (multi-value)
    "CUSTOMER_7.8.12_C2": {
        "description": "Corporate customer with SourceOfWealth set to '002,003,004' (multi-value)",
        "contribution": "Source Of Wealth Risk:77",  # max(77,12,9)
        "changes": [("SourceOfWealth", "002,003,004")],
    },
    # 7.8.12. Source Of Wealth Risk - Corporate customer, 005,006,007 (multi-value)
    "CUSTOMER_7.8.12_C3": {
        "description": "Corporate customer with SourceOfWealth set to '005,006,007' (multi-value)",
        "contribution": "Source Of Wealth Risk:68",  # max(34,23,68)
        "changes": [("SourceOfWealth", "005,006,007")],
    },
    # 7.8.12. Source Of Wealth Risk - Corporate customer, 008 (single value)
    "CUSTOMER_7.8.12_C4": {
        "description": "Corporate customer with SourceOfWealth set to '008' (single value)",
        "contribution": "Source Of Wealth Risk:52",
        "changes": [("SourceOfWealth", "008")],
    },
    # 7.8.12. Source Of Wealth Risk - Corporate customer, 009 (single value)
    "CUSTOMER_7.8.12_C5": {
        "description": "Corporate customer with SourceOfWealth set to '009' (single value)",
        "contribution": "Source Of Wealth Risk:80",
        "changes": [("SourceOfWealth", "009")],
    },
    # 7.8.12. Source Of Wealth Risk - Personal customer, None
    "CUSTOMER_7.8.12_P1": {
        "description": "Personal customer with SourceOfWealth set to None",
        "contribution": "Source Of Wealth Risk:0",
        "changes": [("SourceOfWealth", None)],
    },
    # 7.8.12. Source Of Wealth Risk - Personal customer, 001,005,010 (multi-value)
    "CUSTOMER_7.8.12_P2": {
        "description": "Personal customer with SourceOfWealth set to '001,005,010' (multi-value)",
        "contribution": "Source Of Wealth Risk:34",  # max(1,34,4)
        "changes": [("SourceOfWealth", "001,005,010")],
    },
    # 7.8.12. Source Of Wealth Risk - Personal customer, 002,007,008 (multi-value)
    "CUSTOMER_7.8.12_P3": {
        "description": "Personal customer with SourceOfWealth set to '002,007,008' (multi-value)",
        "contribution": "Source Of Wealth Risk:77",  # max(77,68,52)
        "changes": [("SourceOfWealth", "002,007,008")],
    },
    # 7.8.12. Source Of Wealth Risk - Personal customer, 006 (single value)
    "CUSTOMER_7.8.12_P4": {
        "description": "Personal customer with SourceOfWealth set to '006' (single value)",
        "contribution": "Source Of Wealth Risk:23",
        "changes": [("SourceOfWealth", "006")],
    },
    # 7.8.12. Source Of Wealth Risk - Personal customer, 003 (single value)
    "CUSTOMER_7.8.12_P5": {
        "description": "Personal customer with SourceOfWealth set to '003' (single value)",
        "contribution": "Source Of Wealth Risk:12",
        "changes": [("SourceOfWealth", "003")],
    },
    # 7.8.13. Market sensitive Information Risk - Corporate customer, None
    "CUSTOMER_7.8.13_C1": {
        "description": "Corporate customer with MarketSensitiveInformation set to None",
        "contribution": "Market sensitive Information Risk:0",
        "changes": [("MarketSensitiveInformation", None)],
    },
    # 7.8.13. Market sensitive Information Risk - Corporate customer, '03' (Major regulatory changes)
    "CUSTOMER_7.8.13_C2": {
        "description": "Corporate customer with MarketSensitiveInformation set to '03' (Major regulatory changes)",
        "contribution": "Market sensitive Information Risk:84",
        "changes": [("MarketSensitiveInformation", "03")],
    },
    # 7.8.13. Market sensitive Information Risk - Corporate customer, '07' (Market manipulation events)
    "CUSTOMER_7.8.13_C3": {
        "description": "Corporate customer with MarketSensitiveInformation set to '07' (Market manipulation events)",
        "contribution": "Market sensitive Information Risk:59",
        "changes": [("MarketSensitiveInformation", "07")],
    },
    # 7.8.13. Market sensitive Information Risk - Personal customer, None
    "CUSTOMER_7.8.13_P1": {
        "description": "Personal customer with MarketSensitiveInformation set to None",
        "contribution": "Market sensitive Information Risk:0",
        "changes": [("MarketSensitiveInformation", None)],
    },
    # 7.8.13. Market sensitive Information Risk - Personal customer, '06' (Sanctions and embargoes)
    "CUSTOMER_7.8.13_P2": {
        "description": "Personal customer with MarketSensitiveInformation set to '06' (Sanctions and embargoes)",
        "contribution": "Market sensitive Information Risk:92",
        "changes": [("MarketSensitiveInformation", "06")],
    },
    # 7.8.13. Market sensitive Information Risk - Personal customer, '10' (Natural disaster impacts)
    "CUSTOMER_7.8.13_P3": {
        "description": "Personal customer with MarketSensitiveInformation set to '10' (Natural disaster impacts)",
        "contribution": "Market sensitive Information Risk:38",
        "changes": [("MarketSensitiveInformation", "10")],
    },
    # 7.8.14. Suspicious Activity Report (SAR) Risk - Corporate customer, None
    "CUSTOMER_7.8.14_C1": {
        "description": "Corporate customer with SAR set to None",
        "contribution": "Suspicious Activity Report (SAR) Risk:0",
        "changes": [("SAR", None)],
    },
    # 7.8.14. Suspicious Activity Report (SAR) Risk - Corporate customer, 'Y' (Suspicious Activity reported)
    "CUSTOMER_7.8.14_C2": {
        "description": "Corporate customer with SAR set to 'Y' (Suspicious Activity reported)",
        "contribution": "Suspicious Activity Report (SAR) Risk:1000",
        "changes": [("SAR", "Y")],
    },
    # 7.8.14. Suspicious Activity Report (SAR) Risk - Corporate customer, 'N' (No Suspicious Activity reported)
    "CUSTOMER_7.8.14_C3": {
        "description": "Corporate customer with SAR set to 'N' (No Suspicious Activity reported)",
        "contribution": "Suspicious Activity Report (SAR) Risk:1",
        "changes": [("SAR", "N")],
    },
    # 7.8.14. Suspicious Activity Report (SAR) Risk - Personal customer, None
    "CUSTOMER_7.8.14_P1": {
        "description": "Personal customer with SAR set to None",
        "contribution": "Suspicious Activity Report (SAR) Risk:0",
        "changes": [("SAR", None)],
    },
    # 7.8.14. Suspicious Activity Report (SAR) Risk - Personal customer, 'N' (No Suspicious Activity reported)
    "CUSTOMER_7.8.14_P2": {
        "description": "Personal customer with SAR set to 'N' (No Suspicious Activity reported)",
        "contribution": "Suspicious Activity Report (SAR) Risk:1",
        "changes": [("SAR", "N")],
    },
    # 7.8.14. Suspicious Activity Report (SAR) Risk - Personal customer, 'Y' (Suspicious Activity reported)
    "CUSTOMER_7.8.14_P3": {
        "description": "Personal customer with SAR set to 'Y' (Suspicious Activity reported)",
        "contribution": "Suspicious Activity Report (SAR) Risk:1000",
        "changes": [("SAR", "Y")],
    },
    # 7.8.15. Number of safe-deposit boxes Risk - Corporate customer, None
    "CUSTOMER_7.8.15_C1": {
        "description": "Corporate customer with NoSafeDepositBoxes set to None",
        "contribution": "Number of safe-deposit boxes Risk:0",
        "changes": [("NoSafeDepositBoxes", None)],
    },
    # 7.8.15. Number of safe-deposit boxes Risk - Corporate customer, 0
    "CUSTOMER_7.8.15_C2": {
        "description": "Corporate customer with NoSafeDepositBoxes set to 0",
        "contribution": "Number of safe-deposit boxes Risk:0",
        "changes": [("NoSafeDepositBoxes", 0)],
    },
    # 7.8.15. Number of safe-deposit boxes Risk - Corporate customer, 1
    "CUSTOMER_7.8.15_C3": {
        "description": "Corporate customer with NoSafeDepositBoxes set to 1",
        "contribution": "Number of safe-deposit boxes Risk:1",
        "changes": [("NoSafeDepositBoxes", 1)],
    },
    # 7.8.15. Number of safe-deposit boxes Risk - Corporate customer, 2
    "CUSTOMER_7.8.15_C4": {
        "description": "Corporate customer with NoSafeDepositBoxes set to 2",
        "contribution": "Number of safe-deposit boxes Risk:2",
        "changes": [("NoSafeDepositBoxes", 2)],
    },
    # 7.8.15. Number of safe-deposit boxes Risk - Corporate customer, 5 (≥ 3)
    "CUSTOMER_7.8.15_C5": {
        "description": "Corporate customer with NoSafeDepositBoxes set to 5 (≥ 3)",
        "contribution": "Number of safe-deposit boxes Risk:3",
        "changes": [("NoSafeDepositBoxes", 5)],
    },
    # 7.8.15. Number of safe-deposit boxes Risk - Personal customer, None
    "CUSTOMER_7.8.15_P1": {
        "description": "Personal customer with NoSafeDepositBoxes set to None",
        "contribution": "Number of safe-deposit boxes Risk:0",
        "changes": [("NoSafeDepositBoxes", None)],
    },
    # 7.8.15. Number of safe-deposit boxes Risk - Personal customer, 2
    "CUSTOMER_7.8.15_P2": {
        "description": "Personal customer with NoSafeDepositBoxes set to 2",
        "contribution": "Number of safe-deposit boxes Risk:2",
        "changes": [("NoSafeDepositBoxes", 2)],
    },
    # 7.8.15. Number of safe-deposit boxes Risk - Personal customer, 3 (≥ 3)
    "CUSTOMER_7.8.15_P3": {
        "description": "Personal customer with NoSafeDepositBoxes set to 3 (≥ 3)",
        "contribution": "Number of safe-deposit boxes Risk:3",
        "changes": [("NoSafeDepositBoxes", 3)],
    },
    # 7.8.15. Number of safe-deposit boxes Risk - Personal customer, 0
    "CUSTOMER_7.8.15_P4": {
        "description": "Personal customer with NoSafeDepositBoxes set to 0",
        "contribution": "Number of safe-deposit boxes Risk:0",
        "changes": [("NoSafeDepositBoxes", 0)],
    },
    # 7.8.15. Number of safe-deposit boxes Risk - Personal customer, 1
    "CUSTOMER_7.8.15_P5": {
        "description": "Personal customer with NoSafeDepositBoxes set to 1",
        "contribution": "Number of safe-deposit boxes Risk:1",
        "changes": [("NoSafeDepositBoxes", 1)],
    },
    # 7.8.16. Country of incorporation  Risk - Corporate customer, None
    "CUSTOMER_7.8.16_C1": {
        "description": "Corporate customer with IncorporationCountryCode set to None",
        "contribution": "Country of Incorporation  Risk:0",
        "changes": [("IncorporationCountryCode", None)],
    },
    # 7.8.16. Country of incorporation  Risk - Corporate customer, 'CN' (China)
    "CUSTOMER_7.8.16_C2": {
        "description": "Corporate customer with IncorporationCountryCode set to 'CN' (China)",
        "contribution": "Country of Incorporation  Risk:230",
        "changes": [("IncorporationCountryCode", "CN")],
    },
    # 7.8.16. Country of incorporation  Risk - Corporate customer, 'IN' (India)
    "CUSTOMER_7.8.16_C3": {
        "description": "Corporate customer with IncorporationCountryCode set to 'IN' (India)",
        "contribution": "Country of Incorporation  Risk:160",
        "changes": [("IncorporationCountryCode", "IN")],
    },
    # 7.8.16. Country of incorporation  Risk - Personal customer, 'JP' (Japan)
    "CUSTOMER_7.8.16_P1": {
        "description": "Personal customer with IncorporationCountryCode set to 'JP' (Japan)",
        "contribution": "Country of Incorporation  Risk:0",
        "changes": [("IncorporationCountryCode", "JP")],
    },
    # 7.8.17. Country of Origin Risk - Corporate customer, 'BR' (Brazil)
    "CUSTOMER_7.8.17_C1": {
        "description": "Corporate customer with CountryOfOrigin set to 'BR' (Brazil)",
        "contribution": "Country of Origin Risk:0",
        "changes": [("CountryOfOrigin", "BR")],
    },
    # 7.8.17. Country of Origin Risk - Personal customer, 'EG' (single value)
    "CUSTOMER_7.8.17_P1": {
        "description": "Personal customer with CountryOfOrigin set to 'EG' (single value)",
        "contribution": "Country of Origin Risk:98",
        "changes": [("CountryOfOrigin", "EG")],
    },
    # 7.8.17. Country of Origin Risk - Personal customer, 'CN,DE,ZA' (multi-value)
    "CUSTOMER_7.8.17_P2": {
        "description": "Personal customer with CountryOfOrigin set to 'CN,DE,ZA' (multi-value)",
        "contribution": "Country of Origin Risk:230",  # max(230,18,120)
        "changes": [("CountryOfOrigin", "CN,DE,ZA")],
    },
    # 7.8.17. Country of Origin Risk - Personal customer, 'MX,CA,ES' (multi-value)
    "CUSTOMER_7.8.17_P3": {
        "description": "Personal customer with CountryOfOrigin set to 'MX,CA,ES' (multi-value)",
        "contribution": "Country of Origin Risk:93",  # max(93,15,40)
        "changes": [("CountryOfOrigin", "MX,CA,ES")],
    },
    # 7.8.17. Country of Origin Risk - Personal customer, 'JP' (single value)
    "CUSTOMER_7.8.17_P4": {
        "description": "Personal customer with CountryOfOrigin set to 'JP' (single value)",
        "contribution": "Country of Origin Risk:5",
        "changes": [("CountryOfOrigin", "JP")],
    },
    # 7.8.18. Employment Status Risk - Corporate customer, '003' (Self-employed)
    "CUSTOMER_7.8.18_C1": {
        "description": "Corporate customer with Occupation set to '003' (Self-employed)",
        "contribution": "Employment Status Risk:0",
        "changes": [("Occupation", "003")],
    },
    # 7.8.18. Employment Status Risk - Personal customer, None
    "CUSTOMER_7.8.18_P1": {
        "description": "Personal customer with Occupation set to None",
        "contribution": "Employment Status Risk:0",
        "changes": [("Occupation", None)],
    },
    # 7.8.18. Employment Status Risk - Personal customer, '005' (Other not employed/unemployed)
    "CUSTOMER_7.8.18_P2": {
        "description": "Personal customer with Occupation set to '005' (Other not employed/unemployed)",
        "contribution": "Employment Status Risk:80",
        "changes": [("Occupation", "005")],
    },
    # 7.8.18. Employment Status Risk - Personal customer, '010' (Unemployed actively seeking work)
    "CUSTOMER_7.8.18_P3": {
        "description": "Personal customer with Occupation set to '010' (Unemployed actively seeking work)",
        "contribution": "Employment Status Risk:100",
        "changes": [("Occupation", "010")],
    },
    # 7.8.18. Employment Status Risk - Personal customer, '001' (Employed Full Time)
    "CUSTOMER_7.8.18_P4": {
        "description": "Personal customer with Occupation set to '001' (Employed Full Time)",
        "contribution": "Employment Status Risk:1",
        "changes": [("Occupation", "001")],
    },
    # 7.8.18. Employment Status Risk - Personal customer, '006' (Student)
    "CUSTOMER_7.8.18_P5": {
        "description": "Personal customer with Occupation set to '006' (Student)",
        "contribution": "Employment Status Risk:20",
        "changes": [("Occupation", "006")],
    },
    # 7.8.19. Presence of Public Funds Risk - Corporate customer, None
    "CUSTOMER_7.8.19_C1": {
        "description": "Corporate customer with PublicFunds set to None",
        "contribution": "Presence of Public Funds Risk:0",
        "changes": [("PublicFunds", None)],
    },
    # 7.8.19. Presence of Public Funds Risk - Corporate customer, '3' (State-owned Company)
    "CUSTOMER_7.8.19_C2": {
        "description": "Corporate customer with PublicFunds set to '3' (State-owned Company)",
        "contribution": "Presence of Public Funds Risk:20",
        "changes": [("PublicFunds", "3")],
    },
    # 7.8.19. Presence of Public Funds Risk - Corporate customer, '5' (Supranational Org)
    "CUSTOMER_7.8.19_C3": {
        "description": "Corporate customer with PublicFunds set to '5' (Supranational Org)",
        "contribution": "Presence of Public Funds Risk:40",
        "changes": [("PublicFunds", "5")],
    },
    # 7.8.19. Presence of Public Funds Risk - Corporate customer, '7' (Public University)
    "CUSTOMER_7.8.19_C4": {
        "description": "Corporate customer with PublicFunds set to '7' (Public University)",
        "contribution": "Presence of Public Funds Risk:60",
        "changes": [("PublicFunds", "7")],
    },
    # 7.8.19. Presence of Public Funds Risk - Corporate customer, '10' (Political Party)
    "CUSTOMER_7.8.19_C5": {
        "description": "Corporate customer with PublicFunds set to '10' (Political Party)",
        "contribution": "Presence of Public Funds Risk:100",
        "changes": [("PublicFunds", "10")],
    },
    # 7.8.19. Presence of Public Funds Risk - Personal customer, None
    "CUSTOMER_7.8.19_P1": {
        "description": "Personal customer with PublicFunds set to None",
        "contribution": "Presence of Public Funds Risk:0",
        "changes": [("PublicFunds", None)],
    },
    # 7.8.19. Presence of Public Funds Risk - Personal customer, '2' (Government Entity)
    "CUSTOMER_7.8.19_P2": {
        "description": "Personal customer with PublicFunds set to '2' (Government Entity)",
        "contribution": "Presence of Public Funds Risk:10",
        "changes": [("PublicFunds", "2")],
    },
    # 7.8.19. Presence of Public Funds Risk - Personal customer, '4' (Municipality)
    "CUSTOMER_7.8.19_P3": {
        "description": "Personal customer with PublicFunds set to '4' (Municipality)",
        "contribution": "Presence of Public Funds Risk:30",
        "changes": [("PublicFunds", "4")],
    },
    # 7.8.19. Presence of Public Funds Risk - Personal customer, '6' (Public Hospital)
    "CUSTOMER_7.8.19_P4": {
        "description": "Personal customer with PublicFunds set to '6' (Public Hospital)",
        "contribution": "Presence of Public Funds Risk:50",
        "changes": [("PublicFunds", "6")],
    },
    # 7.8.19. Presence of Public Funds Risk - Personal customer, '8' (Central Bank)
    "CUSTOMER_7.8.19_P5": {
        "description": "Personal customer with PublicFunds set to '8' (Central Bank)",
        "contribution": "Presence of Public Funds Risk:70",
        "changes": [("PublicFunds", "8")],
    },
    # 7.8.20. Links to high-risk sectors Risk - Corporate customer, None
    "CUSTOMER_7.8.20_C1": {
        "description": "Corporate customer with IndustrySegments set to None",
        "contribution": "Links to high-risk sectors Risk:0",
        "changes": [("IndustrySegments", None)],
    },
    # 7.8.20. Links to high-risk sectors Risk - Corporate customer, '101,106,109' (multi-value)
    "CUSTOMER_7.8.20_C2": {
        "description": "Corporate customer with IndustrySegments set to '101,106,109' (multi-value)",
        "contribution": "Links to high-risk sectors Risk:60",  # max(60,35,10)
        "changes": [("IndustrySegments", "101,106,109")],
    },
    # 7.8.20. Links to high-risk sectors Risk - Corporate customer, '104,105,107' (multi-value)
    "CUSTOMER_7.8.20_C3": {
        "description": "Corporate customer with IndustrySegments set to '104,105,107' (multi-value)",
        "contribution": "Links to high-risk sectors Risk:45",  # max(40,45,30)
        "changes": [("IndustrySegments", "104,105,107")],
    },
    # 7.8.20. Links to high-risk sectors Risk - Corporate customer, '108' (single value)
    "CUSTOMER_7.8.20_C4": {
        "description": "Corporate customer with IndustrySegments set to '108' (single value)",
        "contribution": "Links to high-risk sectors Risk:20",
        "changes": [("IndustrySegments", "108")],
    },
    # 7.8.20. Links to high-risk sectors Risk - Corporate customer, '100' (single value)
    "CUSTOMER_7.8.20_C5": {
        "description": "Corporate customer with IndustrySegments set to '100' (single value)",
        "contribution": "Links to high-risk sectors Risk:0",
        "changes": [("IndustrySegments", "100")],
    },
    # 7.8.20. Links to high-risk sectors Risk - Personal customer, None
    "CUSTOMER_7.8.20_P1": {
        "description": "Personal customer with IndustrySegments set to None",
        "contribution": "Links to high-risk sectors Risk:0",
        "changes": [("IndustrySegments", None)],
    },
    # 7.8.20. Links to high-risk sectors Risk - Personal customer, '102,103,105' (multi-value)
    "CUSTOMER_7.8.20_P2": {
        "description": "Personal customer with IndustrySegments set to '102,103,105' (multi-value)",
        "contribution": "Links to high-risk sectors Risk:55",  # max(50,55,45)
        "changes": [("IndustrySegments", "102,103,105")],
    },
    # 7.8.20. Links to high-risk sectors Risk - Personal customer, '106,107,108' (multi-value)
    "CUSTOMER_7.8.20_P3": {
        "description": "Personal customer with IndustrySegments set to '106,107,108' (multi-value)",
        "contribution": "Links to high-risk sectors Risk:35",  # max(35,30,20)
        "changes": [("IndustrySegments", "106,107,108")],
    },
    # 7.8.20. Links to high-risk sectors Risk - Personal customer, '104' (single value)
    "CUSTOMER_7.8.20_P4": {
        "description": "Personal customer with IndustrySegments set to '104' (single value)",
        "contribution": "Links to high-risk sectors Risk:40",
        "changes": [("IndustrySegments", "104")],
    },
    # 7.8.20. Links to high-risk sectors Risk - Personal customer, '109' (single value)
    "CUSTOMER_7.8.20_P5": {
        "description": "Personal customer with IndustrySegments set to '109' (single value)",
        "contribution": "Links to high-risk sectors Risk:10",
        "changes": [("IndustrySegments", "109")],
    },
    # 7.8.21. Nationality Risk - Corporate customer, 'DK' (single value)
    "CUSTOMER_7.8.21_C1": {
        "description": "Corporate customer with Nationality set to 'DK' (single value)",
        "contribution": "Nationality Risk:0",
        "changes": [("Nationality", "DK")],
    },
    # 7.8.21. Nationality Risk - Personal customer, 'SE' (single value)
    "CUSTOMER_7.8.21_P1": {
        "description": "Personal customer with Nationality set to 'SE' (single value)",
        "contribution": "Nationality Risk:9",
        "changes": [("Nationality", "SE")],
    },
    # 7.8.21. Nationality Risk - Personal customer, 'BG,IE,DZ' (multi-value)
    "CUSTOMER_7.8.21_P2": {
        "description": "Personal customer with Nationality set to 'BG,IE,DZ' (multi-value)",
        "contribution": "Nationality Risk:145",  # max(BG=24, IE=5, DZ=145)
        "changes": [("Nationality", "BG,IE,DZ")],
    },
    # 7.8.21. Nationality Risk - Personal customer, 'CL,IT,GR' (multi-value)
    "CUSTOMER_7.8.21_P3": {
        "description": "Personal customer with Nationality set to 'CL,IT,GR' (multi-value)",
        "contribution": "Nationality Risk:61",  # max(CL=61, IT=44, GR=39)
        "changes": [("Nationality", "CL,IT,GR")],
    },
    # 7.8.21. Nationality Risk - Personal customer, 'SA' (single value)
    "CUSTOMER_7.8.21_P4": {
        "description": "Personal customer with Nationality set to 'SA' (single value)",
        "contribution": "Nationality Risk:100",
        "changes": [("Nationality", "SA")],
    },
    # 7.8.22. Residence Risk - Corporate customer, 'NZ' (single value)
    "CUSTOMER_7.8.22_C1": {
        "description": "Corporate customer with CountryOfResidence set to 'NZ' (New Zealand)",
        "contribution": "Residence Risk:0",
        "changes": [("CountryOfResidence", "NZ")],
    },
    # 7.8.22. Residence Risk - Personal customer, 'TR' (single value)
    "CUSTOMER_7.8.22_P1": {
        "description": "Personal customer with CountryOfResidence set to 'TR' (single value)",
        "contribution": "Residence Risk:79",
        "changes": [("CountryOfResidence", "TR")],
    },
    # 7.8.22. Residence Risk - Personal customer, 'RU,TH,KE' (multi-value)
    "CUSTOMER_7.8.22_P2": {
        "description": "Personal customer with CountryOfResidence set to 'RU,TH,KE' (multi-value)",
        "contribution": "Residence Risk:210",  # max(RU=210, TH=32, KE=67)
        "changes": [("CountryOfResidence", "RU,TH,KE")],
    },
    # 7.8.22. Residence Risk - Personal customer, 'FI,PK,US' (multi-value)
    "CUSTOMER_7.8.22_P3": {
        "description": "Personal customer with CountryOfResidence set to 'FI,PK,US' (multi-value)",
        "contribution": "Residence Risk:135",  # max(FI=12, PK=135, US=3)
        "changes": [("CountryOfResidence", "FI,PK,US")],
    },
    # 7.8.22. Residence Risk - Personal customer, 'KR' (single value)
    "CUSTOMER_7.8.22_P4": {
        "description": "Personal customer with CountryOfResidence set to 'KR' (single value)",
        "contribution": "Residence Risk:25",
        "changes": [("CountryOfResidence", "KR")],
    },
    # 7.8.23. Criminal Legal Proceeding Risk - Corporate customer, None
    "CUSTOMER_7.8.23_C1": {
        "description": "Corporate customer with CriminalLegalProceeding set to None",
        "contribution": "Criminal Legal Proceeding Risk:0",
        "changes": [("CriminalLegalProceeding", None)],
    },
    # 7.8.23. Criminal Legal Proceeding Risk - Corporate customer, 'Y' (Under criminal legal proceeding)
    "CUSTOMER_7.8.23_C2": {
        "description": "Corporate customer with CriminalLegalProceeding set to 'Y' (Under criminal legal proceeding)",
        "contribution": "Criminal Legal Proceeding Risk:10050",
        "changes": [("CriminalLegalProceeding", "Y")],
    },
    # 7.8.23. Criminal Legal Proceeding Risk - Corporate customer, 'N' (Not under criminal legal proceeding)
    "CUSTOMER_7.8.23_C3": {
        "description": "Corporate customer with CriminalLegalProceeding set to 'N' (Not under criminal legal proceeding)",
        "contribution": "Criminal Legal Proceeding Risk:1",
        "changes": [("CriminalLegalProceeding", "N")],
    },
    # 7.8.23. Criminal Legal Proceeding Risk - Personal customer, None
    "CUSTOMER_7.8.23_P1": {
        "description": "Personal customer with CriminalLegalProceeding set to None",
        "contribution": "Criminal Legal Proceeding Risk:0",
        "changes": [("CriminalLegalProceeding", None)],
    },
    # 7.8.23. Criminal Legal Proceeding Risk - Personal customer, 'Y' (Under criminal legal proceeding)
    "CUSTOMER_7.8.23_P2": {
        "description": "Personal customer with CriminalLegalProceeding set to 'Y' (Under criminal legal proceeding)",
        "contribution": "Criminal Legal Proceeding Risk:10050",
        "changes": [("CriminalLegalProceeding", "Y")],
    },
    # 7.8.23. Criminal Legal Proceeding Risk - Personal customer, 'N' (Not under criminal legal proceeding)
    "CUSTOMER_7.8.23_P3": {
        "description": "Personal customer with CriminalLegalProceeding set to 'N' (Not under criminal legal proceeding)",
        "contribution": "Criminal Legal Proceeding Risk:1",
        "changes": [("CriminalLegalProceeding", "N")],
    },
    # 7.8.24. Companies issuing bearer shares Risk - Corporate customer, None
    "CUSTOMER_7.8.24_C1": {
        "description": "Corporate customer with BearerShare set to None",
        "contribution": "Companies issuing bearer shares Risk:0",
        "changes": [("BearerShare", None)],
    },
    # 7.8.24. Companies issuing bearer shares Risk - Corporate customer, 'Y' (Companies issuing bearer shares)
    "CUSTOMER_7.8.24_C2": {
        "description": "Corporate customer with BearerShare set to 'Y' (Companies issuing bearer shares)",
        "contribution": "Companies issuing bearer shares Risk:10050",
        "changes": [("BearerShare", "Y")],
    },
    # 7.8.24. Companies issuing bearer shares Risk - Corporate customer, 'N' (Companies Not issuing bearer shares)
    "CUSTOMER_7.8.24_C3": {
        "description": "Corporate customer with BearerShare set to 'N' (Companies Not issuing bearer shares)",
        "contribution": "Companies issuing bearer shares Risk:1",
        "changes": [("BearerShare", "N")],
    },
    # 7.8.24. Companies issuing bearer shares Risk - Personal customer, 'Y' (Companies issuing bearer shares)
    "CUSTOMER_7.8.24_P1": {
        "description": "Personal customer with BearerShare set to 'Y' (Companies issuing bearer shares)",
        "contribution": "Companies issuing bearer shares Risk:0",
        "changes": [("BearerShare", "Y")],
    },
    # 7.8.25. Armaments Flag Risk - Corporate customer, None
    "CUSTOMER_7.8.25_C1": {
        "description": "Corporate customer with ArmamentsFlag set to None",
        "contribution": "Armaments Flag Risk:0",
        "changes": [("ArmamentsFlag", None)],
    },
    # 7.8.25. Armaments Flag Risk - Corporate customer, 'Y' (Armaments Risk present)
    "CUSTOMER_7.8.25_C2": {
        "description": "Corporate customer with ArmamentsFlag set to 'Y' (Armaments Risk present)",
        "contribution": "Armaments Flag Risk:1000",
        "changes": [("ArmamentsFlag", "Y")],
    },
    # 7.8.25. Armaments Flag Risk - Corporate customer, 'N' (No Armament Risk)
    "CUSTOMER_7.8.25_C3": {
        "description": "Corporate customer with ArmamentsFlag set to 'N' (No Armament Risk)",
        "contribution": "Armaments Flag Risk:1",
        "changes": [("ArmamentsFlag", "N")],
    },
    # 7.8.25. Armaments Flag Risk - Personal customer, None
    "CUSTOMER_7.8.25_P1": {
        "description": "Personal customer with ArmamentsFlag set to None",
        "contribution": "Armaments Flag Risk:0",
        "changes": [("ArmamentsFlag", None)],
    },
    # 7.8.25. Armaments Flag Risk - Personal customer, 'Y' (Armaments Risk present)
    "CUSTOMER_7.8.25_P2": {
        "description": "Personal customer with ArmamentsFlag set to 'Y' (Armaments Risk present)",
        "contribution": "Armaments Flag Risk:1000",
        "changes": [("ArmamentsFlag", "Y")],
    },
    # 7.8.25. Armaments Flag Risk - Personal customer, 'N' (No Armament Risk)
    "CUSTOMER_7.8.25_P3": {
        "description": "Personal customer with ArmamentsFlag set to 'N' (No Armament Risk)",
        "contribution": "Armaments Flag Risk:1",
        "changes": [("ArmamentsFlag", "N")],
    },
    # 7.8.26. Complex Structure Risk - Corporate customer, None
    "CUSTOMER_7.8.26_C1": {
        "description": "Corporate customer with ComplexStructure set to None",
        "contribution": "Complex Structure Risk:0",
        "changes": [("ComplexStructure", None)],
    },
    # 7.8.26. Complex Structure Risk - Corporate customer, 'Y' (Yes)
    "CUSTOMER_7.8.26_C2": {
        "description": "Corporate customer with ComplexStructure set to 'Y' (Yes)",
        "contribution": "Complex Structure Risk:10",
        "changes": [("ComplexStructure", "Y")],
    },
    # 7.8.26. Complex Structure Risk - Corporate customer, 'N' (No)
    "CUSTOMER_7.8.26_C3": {
        "description": "Corporate customer with ComplexStructure set to 'N' (No)",
        "contribution": "Complex Structure Risk:1",
        "changes": [("ComplexStructure", "N")],
    },
    # 7.8.26. Complex Structure Risk - Personal customer, None
    "CUSTOMER_7.8.26_P1": {
        "description": "Personal customer with ComplexStructure set to None",
        "contribution": "Complex Structure Risk:0",
        "changes": [("ComplexStructure", None)],
    },
    # 7.8.26. Complex Structure Risk - Personal customer, 'Y' (Yes)
    "CUSTOMER_7.8.26_P2": {
        "description": "Personal customer with ComplexStructure set to 'Y' (Yes)",
        "contribution": "Complex Structure Risk:10",
        "changes": [("ComplexStructure", "Y")],
    },
    # 7.8.26. Complex Structure Risk - Personal customer, 'N' (No)
    "CUSTOMER_7.8.26_P3": {
        "description": "Personal customer with ComplexStructure set to 'N' (No)",
        "contribution": "Complex Structure Risk:1",
        "changes": [("ComplexStructure", "N")],
    },
    # 7.8.27. Contact With Customer Risk - Corporate customer, None
    "CUSTOMER_7.8.27_C1": {
        "description": "Corporate customer with FaceToFaceFlag set to None",
        "contribution": "Contact With Customer Risk:0",
        "changes": [("FaceToFaceFlag", None)],
    },
    # 7.8.27. Contact With Customer Risk - Corporate customer, 'Y' (Yes)
    "CUSTOMER_7.8.27_C2": {
        "description": "Corporate customer with FaceToFaceFlag set to 'Y' (Yes)",
        "contribution": "Contact With Customer Risk:30",
        "changes": [("FaceToFaceFlag", "Y")],
    },
    # 7.8.27. Contact With Customer Risk - Corporate customer, 'N' (No)
    "CUSTOMER_7.8.27_C3": {
        "description": "Corporate customer with FaceToFaceFlag set to 'N' (No)",
        "contribution": "Contact With Customer Risk:1",
        "changes": [("FaceToFaceFlag", "N")],
    },
    # 7.8.27. Contact With Customer Risk - Personal customer, None
    "CUSTOMER_7.8.27_P1": {
        "description": "Personal customer with FaceToFaceFlag set to None",
        "contribution": "Contact With Customer Risk:0",
        "changes": [("FaceToFaceFlag", None)],
    },
    # 7.8.27. Contact With Customer Risk - Personal customer, 'Y' (Yes)
    "CUSTOMER_7.8.27_P2": {
        "description": "Personal customer with FaceToFaceFlag set to 'Y' (Yes)",
        "contribution": "Contact With Customer Risk:30",
        "changes": [("FaceToFaceFlag", "Y")],
    },
    # 7.8.27. Contact With Customer Risk - Personal customer, 'N' (No)
    "CUSTOMER_7.8.27_P3": {
        "description": "Personal customer with FaceToFaceFlag set to 'N' (No)",
        "contribution": "Contact With Customer Risk:1",
        "changes": [("FaceToFaceFlag", "N")],
    },
    # 7.8.28. Legal Form Risk - Corporate customer, None
    "CUSTOMER_7.8.28_C1": {
        "description": "Corporate customer with CompanyForm set to None",
        "contribution": "Legal Form Risk:0",
        "changes": [("CompanyForm", None)],
    },
    # 7.8.28. Legal Form Risk - Corporate customer, 'PLC' (Public Limited Company)
    "CUSTOMER_7.8.28_C2": {
        "description": "Corporate customer with CompanyForm set to 'PLC' (Public Limited Company)",
        "contribution": "Legal Form Risk:20",
        "changes": [("CompanyForm", "PLC")],
    },
    # 7.8.28. Legal Form Risk - Corporate customer, 'GOV' (Government Entity)
    "CUSTOMER_7.8.28_C3": {
        "description": "Corporate customer with CompanyForm set to 'GOV' (Government Entity)",
        "contribution": "Legal Form Risk:25",
        "changes": [("CompanyForm", "GOV")],
    },
    # 7.8.28. Legal Form Risk - Personal customer, None
    "CUSTOMER_7.8.28_P1": {
        "description": "Personal customer with CompanyForm set to None",
        "contribution": "Legal Form Risk:0",
        "changes": [("CompanyForm", None)],
    },
    # 7.8.28. Legal Form Risk - Personal customer, 'SP' (Sole Proprietorship)
    "CUSTOMER_7.8.28_P2": {
        "description": "Personal customer with CompanyForm set to 'SP' (Sole Proprietorship)",
        "contribution": "Legal Form Risk:0",
        "changes": [("CompanyForm", "SP")],
    },
    # 7.8.28. Legal Form Risk - Personal customer, 'NFPO' (Non-Profit Organization)
    "CUSTOMER_7.8.28_P3": {
        "description": "Personal customer with CompanyForm set to 'NFPO' (Non-Profit Organization)",
        "contribution": "Legal Form Risk:0",
        "changes": [("CompanyForm", "NFPO")],
    },
    # 7.8.29. Commercial Account Type (OPCO) Risk - Corporate customer, None
    "CUSTOMER_7.8.29_C1": {
        "description": "Corporate customer with Opco set to None",
        "contribution": "Commercial Account Type (OPCO) Risk:0",
        "changes": [("Opco", None)],
    },
    # 7.8.29. Commercial Account Type (OPCO) Risk - Corporate customer, 'A' (Treasury)
    "CUSTOMER_7.8.29_C2": {
        "description": "Corporate customer with Opco set to 'A' (Treasury)",
        "contribution": "Commercial Account Type (OPCO) Risk:500",
        "changes": [("Opco", "A")],
    },
    # 7.8.29. Commercial Account Type (OPCO) Risk - Corporate customer, 'C' (Investment)
    "CUSTOMER_7.8.29_C3": {
        "description": "Corporate customer with Opco set to 'C' (Investment)",
        "contribution": "Commercial Account Type (OPCO) Risk:300",
        "changes": [("Opco", "C")],
    },
    # 7.8.29. Commercial Account Type (OPCO) Risk - Personal customer, None
    "CUSTOMER_7.8.29_P1": {
        "description": "Personal customer with Opco set to None",
        "contribution": "Commercial Account Type (OPCO) Risk:0",
        "changes": [("Opco", None)],
    },
    # 7.8.29. Commercial Account Type (OPCO) Risk - Personal customer, 'F' (Charity)
    "CUSTOMER_7.8.29_P2": {
        "description": "Personal customer with Opco set to 'F' (Charity)",
        "contribution": "Commercial Account Type (OPCO) Risk:0",
        "changes": [("Opco", "F")],
    },
    # 7.8.29. Commercial Account Type (OPCO) Risk - Personal customer, 'D' (Holding)
    "CUSTOMER_7.8.29_P3": {
        "description": "Personal customer with Opco set to 'D' (Holding)",
        "contribution": "Commercial Account Type (OPCO) Risk:0",
        "changes": [("Opco", "D")],
    },
    # 7.8.36. Internal Rejected Subjects Risk - Corporate customer, None
    "CUSTOMER_7.8.36_C1": {
        "description": "Corporate customer with RejectedSubject set to None",
        "contribution": "Internal Rejected Subjects Risk:0",
        "changes": [("RejectedSubject", None)],
    },
    # 7.8.36. Internal Rejected Subjects Risk - Corporate customer, 'Y' (Customer previously rejected)
    "CUSTOMER_7.8.36_C2": {
        "description": "Corporate customer with RejectedSubject set to 'Y' (Customer previously rejected)",
        "contribution": "Internal Rejected Subjects Risk:1000",
        "changes": [("RejectedSubject", "Y")],
    },
    # 7.8.36. Internal Rejected Subjects Risk - Corporate customer, 'N' (Customer previously accepted)
    "CUSTOMER_7.8.36_C3": {
        "description": "Corporate customer with RejectedSubject set to 'N' (Customer previously accepted)",
        "contribution": "Internal Rejected Subjects Risk:1",
        "changes": [("RejectedSubject", "N")],
    },
    # 7.8.36. Internal Rejected Subjects Risk - Personal customer, None
    "CUSTOMER_7.8.36_P1": {
        "description": "Personal customer with RejectedSubject set to None",
        "contribution": "Internal Rejected Subjects Risk:0",
        "changes": [("RejectedSubject", None)],
    },
    # 7.8.36. Internal Rejected Subjects Risk - Personal customer, 'Y' (Customer previously rejected)
    "CUSTOMER_7.8.36_P2": {
        "description": "Personal customer with RejectedSubject set to 'Y' (Customer previously rejected)",
        "contribution": "Internal Rejected Subjects Risk:1000",
        "changes": [("RejectedSubject", "Y")],
    },
    # 7.8.36. Internal Rejected Subjects Risk - Personal customer, 'N' (Customer previously accepted)
    "CUSTOMER_7.8.36_P3": {
        "description": "Personal customer with RejectedSubject set to 'N' (Customer previously accepted)",
        "contribution": "Internal Rejected Subjects Risk:1",
        "changes": [("RejectedSubject", "N")],
    },
    # Mandate Risk - Single Connected Party with High Risk Score Linked to Mandate
    "MANDATE_1": {
        "description": "Single Connected Party with High Risk Score Linked to Mandate",
        "connectedParties": [
            {
                "PartyId": "CUST_001",
                "CustomerTypeCode": "P",
                "Status": "ACTIVE",
                "Role": "BENEFICIAL_OWNER",
                "RiskScore": 950
            }
        ],
        "contribution": "Mandate Connected Parties Risk:950"
    },
    # Mandate Risk - Multiple Connected Parties with Different Risk Scores Linked to Mandate
    "MANDATE_2": {
        "description": "Multiple Connected Parties with Different Risk Scores Linked to Mandate",
        "connectedParties": [
            {
                "PartyId": "CUST_002",
                "CustomerTypeCode": "P",
                "Status": "ACTIVE",
                "Role": "AUTHORIZED_SIGNATORY",
                "RiskScore": 200
            },
            {
                "PartyId": "CUST_003",
                "CustomerTypeCode": "C",
                "Status": "ACTIVE",
                "Role": "BENEFICIAL_OWNER",
                "RiskScore": 800
            }
        ],
        "contribution": "Mandate Connected Parties Risk:800"
    },
    # Mandate Risk - Connected Parties with Same Maximum Risk Score
    "MANDATE_3": {
        "description": "Connected Parties with Same Maximum Risk Score",
        "connectedParties": [
            {
                "PartyId": "CUST_004",
                "CustomerTypeCode": "P",
                "Status": "ACTIVE",
                "Role": "BENEFICIAL_OWNER",
                "RiskScore": 500
            },
            {
                "PartyId": "CUST_005",
                "CustomerTypeCode": "C",
                "Status": "ACTIVE",
                "Role": "SETTLOR",
                "RiskScore": 500
            }
        ],
        "contribution": "Mandate Connected Parties Risk:500"
    },
}


# Build a deterministic ID that starts with the test_id (e.g., "TC1_")
def deterministic_prefixed_id(test_key: str, total_len: int = 28, salt: str = "GEP33_") -> str:
    prefix = f"{test_key.upper()}_"
    remaining = max(0, total_len - len(prefix))
    digest = hashlib.sha1(f"{salt}{test_key}".encode("utf-8")).hexdigest().upper()
    return prefix + digest[:remaining]


# Optional: a random version if you prefer non-deterministic IDs with the same prefix
def random_prefixed_id(test_key: str, total_len: int = 28) -> str:
    prefix = f"{test_key.upper()}_"
    remaining = max(0, total_len - len(prefix))
    # ensure we have enough hex characters
    suffix = (uuid.uuid4().hex.upper() * 2)[:remaining]
    return prefix + suffix


# If you already added FIELD_NAME_MAP earlier, keep your version and remove this one to avoid duplicates.
FIELD_NAME_MAP = {
    "NegativeNewsMitigation": "NEGATIVE_NEWS_MITIGATION",
    "BusinessRelations": "BUSINESS_RELATIONS",
    "PlaceOfBusiness": "COUNTRIES_OF_OPERATION",
    "PepFlagIngested": "PEP_FLAG_INGESTED",
    "OtherPepRca": "RCA_FLAG_INGESTED",
    "RcaFlagIngested": "RCA_FLAG_INGESTED",
    "RelationshipNature": "RELATIONSHIP_NATURE",
    "RelationshipScope": "RELATIONSHIP_SCOPE",
    "RelevantLinks": "LINKS",
    "SourceOfFunds": "SOURCE_OF_FUNDS",
    "SourceOfWealth": "SOURCE_OF_WEALTH",
    "MarketSensitiveInformation": "MARKET_SENSITIVE_INFORMATION",
    "SAR": "SAR",
    "NoSafeDepositBoxes": "SAFE_DEPOSIT_BOXES",
    "IncorporationCountryCode": "INCORPORATION_COUNTRY_CODE",
    "CountryOfOrigin": "COUNTRY_OF_ORIGIN",
    "Occupation": "OCCUPATION",
    "PublicFunds": "PUBLIC_FUNDS",
    "IndustrySegments": "BUSINESS_CLASSIFICATION_CODE",
    "Nationality": "NATIONALITY_CODE",
    "CountryOfResidence": "COUNTRY_OF_RESIDENCE",
    "CriminalLegalProceeding": ["CRIMINAL_LEGAL_PROCEEDINGS_FO", "CRIMINAL_LEGAL_PROCEEDINGS_AFC"],
    "BearerShare": "COMPANIES_ISSUING_BEARER_SHARES",
    "ArmamentsFlag": "ARMAMENTS_FLAG",
    "ComplexStructure": "COMPLEX_STRUCTURE",
    "FaceToFaceFlag": "FACE_TO_FACE_FLAG",
    "CompanyForm": "COMPANY_FORM",
    "Opco": ["OPCO_FO", "OPCO_AFC"],
    "RejectedSubject": "ON_INTERNAL_WATCHLIST_FLAG_INGESTED",
}


def generate_and_write_test_rows(output_path="output/CUSTOMERS_batch.txt", id_total_len=28, use_random=False):
    bf = BF(feed_type="CUSTOMERS")
    os.makedirs(os.path.dirname(output_path), exist_ok=True)

    with open(output_path, "w", encoding="utf-8") as out:
        for test_id, test in TEST_CASES.items():
            # Build a prefixed ID like "TC1_<hash>" (deterministic by default)
            if use_random:
                stable_id = random_prefixed_id(test_id, total_len=id_total_len)
            else:
                stable_id = deterministic_prefixed_id(test_id, total_len=id_total_len)

            # Load base row
            bf.read_data(BASE_BATCH_ROW)

            # Unique IDs per customer
            bf.edit_field_by_name("CUSTOMER_SOURCE_UNIQUE_ID", stable_id)

            # Enforce CUSTOMER_SOURCE_REF_ID max 32 chars with _REF suffix
            max_len = 32
            ref_id = f"{stable_id[:max_len - 4]}_REF"
            bf.edit_field_by_name("CUSTOMER_SOURCE_REF_ID", ref_id)

            # Apply test-case-specific changes using filespec field names
            for field_name, new_value in test.get("changes", []):
                target = FIELD_NAME_MAP.get(field_name, field_name)
                if isinstance(target, list):
                    for t in target:
                        bf.edit_field_by_name(t, new_value)
                else:
                    bf.edit_field_by_name(target, new_value)

            # --- BEGIN: Auto-set CustomerTypeCode based on description ---
            desc = test.get("description", "")
            if desc.startswith("Personal customer"):
                bf.edit_field_by_name("CUSTOMER_TYPE_CODE", "P")
            elif desc.startswith("Corporate customer"):
                bf.edit_field_by_name("CUSTOMER_TYPE_CODE", "C")
            # --- END: Auto-set CustomerTypeCode based on description ---

            # --- Set CUSTOMER_CATEGORY_CODE: MANDATE_ -> RETAIL, else CONNECTED_PARTY ---
            if test_id.startswith("MANDATE_"):
                bf.edit_field_by_name("CUSTOMER_CATEGORY_CODE", "RETAIL")
            else:
                bf.edit_field_by_name("CUSTOMER_CATEGORY_CODE", "CONNECTED_PARTY")

            # Write one row per customer
            out.write(bf.dump_data() + "\n")


if __name__ == "__main__":
    # Adjust id_total_len to your system’s max length (e.g., 26 or 32)
    # Set use_random=True if you prefer non-deterministic IDs
    generate_and_write_test_rows(id_total_len=28, use_random=False)
