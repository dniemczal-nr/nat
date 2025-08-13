#mvn clean verify -Dcucumber.filter.tags="@PRO_314_Auto_Assign_Alerts_On_Selecting_Get_Next_Alert"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_314_Auto_Assign_Alerts_On_Selecting_Get_Next_Alert
@BHFSGEP-3695
@screenshot

Feature: Project Specific - 314 - Auto-assign alerts on selecting Get Next Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Auto-assign alerts on selecting Get Next Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I enter value: "test wlmsupervisor" to text field with ValueName: "USER_NAME"
    And I select value: "WLM Supervisor Group" from dropdown list with name: "USER_GROUP"
    And I click element by id: "Search"
    And I click on link navigate to Page
    Then I see group in subscribed to the following queues with text: "WLM L1 Group"
    And I am logging out
    When I log into NetReveal as "<wlml1 user>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click on link with text: "Alert Management"
    Then I see text: "test wlminvestigator" in: "sectionDetailRow  row-5 col-0  first-col"
    And I am logging out
    When I log into NetReveal as "<wlml2 user>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click on link with text: "Alert Management"
    Then I see text: "test-wlmsupervisor" in: "sectionDetailRow  row-5 col-0  first-col"

    Examples:
      | user  | wlml1 user           | wlml2 user         |
      | admin | test-wlminvestigator | test-wlmsupervisor |