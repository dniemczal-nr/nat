#mvn clean verify -Dcucumber.filter.tags="@PRO_262_ID&V_Workflows_Status_Change_From_Linked_To_Closed" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_262_ID&V_Workflows_Status_Change_From_Linked_To_Closed
@BHFSGEP-6667
@screenshot

Feature: Project Specific - 262 - ID&V Workflows: Status change from Closed - IDV Review Failed to Linked via 'Link to New Case' (Mass Action) (Customer screen)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ID&V Workflows: Status change from Closed - IDV Review Failed to Linked via 'Link to New Case' (Mass Action) (Customer screen)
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
    And I click element by id: "Search"
    And I select the first available link on customer All Alerts Page
    And  I click on link with text: "Alerts"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "CDDIDV%"
    And I click on link in row: "1" in field " ALERT_IDENTIFIER" in section id: "EIMBHFS_CustomerAlerts_AllAlerts_interactiveListTable_saveDialog"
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
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I click icon button with hint: "Alert Audit Log"

    Examples:
      | user               | id   |
      | test-cddsupervisor | CDD% |