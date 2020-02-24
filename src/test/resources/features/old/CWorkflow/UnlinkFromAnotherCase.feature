#mvn clean verify -Dtags="@CWorkflow_32" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Old
Feature: Link case to another case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"


  Scenario Outline: Investigator unlinks case from another case
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Date From       | 01/01/2010   |
      | Active/Inactive | Active       |
    And I open first not locked case on All Cases Page
    #link to another case
    And I click on Entities Icon
    And I click on Linked Cases Tab on Case Entities
    And I click on Link Another Case To This Case button
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Date From       | 01/01/2010   |
      | Active/Inactive | Active       |
    And I check "1" not lock case on all cases page
    And I perform mass action "link to current case" on All Cases Page
    And Success prompt is displayed on Any Page
    #unlink previous linked case
    And I click on Entities Icon
    And I click on Linked Cases Tab on Case Entities
    And I click on Unlink icon on first listed case
    And Success prompt is displayed on Any Page
    #auditlog
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus          | toStatus            | keyAction     | reason                  | type | comment                |
      | Under Investigation | Under Investigation | Unlink a Case | Link No Longer Relevant | Case | Unlinking Current Case |