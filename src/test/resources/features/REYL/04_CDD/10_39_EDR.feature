#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-39 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Generated data expected from:
#   python_scripts/batch_data/GEP-39-edr.py
# Generated files used by this feature:
#   ./python_scripts/batch_data/out/CUSTOMERS_YYYYMMDD_GEP39_PRE.txt
#   ./python_scripts/batch_data/out/CUSTOMER_CUSTOMER_LINK_YYYYMMDD_GEP39.txt
#   ./testFiles/CDD/10-39/EDR_YYYYMMDD.txt
#   ./python_scripts/batch_data/out/EDR_YYYYMMDD_GEP39_MAP.json
# Based on DEL5 chapter 6.7 Event Driven Alerts (EDR)
# CCS and KYC trigger values are defined by the generated EDR_YYYYMMDD feed.

@REYL_CDD
@ISPREYLGEP-39
@ignore

Feature: 10 CDD - 39 - Event Driven Alerts (EDR)
  1. Load CUSTOMERS and CUSTOMER_CUSTOMER_LINKS. Close their alerts for half of them and finish due dilligence.
  2. Load EDR feed
  - KYC - alert created
  - CCS - alert
  - Both - alert with both triggers mentioned in the text
  3. Check for CRR changes - no changes should be observed
  4. Alert creation CCS
  - CP1 +m1 -m2; ccl->m3 => alert for m1 and m2, no alert for m3, no rescore for m2
  5. Alert creation KYC
  - CP2 ccl->m4 => alert for m4
  6. Alert creation CCS + KYC
  - CP3 +m1; ccl->m4 => alert for m1 and m4
  7. KYC negative
  - CP4 updated KYC "N" && CCL->m5 => no alert
  8. KYC/CCS from step 2 on open alerts
  - check for alerts updated
  AUX NOTES:
  - CP is category CONNECTED_PARTY, mandates is category RETAIL
  - We need to cover type P/C, orgunit codes.
  - Establish what happens when there mandate id is not in the database
  - Establish what happens when there is KYC update but no mandate is linked to the customer
  - We can close alerts by alert update feed
  STEPS TO IMPLEMENT:
  - PREPARE CUSTOMERS SCRIPT
  - PREPARE CUSTOMER_CUSTOMER_LINKS SCRIPT
  - CREATE FEEDS
  - CREATE EDR FEED DYNAMICALLY IN THE TESTS
  - IMPLEMENT STEPS
  - PREPARE EDR UNIT TESTS:
  - EMPTY
  - +, -, ++, +-, -- with mandates.

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test data
    Given I increment endofday by one for default orgunit
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./python_scripts/batch_data/out/CUSTOMERS_YYYYMMDD_GEP39_PRE.txt          |
      | ./python_scripts/batch_data/out/CUSTOMER_CUSTOMER_LINK_YYYYMMDD_GEP39.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish

  Scenario: Prepare alert closure for selected mandates
    Given I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I build massive closure feed for mandates and save it to "./testFiles/CDD/10-39/UPDATE_ALERT_YYYYMMDD.txt":
      | mandateCustomerId    |
      | G39_M_C_55_M5_9FCD7A |
      | G39_M_C_66_M6_C111ED |
    And I insert file "./testFiles/CDD/10-39/UPDATE_ALERT_YYYYMMDD.txt" as "UPDATE_ALERT_YYYYMMDD.txt" with correct end of day into default orgunit directory
    And I wait for the acquisition to finish

  Scenario: Load EDR Feed
    When I batch ingest file "./testFiles/CDD/10-39/EDR_YYYYMMDD.txt" as "EDR_YYYYMMDD.txt"

  @TC-129
  Scenario Outline: I verify the customer has open alert
    When The customer "<customerId>" has open alert in ODD
    And The customer "<customerId>" has no alerts in CDD
    And The customer "<customerId>" has no alerts in CDD_TL
    Examples:
      | customerId           |
      | G39_M_C_11_M1_E5052E |
      | G39_M_C_11_M2_A14A1E |
      | G39_M_C_44_M4_F0DF7B |

  @TC-130
  Scenario Outline: I verify the customer has no alerts
    When The customer "<customerId>" has no alerts in CDD
    And The customer "<customerId>" has no alerts in CDD_TL
    And The customer "<customerId>" has no alerts in ODD
    Examples:
      | customerId                 |
      | G39_CP_P_11_CCS_6B1123     |
      | G39_CP_C_44_KYC_00C42A     |
      | G39_CP_P_22_BOTH_8B4093    |
      | G39_CP_C_55_KYCN_02191A    |
      | G39_CP_P_33_NOLINK_D7058C  |
      | G39_CP_C_66_BADMID_453598  |
      | G39_CP_P_11_NONAML1_3ECE89 |
      | G39_CP_C_44_NONAML2_D7578F |
      | G39_M_C_11_M3_1F1A95       |
      | G39_M_C_55_M5_9FCD7A       |
      | G39_M_C_66_M6_C111ED       |

