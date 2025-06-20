#mvn clean verify -Dcucumber.filter.tags="@GEN_178_UpdateTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

    #Sort by newest not working - (creating workaround for weekly view will take long time - TODO )

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsTask
@All
@GEN_178_UpdateTask
@ignore
@NetRevealOOTB

Feature:  Permissions - 178 - Tasks - Update

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update a Daily Task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task if there is no Daily Task assigned to "<actionUser>" added on Daily Tasks Page
    And I access first Task assigned to "<actionUser>" by clicking Task description on Daily Tasks Page
    And I update Task description on Daily Tasks Page
    Then I assert that task description contains text entered during updating on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task on Weekly Tasks Page
    And I access remembered Weekly Task by clicking Task description on Weekly Tasks Page
    And I update Weekly Task description on Weekly Tasks Page
    Then I assert that first Weekly task description contains text entered during updating on Weekly Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task if there is no Overdue Task assigned to "<actionUser>" added on Overdue Tasks Page
    And I access first Overdue Task assigned to "<actionUser>" by clicking Task description on Overdue Tasks Page
    And I update Overdue Task description on Overdue Tasks Page
    Then I assert that first Overdue task description contains text entered during updating on Overdue Tasks Page

    Examples:
      | user                 | actionUser           |
      | admin                | System User          |
      | test-wlminvestigator | test wlminvestigator |
      | test-wlmsupervisor   | test wlmsupervisor   |
      | test-cddinvestigator | test cddinvestigator |
      | test-cddsupervisor   | test cddsupervisor   |