# DISABLED / REFACTORED:
# All tags below are commented out so this feature is NOT executed by any job.
# Its scenarios are now covered by:
#   04_taskWorkflow/TaskWorkflow.feature  (Feature: "OOTB - Tasks - Full Task Workflow ...")
# Kept for reference/history only.

#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@Permission-OOTB -Dheadless=false



#@snb_apps_93
#@Permission-OOTB
#@snb_apps_93_2.04.0
#moving to 003 for time saving
#@snb_apps_93_003

Feature:  Permissions - 175 - Tasks - Delete Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Delete a Daily Task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task on Daily Tasks Page
    And I delete created task using trash icon on Daily Task Page
    Then I assert that created task is deleted on Daily Task Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task on Weekly Tasks Page
    And I delete created task using trash icon on Weekly Task Page
    Then I assert that created task is deleted on Weekly Task Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task on Overdue Tasks Page
    And I delete created task using trash icon on Overdue Task Page
    Then I assert that created task is deleted on Overdue Task Page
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
      | import_lc_supervisor       |
      | export_lc_investigator     |
      | export_lc_supervisor       |
      | prescreening_investigator  |
      | prescreening_supervisor    |
      | fraud_investigator         |
      | fraud_supervisor           |

