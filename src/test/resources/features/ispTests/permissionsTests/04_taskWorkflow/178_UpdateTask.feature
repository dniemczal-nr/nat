#mvn clean verify -Dtags="@UpdateTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@UpdateTask

Feature:  Permissions - 178 - Tasks - Update

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update a Daily Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I access first Task by clicking Task description
    And I update Task description
    Then I assert that task description contains text entered during updating

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
