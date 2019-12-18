#mvn clean verify -Dtags="@EBE000407-131" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-131
@BGL
@WORKFLOWS
@FORTIS_CLONE
@todo
  #todo: wkow - sprawdzić i poprawić

Feature: EBE000407-131
  After performing the action "SAR sign off" 3 times, case should is assigned to the L3 investigator

  Background:
    Given I open NetReveal Environment

  Scenario: EBE000407-131
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value                    |
      | Description | AutoTest - EBE000407-131 |
      | Score       | 8888                     |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                    |
      | Name              | Test                     |
      | Description       | AutoTest - EBE000407-131 |
      | Type/Sub-Type     | AML - SA Compliance      |
      | Organization Unit | BNPP Fortis              |
    Then The case is created and I am on alert details page
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and select "SAR Sign Off" button
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L3_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "SAR Review Cases" tab
    And I search for and select the case on SAR Review Cases tab
    And I am on case details page and select "Assign to me" button
    And I am on case details page and select "Rework" button
    And I provide reason and comment and click save button:
      | Reason  | Rework Investigation     |
      | Comment | AutoTest - EBE000407-131 |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and select "SAR Sign Off" button
    And I provide reason and comment and click save button:
      | Reason  | Investigation Updated    |
      | Comment | AutoTest - EBE000407-131 |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L3_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "SAR Review Cases" tab
    And I search for and select the case on SAR Review Cases tab
    And I am on case details page and select "Rework" button
    And I provide reason and comment and click save button:
      | Reason  | Rework Investigation     |
      | Comment | AutoTest - EBE000407-131 |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and select "SAR Sign Off" button
    And I provide reason and comment and click save button:
      | Reason  | Investigation Updated    |
      | Comment | AutoTest - EBE000407-131 |
    Then I assert that New Case properties are correct:
      | Assigned To | Demo L3 Investigator |
      | Status      | SAR Review           |
    And I am on Main Menu
    And I am logging out