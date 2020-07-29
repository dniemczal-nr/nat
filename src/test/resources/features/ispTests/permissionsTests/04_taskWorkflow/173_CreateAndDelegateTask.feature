#mvn clean verify -Dtags="@CreateAndDelegateTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@CreateAndDelegateTask

Feature:  Permissions - 173 - Tasks - Create and Delegate Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create a Daily Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Daily View"
    And I create and delegate to "ISP Quality Assurance Local" new Daily Task on Delegated Task Page
    Then I assert that new Daily Task is created on Delegated Task Page
    And I access specified Task by clicking Task description on Delegated Task Page
    Then I assert that Task is delegated to "ISP Quality Assurance Local" on Delegated Task Page

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |