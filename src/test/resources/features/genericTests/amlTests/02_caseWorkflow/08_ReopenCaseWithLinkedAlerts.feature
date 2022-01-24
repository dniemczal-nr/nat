#mvn clean verify -Dcucumber.filter.tags="@08_AmlReopenCaseWithLinkedAlerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
@AmlSaCases
@08_AmlReopenCaseWithLinkedAlerts

Feature: AML - Permissions - 08 - Case - Reopen case with linked alerts

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field             | value                     |
      | Name              | Beast Case Name           |
      | Description       | Beast Case Description    |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Group                     |
    Then I am logging out

  Scenario Outline: Checking if alert linked to case changes status after reopening case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" and type "AML - Suspicious Activity" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I link Alert to current Case in Current Alerts tab on Case Details Page
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page
    When I click key action type: "Re-Open" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Under Investigation" on Case Details Page
    When I search remembered Alert ID using subsearcher on Case Details Page
    And I wait for end of the processing
    Then I assert that Alert with remembered id is present on Case Details Page
    When I select remembered Alert on Case Details Page
    Then I assert that Alert status is exactly "Linked" on Alert Details Page
    
    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |
