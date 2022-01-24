#mvn clean verify -Dcucumber.filter.tags="@GEN_173_CreateAndDelegateTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

  #Sort by newest not working - (creating workaround for weekly view will take long time - TODO )

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@GEN_173_CreateAndDelegateTask
@ignore

Feature:  Permissions - 173 - Tasks - Create and Delegate Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create a Daily Task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Daily View"
    And I create and delegate to "<actionUser>" new Daily Task on Delegated Task Daily Page
    Then I assert that new Daily Task is created on Delegated Task Daily Page
    When I access specified Task by clicking Task description on Delegated Task Daily Page
    Then I assert that Task is delegated to "<actionUser>" on Delegated Task Daily Page
    When I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Weekly View"
    And I create and delegate to "<actionUser>" new Weekly Task on Delegated Task Weekly Page
    Then I assert that new Weekly Task is created on Delegated Task Weekly Page
    When I access specified Task by clicking Task description on Delegated Task Weekly Page
    Then I assert that Task is delegated to "<actionUser>" on Delegated Task Weekly Page
    When I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Overdue"
    And I create and delegate to "<actionUser>" new Overdue Task on Delegated Task Overdue Page
    Then I assert that new Overdue Task is created on Delegated Task Overdue Page
    When I access specified Task by clicking Task description on Delegated Task Overdue Page
    Then I assert that Task is delegated to "<actionUser>" on Delegated Task Overdue Page

    Examples:
      | user                       | actionUser       |
      | admin                      | AML Investigator |
      | test_analyste_lab          | AML Investigator |
      | test_auditeur              | AML Investigator |
      | test_administrateur_metier | AML Investigator |
      | test_administrateur_it     | AML Investigator |