#mvn clean verify -Dtags="@CWorkflow_19" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@PnC
@CWorkflow
@CreateCase
Feature: Create case - Creating case on selected subject

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_18
  Scenario Outline: Create case - Creating case on selected subject - MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I open first Case on My Cases Page
    And I click on Subjects icon on Case Details Page
# Add 2 new subjects
    When I click on Create Corporate Subject icon
    And I am providing and submitting data for new Subject
      | field                   | value                |
      | Name                    | LinkToExistingCase   |
      | Date Of Incorporation   | 01/01/1990           |
    And I click on Submit button on New Subject Popup
    Then Success prompt is displayed on Any Page
    When I click on Create Corporate Subject icon
    And I am providing and submitting data for new Subject
      | field                   | value                |
      | Name                    | LinkToExistingCase   |
      | Date Of Incorporation   | 01/01/1990           |
    And I click on Submit button on New Subject Popup
    Then Success prompt is displayed on Any Page
    And I check more then one not lock subjects on cases page
    And I perform mass action "<action>" on Subject Case Page
    And I fill all fields in create new case page:
      | field                | value             |
      | Name                 | LinkToExistingCase|
      | Description          | Automatic Test    |
      | Type/Sub-Type        | Personal Motor    |
      | Organization Unit    | Group             |
      | Alternate Identifier | Other_name        |
    And I click on save button on create new case page
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<auditAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | type | auditAction             | reason                 | path                              | comment         | performedBy              | action      |
      | Case | Link Subject to New Case| Relationship identified| My Work->My Cases->My Active Cases| Linked Subject  | Motor Claim Investigator | create case |
