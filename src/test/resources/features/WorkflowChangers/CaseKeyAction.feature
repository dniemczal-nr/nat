#mvn clean verify -Dtags="@AWorkflow_03" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@ChangeStatus
@CChangeStatus
Feature: Case Workflow Change

  @CNewCaseCreate
  Scenario: Create new Case
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I fill all fields in create new case page:
      | field                | value            |
      | Name                 | Test_name        |
      | Description          | Automatic Test   |
      | Type/Sub-Type        | Personal Motor   |
      | Organization Unit    | ACG              |
      | Alternate Identifier | Other_name       |
    And I click on save button on create new case page
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

  @CLinkCaseToNewCaseGroup
  Scenario: Assign To Me alert in New status
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"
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
      | Organization Unit    | INT                     |
      | Description          | New Case Group Add      |
    And I save and create new Case Group
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

