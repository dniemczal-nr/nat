#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@REYL_CDD
@ISPREYLGEP-33
@ignore

Feature: REYL To be Reviewed Flag tests
  Test scope:
  - Verify CUSTOMER_DYNAMIC.TO_BE_REVIEWED_FLAG is configured
  - Change to 'Y' on NRD expiry
  - Change to 'N' on alert closure
  - Change to 'Y' for customers linked to mandate with new alert
  - Change to 'Y' for fingerprinted customers with relevant role links
  - CDD workflow cannot proceed if real customer has links to mandate with TO_BE_REVIEWED_FLAG = 'Y'

  ###########################################################################
  # SCENARIO 1 - FLAG CONFIGURATION
  ###########################################################################

  @TC-015
  Scenario: Verify TO_BE_REVIEWED_FLAG column is present and configured in CUSTOMER_DYNAMIC
    Then I verify the to be reviewed flag column is present in customer_dynamic

  ###########################################################################
  # SCENARIO 2 - NRD EXPIRY SETS FLAG TO 'Y'
  ###########################################################################

  @TC-016
  Scenario: Verify to be reviewed flag is set to 'Y' on NRD expiry
    Given I save the current timestamp from the database
    When I update next review date to past for customer "CUSTOMER_NRD_EXPIRY_ID"
    And I wait for the batch job "NRD_EXPIRY_JOB" to run
    Then I verify the to be reviewed flag is "Y" for customer "CUSTOMER_NRD_EXPIRY_ID"

  ###########################################################################
  # SCENARIO 3 - ALERT CLOSURE SETS FLAG TO 'N'
  ###########################################################################

  @TC-017
  Scenario: Verify to be reviewed flag is set to 'N' on CDD alert closure
    Given I verify the to be reviewed flag is "Y" for customer "CUSTOMER_ALERT_CLOSURE_ID"
    And I save the current timestamp from the database
    When I close the active CDD alert for customer "CUSTOMER_ALERT_CLOSURE_ID"
    And I wait for the batch job "ALERT_CLOSURE_JOB" to run
    Then I verify the to be reviewed flag is "N" for customer "CUSTOMER_ALERT_CLOSURE_ID"

  ###########################################################################
  # SCENARIO 4 - MANDATE WITH NEW ALERT SETS FLAG TO 'Y' FOR LINKED CUSTOMERS
  # Data driven - post background we should have alerts present already #####
  ###########################################################################

  @TC-018
  Scenario: Verify to be reviewed flag is set to 'Y' for customers linked to mandate with new alert
    When I verify the to be reviewed flag is "Y" for customer "CUSTOMER_LINKED_TO_MANDATE_ID"

  ###########################################################################
  # SCENARIO 5 - FINGERPRINTED CUSTOMERS WITH RELEVANT ROLE LINKS SET FLAG TO 'Y'
  ###########################################################################

  @TC-019
  Scenario: Verify to be reviewed flag is set to 'Y' for fingerprinted customers with relevant role links
    Given I save the current timestamp from the database
    When I link customer "CUSTOMER_FINGERPRINT_ID" to mandate "MANDATE_FINGERPRINT_ID" with CCS role "AML_ROLE"
    And I wait for the batch job "CCS_PROCESSING_JOB" to run
    Then I verify the to be reviewed flag is "Y" for customer "CUSTOMER_FINGERPRINT_ID"

  ###########################################################################
  # SCENARIO 6 - CDD WORKFLOW BLOCKED WHEN LINKED MANDATE HAS FLAG 'Y'
  ###########################################################################

  @TC-020
  Scenario: CDD workflow cannot proceed if real customer has links to mandate with TO_BE_REVIEWED_FLAG = 'Y'
    Given I set the to be reviewed flag to "Y" for customer "MANDATE_BLOCKED_ID"
    Then I verify the CDD workflow is blocked for customer "REAL_CUSTOMER_ID" linked to mandate "MANDATE_BLOCKED_ID"
