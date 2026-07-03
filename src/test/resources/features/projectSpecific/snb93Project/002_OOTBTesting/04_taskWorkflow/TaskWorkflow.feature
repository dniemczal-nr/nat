#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@Permission-OOTB -Dheadless=false

# Refactored: merges 6 task features into a single scenario per user.
# This removes the double-work of 6 separate logins/navigations per user and re-uses a single
# created task for the non-destructive actions (create -> update -> mark to do -> delegate),
# while destructive actions (mark as done, delete) each get a fresh task to keep the workflow valid.
#
# This feature REPLACES the following feature files (kept in place, but with ALL their tags
# commented out so they are no longer executed by any job):
#   - CreateTask.feature    -> "OOTB - Tasks - Create Task"
#   - UpdateTask.feature    -> "Permissions - 178 - Tasks - Update"
#   - MarkAsToDo.feature    -> "Permissions - 177 - Tasks - Mark as To Do"
#   - DelegateTask.feature  -> "Permissions - 179 - Tasks - Delegate"
#   - MarkAsDone.feature    -> "Permissions - 174 - Tasks - Mark as Done"
#   - DeleteTask.feature    -> "Permissions - 175 - Tasks - Delete Task"

@snb_apps_93
@Permission-OOTB
@Permission-OOTBCreateTask
@Permission-OOTBMarkToDo
@Permission-OOTB_MarkAsDoneRef
@snb_apps_93_2.06.0
@snb_apps_93_002

Feature:  OOTB - Tasks - Full Task Workflow (Create, Update, Mark To Do, Delegate, Mark Done, Delete)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking full task lifecycle for user with OOTB task permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu

    # ---------------- Daily tasks ----------------
    And I open menu item: "My Work->My Tasks->Daily View"
    # Create + assert
    And I create a new Daily Task on Daily Tasks Page
    Then I assert that new Daily Task is created on Daily Tasks Page
    # Update the same task
    And I access created Task by clicking Task description on Daily Tasks Page
    And I update Task description on Daily Tasks Page
    Then I assert that task description contains text entered during updating on Daily Tasks Page
    # Mark the same task as To Do
    And I mark created task as To Do on Daily Tasks Page
    Then I assert that created task is marked as "To Do" on Daily Tasks Page
    # Delegate the same task
    And I access created Task by clicking Task description on Daily Tasks Page
    And I click element by id: "EIM_EditWeeklyTaskEIM_DelegateWeeklyTaskTo2"
    And I enter value: "%System%" to text field with Id: "EIM_searchEIMUser_2__EIM_searchEIMUser_userName_1"
    And I click button with label: "Search"
    And I click on link with text: "System User"
    Then I assert that task is delegate to "System User" on Daily Tasks Page
    # Mark as done (fresh task - destructive)
    And I create a new Daily Task on Daily Tasks Page
    And I mark created task as done on Daily Tasks Page
    Then I assert that created task is marked as "Done" on Daily Tasks Page
    # Delete (fresh task - destructive)
    And I create a new Daily Task on Daily Tasks Page
    And I delete created task using trash icon on Daily Task Page
    Then I assert that created task is deleted on Daily Task Page

    # ---------------- Weekly tasks ----------------
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    # Create + assert
    And I create a new Weekly Task on Weekly Tasks Page
    Then I assert that new Weekly Task is created on Weekly Tasks Page
    # Update the same task
    And I access created Weekly Task by clicking Task description on Weekly Tasks Page
    And I update Weekly Task description on Weekly Tasks Page
    Then I assert that first Weekly task description contains text entered during updating on Weekly Tasks Page
    # Mark the same task as To Do
    And I mark created Weekly task as To Do on Weekly Tasks Page
    Then I assert that created Weekly Task is marked as "To Do" on Weekly Tasks Page
    # Delegate the same task
    And I access created Weekly Task by clicking Task description on Weekly Tasks Page
    And I click element by id: "EIM_EditWeeklyTaskEIM_DelegateWeeklyTaskTo2"
    And I enter value: "%System%" to text field with Id: "EIM_searchEIMUser_2__EIM_searchEIMUser_userName_1"
    And I click button with label: "Search"
    And I click on link with text: "System User"
    Then I assert that task is delegate to "System User" on Daily Tasks Page
    # Mark as done (fresh task - destructive)
    And I create a new Weekly Task on Weekly Tasks Page
    And I mark created Weekly task as done on Weekly Tasks Page
    Then I assert that created Weekly Task is marked as "Done" on Weekly Tasks Page
    # Delete (fresh task - destructive)
    And I create a new Weekly Task on Weekly Tasks Page
    And I delete created task using trash icon on Weekly Task Page
    Then I assert that created task is deleted on Weekly Task Page

    # ---------------- Overdue tasks ----------------
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    # Create + assert
    And I create a new Overdue Task on Overdue Tasks Page
    Then I assert that new Overdue Task is created on Overdue Tasks Page
    # Update the same task
    And I access created Overdue Task by clicking Task description on Overdue Tasks Page
    And I update Overdue Task description on Overdue Tasks Page
    Then I assert that first Overdue task description contains text entered during updating on Overdue Tasks Page
    # Mark the same task as To Do
    And I mark created Overdue task as To Do on Overdue Tasks Page
    Then I assert that created Overdue Task is marked as "To Do" on Overdue Tasks Page
    # Delegate the same task
    And I access created Overdue Task by clicking Task description on Overdue Tasks Page
    And I click element by id: "EIM_EditWeeklyTaskEIM_DelegateWeeklyTaskTo2"
    And I enter value: "%System%" to text field with Id: "EIM_searchEIMUser_2__EIM_searchEIMUser_userName_1"
    And I click button with label: "Search"
    And I click on link with text: "System User"
    Then I assert that task is delegate to "System User" on Daily Tasks Page
    # Mark as done (fresh task - destructive)
    And I create a new Overdue Task on Overdue Tasks Page
    And I mark created overdue task as done on Overdue Tasks Page
    Then I assert that created task is deleted on Overdue Task Page
    # Delete (fresh task - destructive)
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



