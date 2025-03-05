#mvn clean verify -Dcucumber.filter.tags="@PRO_303_Navigation_Wrong_Alert_A_After_Completing_AssigntoMe_Workflow_Action_ID&V_Alert_B"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_303_Navigation_Wrong_Alert_A_After_Completing_AssigntoMe_Workflow_Action_ID&V_Alert_B
@BHFSGEP-3077
@screenshot

Feature: Project Specific - 303 - Navigation to wrong Alert A after completing 'Assign to Me' workflow action on ID&V Alert B

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Navigation to wrong Alert A after completing 'Assign to Me' workflow action on ID&V Alert B
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New (IDV)" from dropdown list with name: "STATUS_ID"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    Then I see links with text: "Assign to me"
    When I select the first available alert on All Alerts Page
    Then I see link with text: "New (IDV): Key Actions"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "Alerts"
    And I clear and enter with alertid: "C%"
    Then I see link with text: "Assign to me"
    When I click on link with text: "Assign to me"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "Alerts"
    And I click on link with text: "Open CDD/KYC Alerts"
    Then I see link with text: "Assign to me"
    When I click on link with text: "Summary"
    And I click on Alert button on Summary Page
    Then I see link with text: "Assign to me"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "New (IDV): Key Actions"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select the first available link on customer All Alerts Page
    And I click element by id: "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_GoToAlertDetails110_spanicon"
    And I click element by id: "BHFSIDV__uAssignToMe(FromNewToUnderInvestigation)"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user  | id |
      | admin | c% |