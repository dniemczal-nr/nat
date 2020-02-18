#mvn clean verify -Dtags="@AML_EIM_WORKFLOW_ACTION_4_4_1_OVERDUE_VIEW" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@ignore

Feature: EIM Workflow 4.4 - Task - Permissions

  Background:
    Given I open NetReveal Environment

  @AML_EIM_WORKFLOW_ACTION_4_4_1
    @AML_EIM_WORKFLOW_ACTION_4_4_1_DAILY_VIEW
  Scenario Outline: Checking if user with permissions can create a Daily Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task
    Then I assert that new Daily Task is created

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_1
    @AML_EIM_WORKFLOW_ACTION_4_4_1_WEEKLY_VIEW
  Scenario Outline: Checking if user with permissions can create a Weekly Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task
    Then I assert that new Weekly Task is created

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_1
    @AML_EIM_WORKFLOW_ACTION_4_4_1_OVERDUE_VIEW
  Scenario Outline: Checking if user with permissions can create a Overdue Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task
    Then I assert that new Overdue Task is created

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_3
    @AML_EIM_WORKFLOW_ACTION_4_4_3_DAILY_VIEW
  Scenario Outline: Checking if user with permissions can mark a Daily Task as done
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I mark first task as done
    Then I assert that task is marked as "Done"

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_3
    @AML_EIM_WORKFLOW_ACTION_4_4_3_WEEKLY_VIEW
  Scenario Outline: Checking if user with permissions can mark a Weekly Task as done
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I mark first Weekly task as done
    Then I assert that first Weekly Task marked as "Done"

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_3
    @AML_EIM_WORKFLOW_ACTION_4_4_3_OVERDUE_VIEW
  Scenario Outline: Checking if user with permissions can mark a Overdue Task as done
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I am getting task description from first available task on Overdue Task Page
    And I mark first overdue to do task as done
    Then I assert that task is deleted on Overdue Task Page

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_4
    @AML_EIM_WORKFLOW_ACTION_4_4_4_DAILY_VIEW
  Scenario Outline: Checking if user with permissions can delete a Daily Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I am getting task description from first available task on Daily Task Page
    And I delete first task using trash icon on Daily Task Page
    Then I assert that task is deleted on Daily Task Page

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_4
    @AML_EIM_WORKFLOW_ACTION_4_4_4_WEEKLY_VIEW
  Scenario Outline: Checking if user with permissions can delete a Weekly Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I am getting task description from first available task on Weekly Task Page
    And I delete first task using trash icon on Weekly Task Page
    Then I assert that task is deleted on Weekly Task Page

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_4_4
    @AML_EIM_WORKFLOW_ACTION_4_4_4_OVERDUE_VIEW
  Scenario Outline: Checking if user with permissions can delete a Overdue Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I am getting task description from first available task on Overdue Task Page
    And I delete first task using trash icon on Overdue Task Page
    Then I assert that task is deleted on Overdue Task Page

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_6
    @AML_EIM_WORKFLOW_ACTION_4_4_6_DAILY_VIEW
  Scenario Outline: Checking if user with permissions can mark a Daily Task as to do
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I mark first task as To Do
    Then I assert that task is marked as "To Do"

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_6
    @AML_EIM_WORKFLOW_ACTION_4_4_6_WEEKLY_VIEW
  Scenario Outline: Checking if user with permissions can mark a Weekly Task as to do
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I mark first Weekly task as To Do
    Then I assert that first Weekly Task marked as "To Do"

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_6
    @AML_EIM_WORKFLOW_ACTION_4_4_6_OVERDUE_VIEW
  Scenario Outline: Checking if user with permissions can mark a Overdue Task as to do
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I mark first Overdue task as To Do
    Then I assert that first Overdue Task marked as To Do

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_7
    @AML_EIM_WORKFLOW_ACTION_4_4_7_DAILY_VIEW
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
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_7
    @AML_EIM_WORKFLOW_ACTION_4_4_7_WEEKLY_VIEW
  Scenario Outline: Checking if user with permissions can update a Weekly Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I access first Weekly Task by clicking Task description
    And I update first Weekly Task description
    Then I assert that first Weekly task description contains text entered during updating

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_7
    @AML_EIM_WORKFLOW_ACTION_4_4_7_OVERDUE_VIEW
  Scenario Outline: Checking if user with permissions can update a Overdue Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I access first Overdue Task by clicking Task description
    And I update first Overdue Task description
    Then I assert that first Overdue task description contains text entered during updating

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_8
    @AML_EIM_WORKFLOW_ACTION_4_4_8_DAILY_VIEW
  Scenario Outline: Checking if user with permissions can delegate a Daily Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I access first Task by clicking Task description
    And I delegate Task to "ISP AML Analyst" for "<user>"
    Then I assert that task is delegate to "ISP AML Analyst" for "<user>"

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_8
    @AML_EIM_WORKFLOW_ACTION_4_4_8_WEEKLY_VIEW
  Scenario Outline: Checking if user with permissions can delegate a Weekly Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I access first Weekly Task by clicking Task description
    And I delegate Weekly Task to "ISP AML Analyst" for "<user>"
    Then I assert that Weekly task is delegate to "ISP AML Analyst" for "<user>"

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_EIM_WORKFLOW_ACTION_4_4_8
    @AML_EIM_WORKFLOW_ACTION_4_4_8_OVERDUE_VIEW
  Scenario Outline: Checking if user with permissions can delegate a Overdue Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I access first Overdue Task by clicking Task description
    And I delegate Overdue Task to "ISP AML Analyst" for "<user>"
    Then I assert that Overdue task is delegate to "ISP AML Analyst" for "<user>"

    Examples:
      | user                           |
      | admin                          |
      | aml_officer                    |
      | aml_analyst                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |