#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-263 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@Permission-OOTB
@snb_apps_93_1.3.0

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
      | user                     | actionUser                               |
      | aml_investigator         | SNB AML Investigator Test                |
      | aml_supervisor           | SNB AML Supervisor Test                  |
      | payment_ops_investigator | SNB Payment Operations Investigator Test |