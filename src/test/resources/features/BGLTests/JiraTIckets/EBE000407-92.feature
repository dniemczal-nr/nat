#mvn clean verify -Dtags="@EBE000407-92" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-92
@BGL
@JIRA

Feature: EBE000407-92
  Description: When updating the Priority Flag at case level (under investigation), the system gives an error message.

  Background:
    Given I open NetReveal Environment

  Scenario: EBE000407-136 Assignment underlying alerts incorrect
    When I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value    |
      | Description | AutoTest |
      | Score       | 8888     |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I am on Alert Details Page and I assign the alert to myself
    And I click Link Alert to New Case button from Key Actions
    Then I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    Then The case is created and I am on alert details page
    And I am on Alert Details Page and I go to attached case
    Then I am on Case Details page and I change priority flag to "yes"
    Then I am on Case Details page and I see success label

    Then I assert that action is visible in case audit log and has correct data:
      | Action      | Update Priority Flag |
      | Comment     | Priority Flag        |
      | PerformedBy | Demo L2 Investigator |
      | Reason      | Update Priority Flag |


    Then I am on Main Menu
    And I am logging out


