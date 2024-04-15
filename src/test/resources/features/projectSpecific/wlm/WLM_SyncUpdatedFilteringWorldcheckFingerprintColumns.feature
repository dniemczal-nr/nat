@all
@wlm
@P2
@WLM_SyncUpdatedFilteringWorldcheckFingerprintColumns

Feature: [WLM MERGE] Sync Updated filtering.worldcheck.fingerprint.columns with 'ALIAS' and 'SUB_CATEGORY' and 'WC_POSITION' columns changes.

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5768
  Scenario: Verification of value
    When I select menu option: "Administration->System->System Parameters" to call screen
    And I enter value: "filtering.worldcheck.fingerprint.columns" to text field: "PARAMETER_KEY"
    And I click button with label: "Submit"
    Then I see value: "FIRST_NAME|LAST_NAME|CITIZENSHIP|DOB_DATA|KEYWORD|ALIAS|SUB_CATEGORY|WC_POSITION" in field: " extraWide"
    And I logout from application