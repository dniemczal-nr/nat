#mvn clean verify -Dtags="@CWorkflow_03" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@LinkCaseWithCurrent
Feature: Link to New Case Group on Case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_06
  Scenario Outline: Link Case to current Case MA
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I fill all fields in create new case page:
      | field                | value            |
      | Name                 | Test_name        |
      | Description          | Automatic Test   |
      | Type/Sub-Type        | Personal Motor   |
      | Organization Unit    | Group            |
      | Alternate Identifier | Other_name       |
    And I click on save button on create new case page
    Then Success prompt is displayed on Any Page
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field                | value               |
      | Created Between From | 01/01/2010          |
      | Active/Inactive      | Active              |
      | Status               | Under Investigation |
    And I check more then one not lock case on all cases page
    And I perform mass action "<action>" on All Cases Page
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
#    verify linked list on case
    And I click on Entities Icon
    And I click on Linked Cases Tab on Case Entities
    And I verify the case id listed on Cases Entities with case id saved in CDC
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
      | type | keyActionAudit        | reason                   | comment              | action               |
      | Case | Link to Another Case  | 	Relationship Identified | Linking Current Case | link to current case |
