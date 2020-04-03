#mvn clean verify -Dtags="@AWorkflow_12" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@AddDocument
Feature: Case Workflow - Add Document to Case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"

  @CWorkflow_12
    Scenario Outline: Add Document to Case
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
    And I open first not locked case on All Cases Page
#    down to change
    And I open Attach File Page on Case Details Page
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
#    try to attach empty file
    And I click on attach new file on Attach File Page
    And I fill and submit all the fields for new file on Attach File Page:
      | field   | value            |
      | Name    | emptyDocumentName|
      | comment | <comment>        |
    And I pass default path to "empty" file on Attach File
    And I finalize attaching file after verification
    And Error prompt is visible at Attach file page
    And I click on cancel on any Page
    And I sort the results of Attach File Log by date on "<type>" Page
    Then I assert that "document name" is "<documentName>" in Attached "<type>" Files List
    And I assert that "performed by" is "<performedBy>" in Attached "<type>" Files List
    And I assert that "file type" is "text" in Attached "<type>" Files List
    And I assert that "comment" is "<comment>" in Attached "<type>" Files List
    And I assert that date in Common Container is same as in Attached "<type>" Files List
    When I click on Audit Log on Case Detail section on Case Page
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
    | type | path                   | documentName | comment            | performedBy    | action       | reason             |
    | Case | Group Work->All Cases  | newFile      | Attaching Document | admin lastname | Add Document | Information logged |

