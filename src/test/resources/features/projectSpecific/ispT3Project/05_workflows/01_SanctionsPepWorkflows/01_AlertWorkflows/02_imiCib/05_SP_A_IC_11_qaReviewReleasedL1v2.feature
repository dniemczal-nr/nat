#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_11 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_11
  #  DEL-07 Chapter: 2.5.3.13
  # Can be done by NM QA Team
Feature: 05 Workflows - 11 - QA review mass action on Released L1 S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can QA review an Alert (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Inactive        |
      | Status          | Released L1     |
      | Type/Sub-Type   | Sanctions & PEP |
      | Assigned To     | <assignToUser>  |
    And I wait here for: "5" seconds
#    To select single match alert
    And I filter results by "Description" column with "HOUDARY" value
    And I wait here for: "5" seconds
    And I select and remember multiple available checkbox on All Alerts Page
    And I click on Open for QA (S&P) mass action
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I assert that Alert status is "QA Review (WLM SP)"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"
    And I assert that the last updated by field is filled with "<lastBy>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the second remembered alert on All alerts screen and open it
    Then I assert that Alert status is "QA Review (WLM SP)"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user  | assignedBy  | assignToUser | lastBy      |
      | admin | System User | System User  | System User |
      | admin | System User | System User  | System User |
#      | user  | assignedBy  | assignToUser | customerName     |
#      | admin | System User | System User  | multipleMatching |
#      | admin | System User | System User  | singleMatching   |
