#mvn clean verify -Dtags="@TC467195" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowAddNote
Feature: Add Note - Adding note to alert on Alert Details
  As different users
  I want to be able to add note to Alert on Alert Details from Home Page -> Alert Details
  So that all values will be populated in audit log of alert

  Background:
    Given I open NetReveal Environment

  @TC467195
  Scenario Outline: Add Note - Adding note on Alert Details - KA TC-467195
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "<PATH>"
    And I open first not locked alert on top 10 list of home page
    And I open "Notes" tab on Alert Details Page
    And I click on attach new note on Alert Details Page
    And I enter note less then max chars to alert
    And I click button with role button and title "Save"
    Then Success prompt is visible on Any Page
    When I click on attach new note on Alert Details Page
    And I add note more then max chars to alert
    And I click button with role button and title "Save"
#    Then Error validation prompt with text "Add Note exceeds maximum length of 4,000." is displayed on All Details Page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | <USER_ACTION> |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value         |
      | Action       | <USER_ACTION> |
      | Performed By | <USER_VALUE>  |
      | Reason       | <REASON>      |
      | Comment      | <COMMENT>     |
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER          | USER_VALUE     | USER_ACTION | PATH          | REASON             | COMMENT    |
      | wlmsupervisor | wlm supervisor | Add note    | My Work->Home | Information logged | Added note |