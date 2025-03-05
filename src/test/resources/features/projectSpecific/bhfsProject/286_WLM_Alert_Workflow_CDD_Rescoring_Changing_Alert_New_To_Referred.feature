#mvn clean verify -Dcucumber.filter.tags="@PRO_286_WLM_Alert_Workflow_CDD_Rescoring_Changing_Alert_New_To_Referred"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_286_WLM_Alert_Workflow_CDD_Rescoring_Changing_Alert_New_To_Referred
@BHFSGEP-7461
@screenshot

Feature: Project Specific - 286- WLM Alert workflow - CDD rescoring after changing Alert's status from New to Referred (single)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM Alert workflow - CDD rescoring after changing Alert's status from New to Referred (single)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "WLMBHFS_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I wait here for: "2" seconds
    And I select the first available alert on All Alerts Page
    Then I see link with text: "New: Key Actions"
    And I see value: "Refer" in field: "textbutton left" in section name: "New: Key Actions"
    When I click element by id: "WLM__uReferSingleAlert(New)_EimInt"
    And I enter value: "WLM L4" to text field with ValueName: "USER_NAME"
    And I select value: "WLM L4 Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I enter value: "test" to text field with ValueName: "COMMENT"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I am logging out
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I enter value: "WLM L4" to text field with ValueName: "allAlerts.ASSIGNED_TO"
    And I click element by id: "EIMBHFS_AlertsSearch__EIMBHFS_SearchAlertLastUpdate__FROM"
    And I click button with label: "Today"
    And I enter value: "01/05/2009" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Referred" from dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "CDD Risk"
    Then I see text: "There is an active WLM alert associated with the customer." in: "cell_CDD_ContributionInfo_1"
    And I see text: "200" in: "cell_CDD_ContributionScore_1"
    When I click element by text: "Adjust Risk"
    And I enter value: "-100" to text field with ValueName: "EXTERNAL_RISK_SCORE_CONTR"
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
    Then I see text: "There is an active WLM alert associated with the customer." in: "cell_CDD_ContributionInfo_1"
    And I see text: "200" in: "cell_CDD_ContributionScore_1"

    Examples:
      | user                 | id |
      | test-wlminvestigator | W% |