#mvn clean verify -Dcucumber.filter.tags="@PRO_317_Test_New_Lookup_Screens_From_BHFS_Administration_Group"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_317_Test_New_Lookup_Screens_From_BHFS_Administration_Group
@BHFSGEP-3792
@screenshot

Feature: Project Specific - 317 - Test new Lookup Screens from BHFS Administration Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test new Lookup Screens from BHFS Administration Group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues Priority List"
    And I see link with title: "Queue Name: WLM_L1_QUEUE"
    And I see link with title: "Queue Name: WLM_L2_QUEUE"
    And I click element by text: "<queue>"
    And I click element by text: "CA-Sanctions"
    And I do not see button with label: "Add"
    And I enter value: "6" to text field with ValueName: "LOOKUP_DESC"
    And I click element by id: "save"
    Then I see text: "6" in: "cell_EIMBHFS_Lookup_Desc"
    When I click element by text: "CA-Sanctions"
    And I enter value: "4" to text field with ValueName: "LOOKUP_DESC"
    And I click element by id: "save"
    Then I see text: "4" in: "cell_EIMBHFS_Lookup_Desc"
    And I am logging out
    When I log into NetReveal as "<other user>"
    And I am on Main Menu
    And I click element by id: "home_administration"
    And I click element by id: "home_administration_administration_queuing_and_routing"
    Then I do not see button with label: "Manage Queues Priority List"

    Examples:
      | user  | queue        | other user         |
      | admin | WLM_L1_QUEUE | test-cddsupervisor |
      | admin | WLM_L2_QUEUE | test-cddsupervisor |