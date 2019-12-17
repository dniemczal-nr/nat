#mvn clean verify -Dtags="@EBE000407-78" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-78
@BGL
@FORTIS_CLONE

Feature: EBE000407-78
  Priority of a case with "normal" proirity is updated when
  adding a new alert with a "High" priority (PEP / Employee of the bank)


  Background:
    Given I open NetReveal Environment

  Scenario: Check if priority change after link to existing case PEP's alert
    When I find in database in table customers first PEP's customer Id
    And I find in database in table customers first non PEP's and non EoB customer Id
    And I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using non PEP's and non EoB customer Id
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value                   |
      | Description | AutoTest - EBE000407-78 |
      | Score       | 8888                    |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                   |
      | Name              | Test                    |
      | Description       | AutoTest - EBE000407-78 |
      | Type/Sub-Type     | AML - SA Compliance     |
      | Organization Unit | BGL                     |
    Then The case is created and I am on alert details page
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Pep's Customer ID
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value                   |
      | Description | AutoTest - EBE000407-78 |
      | Score       | 8888                    |
    And I click save button to create new alert
    And I click Link Alert to Existing Case button from Key Actions
    And I am on Search Case Page and search and select matching case using caseName
    And I provide reason and comment and click save button:
      | Reason  | Linked to Existing Case (auto) |
      | Comment | AutoTest                       |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    Then I assert that case properties are correct:
      | Priority | High |
    And I am on Main Menu
    And I am logging out

