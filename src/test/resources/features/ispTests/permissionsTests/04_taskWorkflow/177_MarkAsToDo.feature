#mvn clean verify -Dtags="@MarkTaskAsToDo" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@MarkTaskAsToDo

Feature:  Permissions - 177 - Tasks - Mark as To Do

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can mark a Daily Task as to do
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I mark first task as To Do
    Then I assert that task is marked as "To Do"

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |