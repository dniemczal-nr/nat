#mvn clean verify -Dtags="@AWorkflow_34" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@CopySubject
Feature: Copy subject

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_34
  Scenario Outline: Investigator creates and copy Subject
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I open first not locked alert on All Alerts Page
    And I click on Subjects icon
    And I click on Create Personal Subject icon
    And I am providing and submitting data for new Subject
      | field              | value        |
      | Last Name          | Conan        |
      | Date Of Birth      | 02/02/1992   |
    And I click on Submit button on New Subject Popup
    And Success prompt is displayed on Any Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I click on Subjects icon
    And I sort result of Subject by Subject Type
    And I click on Copy Subject icon
    And I am providing and submitting data for new copied Subject
      | field              | value        |
      | Last Name          | Helsing      |
      | Date Of Birth      | 02/02/1977   |
    And Success prompt is displayed on Any Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<subjectAction>" saved in "Alert" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert that status did not changed
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction          | reason                  | subjectAction   |
      | Create Subject     | Relationship identified | Link A Subject  |