#mvn clean verify -Dtags="@111" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@111
@MyDelegatedTasksDailyViewScreen
@NetReveal
@Tasks
@MyDelegatedTasks

Feature: 111 My Delegated Tasks Daily View Screen

  Background:
    Given I open NetReveal Environment

  @111-1
    @ignore
    @P3
    @Functional
    @Positive
    @Workflows
    @Permissions
    @ActionAvailable
    @CreateNewTaskAction
  Scenario Outline: 111-1 Verify that <User> can perform the "Create New Task" action on the My Delegated Tasks Daily View screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Daily View"
    And I click on the "Create New Task" action button on the My Delegated Tasks Daily View screen
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | New task       |
      | Due Date Time | Today 23:59:00 |
    And I search for a user with name: "AML Investigator" on the Delegate Task To screen
    And I select the first user in the Matching Users section on the Delegate Task To screen
    Then I assert that I see "CFG-20009 - Workflow action completed." success message
    And I assert that the title of the page contains: "EIM: My Delegated Tasks"
    And I am on Main Menu
    And I log out

    @EBE000320-3432
    Examples:
      | User               |
      | AML Read-Only role |

  @111-2
    @ignore
    @Functional
    @Negative
    @Workflows
    @Permissions
    @ActionUnavailable
  Scenario Outline: 111-2 Verify that the "<User>" user cannot see the "<Action>" action button on the My Delegated Tasks Daily View screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Daily View"
    Then I assert that I cannot see the "<Action>" action button on the My Delegated Tasks Daily View screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Action          |
      | AML Read-Only Nordea Bank group | Create New Task |
      | AML Read-Only Nordea Bank group | Mark as Done    |
      | AML Read-Only Nordea Bank group | Mark as To Do   |
      | AML Read-Only Nordea Bank group | Delete          |