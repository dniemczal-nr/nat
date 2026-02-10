#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-263 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@Permission-OOTB
@snb_apps_93_1.3.0
@snb_apps_93_002

Feature:  Permissions - 179 - Tasks - Delegate

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can delegate a Daily Task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I wait here for: "1" seconds
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task if there is no Daily Task added on Daily Tasks Page
    And I access first Task by clicking Task description on Daily Tasks Page
    And I click element by id: "EIM_EditWeeklyTaskEIM_DelegateWeeklyTaskTo2"
    And I enter value: "%System%" to text field with Id: "EIM_searchEIMUser_2__EIM_searchEIMUser_userName_1"
    And I click button with label: "Search"
    And I click on link with text: "System User"
    Then I assert that task is delegate to "System User" on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task if there is no Weekly Task added on Weekly Tasks Page
    And I access first Weekly Task by clicking Task description on Weekly Tasks Page
    And I click element by id: "EIM_EditWeeklyTaskEIM_DelegateWeeklyTaskTo2"
    And I enter value: "%System%" to text field with Id: "EIM_searchEIMUser_2__EIM_searchEIMUser_userName_1"
    And I click button with label: "Search"
    And I click on link with text: "System User"
    Then I assert that task is delegate to "System User" on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task if there is no Overdue Task added on Overdue Tasks Page
    And I access first Overdue Task by clicking Task description on Overdue Tasks Page
    And I click element by id: "EIM_EditWeeklyTaskEIM_DelegateWeeklyTaskTo2"
    And I enter value: "%System%" to text field with Id: "EIM_searchEIMUser_2__EIM_searchEIMUser_userName_1"
    And I click button with label: "Search"
    And I click on link with text: "System User"
    Then I assert that task is delegate to "System User" on Daily Tasks Page
    Then I am logging out

    Examples:
      | user                       |
      | aml_investigator           |
      | aml_supervisor             |
      | payment_ops_investigator   |
      | payment_ops_supervisor     |
      | compliance_investigator    |
      | compliance_supervisor      |
      | ssu_investigator           |
      | ssu_supervisor             |
      | legal_supervisor           |
      | outgoing_coll_investigator |
      | outgoing_coll_supervisor   |
      | inward_lg_investigator     |
      | inward_lg_supervisor       |
      | incoming_coll_investigator |
      | incoming_coll_supervisor   |
      | import_lc_investigator     |
      | outward_lg_investigator    |
      | outward_lg_supervisor      |
      | export_lc_investigator     |
      | import_lc_supervisor       |
      | export_lc_supervisor       |