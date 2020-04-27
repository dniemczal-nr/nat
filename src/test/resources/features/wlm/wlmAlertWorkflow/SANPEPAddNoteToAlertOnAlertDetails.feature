#mvn clean verify -Dtags="@AWorkflow_24" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowAddDocument
Feature: Add Note - Adding note to alert on Alert Details
  As different users
  I want to be able to add note to Alert on Alert Details from My Work -> Home Page
  So that all values will be populated in audit log of alert

  Background:
    Given I open NetReveal Environment

  @TC467174
  Scenario Outline: Add Note - Adding note on Alert Details - KA TC-467174
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "<PATH>"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value           |
      | Date From       | 01/10/2009      |
      | Type/Sub-Type   | Sanctions & PEP |
      | Alert Source    | Batch           |
      | Active/Inactive | Active          |
      | Subject         | Customer        |
    And I open first available alert

    And I click on Attach New Note To Selected Alert icon
    And I wait for Add Note dialog to be visible
    And I enter note less then max chars to alert
    And I click button with role button and title "Save"

    Then Success prompt is visible on Any Page
    And I click on Attach New Note To Selected Alert icon
    And I wait for Add Note dialog to be visible
    And I add note more then max chars to alert
    And I click button with role button and title "Save"

    Then Error validation prompt with text "Add Note exceeds maximum length of 4,000." is displayed on All Details Page

    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | <USER_ACTION> |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value        |
      | Action       | Add Note     |
      | Performed By | <USER_VALUE> |
      | Reason       | <REASON>     |
      | Comment      | <COMMENT>    |
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER          | USER_VALUE     | USER_ACTION | PATH                   | REASON             | COMMENT    |
      | wlmsupervisor | wlm supervisor | Added note  | Group Work->All Alerts | Information logged | Added note |