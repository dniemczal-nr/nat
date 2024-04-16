#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_HO_Workflows
@T3_05_SP_A_HO_01
  #  2.3.3.2

  #TODO update with relevant users, assigning other users etc.
  #TODO NM L1 Analyst Maker
Feature: 05 Workflows - 01 - Assign a new S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | New             |
      | Type/Sub-Type   | Sanctions & PEP |
    And I wait here for: "5" seconds
#    To select single/multiple match
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first available alert on All Alerts Page
    And I select key action type: "Assign"
    And I search for "<assignToUser>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "Investigation Needed" and Comment screen
    Then I assert that Alert status is "Assigned"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"

    Examples:
      | user  | assignedBy  | assignToUser |
      | admin | System User | System User  |
      | admin | System User | System User  |
#      | user  | assignedBy  | assignToUser | customerName     |
#      | admin | System User | System User  | multipleMatching |
#      | admin | System User | System User  | singleMatching   |
