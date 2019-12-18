#mvn clean verify -Dtags="@L2InvestigatorCaseAnalysis" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCaseAnalysis
@EBE000407-199
@BGL
@workflow
@todo
  #todo: lw0: prawdopodobnie duplikat wzglętego tego co wojtek napisał

Feature: L2 Investigator - Suspicious Fact Analysis (Case)
  Description: L2 Investigator creates an alert and links it to new case, then do Analysis

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                                 |
      | Description   | AutoTest - L2 Investigator - Suspicious case analysis |
      | Type/Sub-Type | External Triggers                                     |
      | Score         | 8888                                                  |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                             |
      | Name              | Test                              |
      | Description       | AutoTest - Link alert to new case |
      | Type/Sub-Type     | External Triggers                 |
      | Organization Unit | BGL                               |
    Then The case is created and I am on alert details page
    And I am on Alert Details Page and I go to attached case

  Scenario: L2 Investigator - Suspicious Fact Case Analysis (1)
    When I am on Case Details page and I click Analysis Button
    #todo: lw0: implement the test when Analysis workflow will be added
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - Suspicious Fact Case Analysis (2)
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "My Active Cases" tab
    And I select the case from My Active Cases tab
    When I am on Case Details page and I click Analysis Button
    #todo: lw0: implement the test when Analysis workflow will be added
    And I am on Main Menu
    And I am logging out