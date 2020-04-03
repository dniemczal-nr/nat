#mvn clean verify -Dtags="@CWorkflow_23" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@UnlinkSubject
Feature: Unlink subject from case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_23_1
  Scenario Outline: Investigator unlink subject from case
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I open first not locked case on All Cases Page
    And I click on Subjects icon on Case Details Page
#    add Subject
    And I click on Create Personal Subject icon
    And I am providing and submitting data for new Subject
      | field              | value            |
      | Last Name          | Surename         |
      | Date Of Birth      | 01/01/1990       |
    And I click on Submit button on New Subject Popup
    And Success prompt is displayed on Any Page
    And I click on Unlink icon on first listed Subject
    And Success prompt is displayed on Any Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction          | reason                  |
      | Unlink an Subject  | Link No Longer Relevant |
