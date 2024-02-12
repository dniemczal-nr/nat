#mvn clean verify -Dcucumber.filter.tags="@PRO_170_QCWLMAlert_Updates_To_Assign_Workflow_Action"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_170_QCWLMAlert_Updates_To_Assign_Workflow_Action
@BHFSGEP-5375
@screenshot

Feature: Project Specific - 170 - QC WLM Alert - updates to Assign workflow action (new reason, mandatory comment)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: QC WLM Alert - updates to Assign workflow action (new reason, mandatory comment)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "<key actions>"
    And I see value: "Assign" in field: "textbutton left" in section name: "<key actions>"
    When I click element by text: "Assign"
    And I enter value: "test wlminvestigator" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I select value: "WLM Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I select value: "Suspected - Alert to be referred for further investigation" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in: "ab-notification error"
    When I enter value: "test" to text field with Id: "WLMBHFS__ReasonAndCommentEdit__WLMBHFS_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    Then I see link with text: "<key actions>"
    And I see value: "Assign" in field: "textbutton left" in section name: "<key actions>"
    When I click element by text: "Assign"
    And I enter value: "test wlmsupervisor" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I select value: "WLM Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I select value: "Suspected - Alert to be referred for further investigation" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in: "ab-notification error"
    When I enter value: "test" to text field with Id: "WLMBHFS__ReasonAndCommentEdit__WLMBHFS_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Assign" in: " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in: " PERFORMED_BY"
    And I see text: "New" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "New" in: " TO_STATUS_RESOURCE_KEY"
    And I see text: "Suspected - Alert to be referred for further investigation" in: " REASON_RESOURCE_KEY"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I click element by id: "WLMBHFS_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    #And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I select value: "New" from multi-choice dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I wait here for: "6" seconds
    And I wait for end of the processing
    And I select first checkbox on Alert Details Page
    And I hove over element with title: "Key Actions"
    And I click element with label: "Sanctions & PEP"
    And I select value: "Assign" from dropdown list with name: "ACTION_CODE"
    And I select value: "Suspected - Alert to be referred for further investigation" from dropdown list with name: "REASON_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    And I enter value: "test wlmsupervisor" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I select value: "WLM Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I select value: "Suspected - Alert to be referred for further investigation" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in: "ab-notification error"
    When I enter value: "test" to text field with Id: "WLMBHFS__ReasonAndCommentEdit__WLMBHFS_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user               | id | performed by       | status | key actions      |
      | test-wlmsupervisor |    | test-wlmsupervisor | New    | New: Key Actions |