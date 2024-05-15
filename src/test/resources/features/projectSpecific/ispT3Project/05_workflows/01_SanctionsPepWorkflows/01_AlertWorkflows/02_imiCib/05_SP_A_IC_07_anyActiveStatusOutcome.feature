#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_07 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_07
  # DEL-07 Chapter: 2.5.3.8 - Only a partial test, to be tested manually
  # Can be done by NM L1 Analyst Maker, Checker, Supervisor, L2 FIUAC HO, L3 AML Officer
  # Only for assigned -> the rest of the statuses needs to be verified by TODO
Feature: 05 SP Alert IC Workflows - 07 - Outcome on any S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform outcome on match on Assigned Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | <status>        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I wait here for: "5" seconds
#    To select single match alert
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first available alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I remember alert status
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01) Possible True Match (PTM)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status did not change
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"

    Examples:
      | user  | assignedBy  | assignToUser | status   |
      | admin | System User | System User  | Assigned |
      | admin | System User | System User  | New      |
#      | user  | assignedBy  | assignToUser | customerName     |
#      | admin | System User | System User  | multipleMatching |
#      | admin | System User | System User  | singleMatching   |
