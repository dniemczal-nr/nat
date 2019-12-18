#mvn clean verify -Dtags="@EBE000407-129" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-129
@BGL
@FORTIS_CLONE
@todo
  #todo: wkow: prawdopodobnie do wywalenia bo jest zduplikowane w Workflows

Feature: EBE000407-129
  Multiline SAR narrative is properly performed in text box

  Background:
    Given I open NetReveal Environment

  Scenario: EBE000407-129 Multiline SAR narrative is properly performed
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value                    |
      | Description | AutoTest - EBE000407-129 |
      | Score       | 8888                     |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                    |
      | Name              | Test                     |
      | Description       | AutoTest - EBE000407-129 |
      | Type/Sub-Type     | AML - SA Compliance      |
      | Organization Unit | BNPP Fortis              |
    Then The case is created and I am on alert details page
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "SAR" section using multiline string
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    Then I assert that content of "SAR" section is visible
    And I am on Main Menu
    And I am logging out