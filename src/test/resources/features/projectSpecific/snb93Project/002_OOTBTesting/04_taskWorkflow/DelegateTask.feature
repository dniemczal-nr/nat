# DISABLED / REFACTORED:
# All tags below are commented out so this feature is NOT executed by any job.
# Its scenarios are now covered by:
#   04_taskWorkflow/TaskWorkflow.feature  (Feature: "OOTB - Tasks - Full Task Workflow ...")
# Kept for reference/history only.

#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@Permission-OOTB -Dheadless=false



#@snb_apps_93
#@Permission-OOTB
#@snb_apps_93_2.04.0
#@snb_apps_93_002

Feature:  Permissions - 179 - Tasks - Delegate

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can delegate a Daily Task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I wait here for: "1" seconds
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task on Daily Tasks Page
    And I access created Task by clicking Task description on Daily Tasks Page
    And I click element by id: "EIM_EditWeeklyTaskEIM_DelegateWeeklyTaskTo2"
    And I enter value: "%System%" to text field with Id: "EIM_searchEIMUser_2__EIM_searchEIMUser_userName_1"
    And I click button with label: "Search"
    And I click on link with text: "System User"
    Then I assert that task is delegate to "System User" on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task on Weekly Tasks Page
    And I access created Weekly Task by clicking Task description on Weekly Tasks Page
    And I click element by id: "EIM_EditWeeklyTaskEIM_DelegateWeeklyTaskTo2"
    And I enter value: "%System%" to text field with Id: "EIM_searchEIMUser_2__EIM_searchEIMUser_userName_1"
    And I click button with label: "Search"
    And I click on link with text: "System User"
    Then I assert that task is delegate to "System User" on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task on Overdue Tasks Page
    And I access created Overdue Task by clicking Task description on Overdue Tasks Page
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
      | legal_investigator         |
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
      | prescreening_investigator  |
      | prescreening_supervisor    |
      | fraud_investigator         |
      | fraud_supervisor           |

