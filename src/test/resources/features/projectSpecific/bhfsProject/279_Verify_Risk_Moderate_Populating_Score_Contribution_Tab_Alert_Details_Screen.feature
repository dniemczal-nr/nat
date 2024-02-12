#mvn clean verify -Dcucumber.filter.tags="@PRO_279_Verify_Risk_Moderate_Populating_Score_Contribution_Tab_Alert_Details_Screen"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_279_Verify_Risk_Moderate_Populating_Score_Contribution_Tab_Alert_Details_Screen
@BHFSGEP-7004
@screenshot

Feature: Project Specific - 279 - Verifying the risk "Moderate" populating in the Score Contributions tab of Alert details screen and Customer Summary screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verifying the risk "Moderate" populating in the Score Contributions tab of Alert details screen and Customer Summary screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD" from dropdown list with name: "DOMAIN_ID"
    And I enter value: "105" to text field with ValueName: "ALERT_SCORE_FROM"
    And I enter value: "152" to text field with ValueName: "ALERT_SCORE_TO"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see text: "High" in section: ""
    When I click element by text: "Adjust Risk"
    And I enter value: "-54" to text field with ValueName: "EXTERNAL_RISK_SCORE_CONTR"
    And I click element by id: "CDDBHFS__ManualRiskAdjustmentReason_tokenised_dropdown_CDDBHFS__ManuallyAdjustCustomerRiskPopUp_select_tokenised_chosen"
    And I select value: "Other" from multi-choice dropdown list with name: "EXTERNAL_RISK_FACTORS"
    And I enter value: "test" to text field with Id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUp__CDDBHFS_Comments"
    And I click element by id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUpCDDBHFS__ManuallyAdjustCustomerRiskSubmit10"
    And I wait for end of the processing
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click element with label: "Rescore"
    And I enter value: "test" to text field with Id: "CDD_RescoreCustomerPopUp__CDD_Comments"
    And I click element with label: "Submit"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click element with label: "[Alt+R] Refresh"
    Then I see text: "Moderate" in: "CDD Risk"
    When I click on link with text: "CDD Score History"
    Then I see text: "Moderate" in: "platformRedBackground cell_CDDBHFS_AlertBO_CDDRisk"

    Examples:
      | user  | id |
      | admin | c% |