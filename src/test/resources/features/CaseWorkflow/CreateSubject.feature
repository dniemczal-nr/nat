#mvn clean verify -Dtags="@CWorkflow_21" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@CreateSubject
@CWorkflow_21
Feature: Create new subject

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_21_1
  Scenario Outline: Investigator creates New Personal Subject for Case
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I open first not locked case on All Cases Page
    And I click on Subjects icon on Case Details Page
    And I click on Create Personal Subject icon
    And I am providing and submitting data for new Subject
      | field              | value            |
      | Last Name          | Surname          |
      | Date Of Birth      | 01/01/1990       |
    And I click on Submit button on New Subject Popup
    And Success prompt is displayed on Any Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction       | reason                  |
      | Create Subject  | Relationship identified |

  @CWorkflow_21_2
  Scenario Outline: Investigator creates New Corporate Subject for Case
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I open first not locked case on All Cases Page
    And I click on Subjects icon on Case Details Page
    And I click on Create Corporate Subject icon
    And I am providing and submitting data for new Subject
      | field                   | value                |
      | Name                    | CompanyName          |
      | Date Of Incorporation   | 01/01/1990           |
    And I click on Submit button on New Subject Popup
    And Success prompt is displayed on Any Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction       | reason                  |
      | Create Subject  | Relationship identified |