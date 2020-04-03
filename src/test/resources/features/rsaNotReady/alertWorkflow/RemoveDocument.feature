#mvn clean verify -Dtags="@AWorkflow_26" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@RemoveDocument
Feature: Alert Workflow - Remove Document from an Alert

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"

  @AWorkflow_27
    Scenario Outline: Remove Document from an Alert
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
    And I open first not locked alert on All Alerts Page
    And I open Attach File Page on Alert Details Page
#    attach new not empty file
    And I click on attach new file on Attach File Page
    And I fill and submit all the fields for new file on Attach File Page:
      | field   | value         |
      | Name    | <documentName>|
      | comment | <comment>     |
    And I pass default path to "correct" file on Attach File
    And I finalize attaching file after verification
    And I save date to CommonContainer
    And Success prompt is displayed on Any Page
#    remove file
    And I click on delete attachment on Attach File
    And Success prompt is displayed on Any Page
    When I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<action>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "<type>" Audit Log
#    date issue for admin user
#    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out




    Examples:
    | type  | path                   | documentName | comment          | performedBy    | action          | reason                         |
    | Alert | Group Work->All Alerts | removedFile  | Removed Document | admin lastname | Remove Document | Information no longer relevant |

