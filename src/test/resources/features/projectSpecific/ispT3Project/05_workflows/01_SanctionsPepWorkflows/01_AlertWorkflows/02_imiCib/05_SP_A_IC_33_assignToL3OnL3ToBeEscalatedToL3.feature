#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_33 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_33
  #  DEL-07 Chapter: 2.5.3.34
  # Can be done by NM L3 AML Officer
Feature: 05 SP Alert IC Workflows - 33 - Assign to L3 a to be escalated to l3 S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign to L3 an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L3 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I wait here for: "5" seconds
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first available alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Assign to L3 investigator"
    And I search for "<assignToUser>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "To be investigated" and Comment screen
    Then I assert that Alert status is "Under Investigation L2"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user  | lastBy      | assignToUser |
      | admin | System User | System User  |
      | admin | System User | System User  |
#      | user  | assignedBy  | assignToUser | customerName     |
#      | admin | System User | System User  | multipleMatching |
#      | admin | System User | System User  | singleMatching   |
