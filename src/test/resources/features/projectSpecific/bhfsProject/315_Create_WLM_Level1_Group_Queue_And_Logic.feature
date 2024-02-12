#mvn clean verify -Dcucumber.filter.tags="@PRO_315_Create_WLM_Level1_Group_Queue_And_Logic"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_315_Create_WLM_Level1_Group_Queue_And_Logic
@BHFSGEP-3618
@screenshot

Feature: Project Specific - 315 - Create WLM Level 1 group queue and logic

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create WLM Level 1 group queue and logic
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I enter value: "test wlminvestigator" to text field with ValueName: "USER_NAME"
    And I select value: "WLM Investigation Group" from dropdown list with name: "USER_GROUP"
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
    When I log into NetReveal as "<aml user>"
    And I am on Main Menu
    And I click element by id: "menu-item_my_work_path"
    Then I do not see button with label: "Get Next Alert"

    Examples:
      | user  | wlml1 user           | aml user    |
      | admin | test-wlminvestigator | aml-test-l3 |