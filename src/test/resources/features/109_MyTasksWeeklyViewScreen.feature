#mvn clean verify -Dtags="@109" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@109
@MyTasksWeeklyViewScreen
@NetReveal
@Tasks
@MyTasks

Feature: 109 My Tasks Weekly View Screen

  Background:
    Given I open NetReveal Environment

  @109-1
    @ignore
    @P3
    @Functional
    @Positive
    @Workflows
    @Permissions
    @ActionAvailable
    @CreateNewTaskAction
  Scenario Outline: 109-1 Verify that <User> can perform the "Create New Task" action in the "<Section>" section on the My Tasks Weekly View screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I click on the "Create New Task" action button in the "<Section>" section on the My Tasks Weekly View screen
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | New task       |
      | Due Date Time | Today 23:59:00 |
    Then I assert that I see "CFG-20009 - Workflow action completed." success message
    And I assert that the title of the page contains: "EIM: My Tasks"
    And I am on Main Menu
    And I log out

    @EBE000320-3432
    Examples:
      | User               | Section   |
      | AML Read-Only role | Monday    |
      | AML Read-Only role | Tuesday   |
      | AML Read-Only role | Wednesday |
      | AML Read-Only role | Thursday  |
      | AML Read-Only role | Friday    |

  @109-2
    @ignore
    @Functional
    @Negative
    @Workflows
    @Permissions
    @ActionUnavailable
  Scenario Outline: 109-2 Verify that the "<User>" user cannot see the "<Action>" action button in the "<Section>" section on the My Tasks Weekly View screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    Then I assert that I cannot see the "<Action>" action button in the "<Section>" section on the My Tasks Weekly View screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Action          | Section   |
      | AML Read-Only Nordea Bank group | Create New Task | Monday    |
      | AML Read-Only Nordea Bank group | Mark as Done    | Monday    |
      | AML Read-Only Nordea Bank group | Mark as To Do   | Monday    |
      | AML Read-Only Nordea Bank group | Delete          | Monday    |
      | AML Read-Only Nordea Bank group | Create New Task | Tuesday   |
      | AML Read-Only Nordea Bank group | Mark as Done    | Tuesday   |
      | AML Read-Only Nordea Bank group | Mark as To Do   | Tuesday   |
      | AML Read-Only Nordea Bank group | Delete          | Tuesday   |
      | AML Read-Only Nordea Bank group | Create New Task | Wednesday |
      | AML Read-Only Nordea Bank group | Mark as Done    | Wednesday |
      | AML Read-Only Nordea Bank group | Mark as To Do   | Wednesday |
      | AML Read-Only Nordea Bank group | Delete          | Wednesday |
      | AML Read-Only Nordea Bank group | Create New Task | Thursday  |
      | AML Read-Only Nordea Bank group | Mark as Done    | Thursday  |
      | AML Read-Only Nordea Bank group | Mark as To Do   | Thursday  |
      | AML Read-Only Nordea Bank group | Delete          | Thursday  |
      | AML Read-Only Nordea Bank group | Create New Task | Friday    |
      | AML Read-Only Nordea Bank group | Mark as Done    | Friday    |
      | AML Read-Only Nordea Bank group | Mark as To Do   | Friday    |
      | AML Read-Only Nordea Bank group | Delete          | Friday    |