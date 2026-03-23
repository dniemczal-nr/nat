#mvn clean verify -Dcucumber.filter.tags="@PRO_194_2-eye_4-eye_Review_Undertaken_by_Different_Users_WLM_Alerts"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_194_2-eye_4-eye_Review_Undertaken_by_Different_Users_WLM_Alerts
@BHFSGEP-5836
@screenshot

Feature: Project Specific - 194 - 2-eye and 4-eye review must be undertaken by different users - WLM alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 2-eye and 4-eye review must be undertaken by different users - WLM alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click icon button with hint: "Alert Audit Log"
    And I click element by id: "back"
    And I click element by id: "WLMBHFS_BatchMatchResult_ListMatches_Limited_EimInt_v47WLMBHFS_OutcomeAndReason25"
    And I select first checkbox on Outcome And Reason for SAN and PEP
    And I click element by id: "WLMBHFS_SimplyOutcomeAndReasonforPEPWLMBHFS_OutcomeAndReasonWA20"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"
    When I select multiple checkbox on Outcome And Reason for SAN and PEP
    And I click element by id: "WLMBHFS_SimplyOutcomeAndReasonforPEPWLMBHFS_MassOutcomePopUp10"
    And I select value: "Other" from dropdown list with name: "REASON_OUTCOME_ID_MASS"
    And I enter value: "Other" to text field with Id: "WLM_MultipleOutcomeActionSimply__WLM_Outcome_CommentMass"
    And I click element by id: "WLM_MultipleOutcomeActionSimplyWLM_SaveMassActionOutcomeSimply10"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"
    When I click element by id: "back"
    And I click icon button with hint: "Alert Audit Log"
    And I click element by id: "back"
    And I hove over element with title: "Assign"
    And I click element by id: "<confirm id>"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"
    When I click element by text: "Disprove"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"

    Examples:
      | user  | id                    | status id            | confirm id                         |
#      | admin | WSR220908000000332813 | Referred             | WLM__uCloseAlert(Referred)_EimInt  |
      | admin | WSR220930000000359141 | Suspected            | WLM__uCloseAlert(Suspected)_EimInt |
      | admin | WSB221010000000374326 | Awaiting Information | WLM__uCloseAlert(AI)_EimInt        |
#      | admin | WSR220923000000351035 | Reopened             | WLM__uCloseAlert(Reopened)_EimInt  |
