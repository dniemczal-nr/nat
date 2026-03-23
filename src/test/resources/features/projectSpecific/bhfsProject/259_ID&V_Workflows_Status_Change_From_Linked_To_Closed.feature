#mvn clean verify -Dcucumber.filter.tags="@PRO_259_ID&V_Workflows_Status_Change_From_Linked_To_Closed" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_259_ID&V_Workflows_Status_Change_From_Linked_To_Closed
@BHFSGEP-3254
@screenshot

Feature: Project Specific - 259 - ID&V Workflows: Status change from Linked to Closed - IDV Review Failed via 'Unlink' Case Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ID&V Workflows: Status change from Linked to Closed - IDV Review Failed via 'Unlink' Case Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Closed-IDV Review Failed" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Closed-IDV Review Failed: Key Actions"
    And I see value: "Link to New Case" in field: "textbutton left" in section name: "Closed-IDV Review Failed: Key Actions"
    When I click element by id: "BHFSIDV__uLinkToNewCase"
    And I select value: "Doubt Present" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit_GetNextAlert_LinkAlToCase__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click element by id: "Save"
    And I enter value: "Beast Create IDV Case" to text field with Id: "EIM_CreateCase_1__EIM_NameCreateCase"
    And I enter value: "Beast Create IDV Case" to text field with ValueName: "CASE_DESCRIPTION"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click element by id: "Continue"
    And I enter value: "28/02/2027" to text field with ValueName: "DUE_DATE"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Linked (IDV): Key Actions"
    And I see value: "Unlink" in field: "textbutton left" in section name: "Linked (IDV): Key Actions"
    When I click element by id: "BHFSIDV__uUnlinkAlert"
    And I select value: "Creation of a Specific Case" from dropdown list with name: "REASON_CODE"
    And I select value: "Irrelevant Regroupment" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "Comment is mandatory" in: "ab-notification warning"
    When I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user               | id   |
      | test-cddsupervisor | CDD% |