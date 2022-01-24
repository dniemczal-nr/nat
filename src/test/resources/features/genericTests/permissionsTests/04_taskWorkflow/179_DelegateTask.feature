#mvn clean verify -Dcucumber.filter.tags="@GEN_179_DelegateTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

  #Sort by newest not working - (creating workaround for weekly view will take long time - TODO )

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@GEN_179_DelegateTask
@ignore

Feature:  Permissions - 179 - Tasks - Delegate

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can delegate a Daily Task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task if there is no Daily Task added on Daily Tasks Page
    And I access first Task by clicking Task description on Daily Tasks Page
    And I delegate Task to "<actionUser>" on Daily Tasks Page
    Then I assert that task is delegate to "<actionUser>" on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task if there is no Weekly Task added on Weekly Tasks Page
    And I access first Weekly Task by clicking Task description on Weekly Tasks Page
    And I delegate Weekly Task to "<actionUser>" on Weekly Tasks Page
    Then I assert that Weekly task is delegate to "<actionUser>" on Weekly Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task if there is no Overdue Task added on Overdue Tasks Page
    And I access first Overdue Task by clicking Task description on Overdue Tasks Page
    And I delegate Overdue Task to "<actionUser>" on Overdue Tasks Page
    Then I assert that Overdue task is delegate to "<actionUser>" on Overdue Tasks Page

    Examples:
      | user                       | actionUser       |
      | admin                      | AML Investigator |
      | test_analyste_lab          | AML Investigator |
      | test_auditeur              | AML Investigator |
      | test_administrateur_metier | AML Investigator |
      | test_administrateur_it     | AML Investigator |