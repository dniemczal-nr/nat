#mvn clean verify -Dtags="@CWorkflow_03" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@CGWorkflow
@CGLink
Feature: Link to New Case Group on Case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_04_1
  Scenario Outline: Link to New Case Group on Case KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I clear all fields at All Cases
    And I am providing and submitting a search criteria on All Cases:
      | field                | value               |
      | Created Between From | 01/01/2010          |
      | Active/Inactive      | Active              |
      | Status               | Under Investigation |
    And I open first not locked case on All Cases Page
    And I chose key action "link to new case group" from the Case Details Page
    And I fill all fields in create new case group page:
      | field                | value                   |
      | Name                 | Test_Minor_Group        |
      | Type/Sub-Type        | Personal Motor          |
      | Organization Unit    | Group                   |
      | Description          | New Case Group Add      |
    And I save and create new Case Group
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyActionAudit>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out

   Examples:
     | type | keyActionAudit            | reason                              | comment      |
     | Case | Link to a New Case Group  | Case is part of wider investigation | Linking Case |
