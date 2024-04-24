#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_04 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_HO_Workflows
@T3_05_SP_A_HO_05
#  2.3.3.7

Feature: 05 Workflows - 05 - Propose true hit on assigned S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can 'propose true hit' for an Alert as key action
    # Log in as NM L1 Analyst Maker2 (just to be sure that the first user is different than current)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Assigned to     | <assignToUser>  |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I wait here for: "5" seconds
#    To select single/multiple match
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first available alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Propose true hit"
    And I fill the comment, reason and hit save on "Suspected Match" and Comment screen
    Then I assert that Alert status is "Possible True Hit"
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user  | assignToUser | lastBy      |
      | admin | System User  | System User |
#      Target data
#      | NM_L1_Analyst_Maker_2 | NM_L1_Analyst_Maker_1 | NM_L1_Analyst_Maker_1  | NM_L1_Analyst_Maker_2 |
#     target structure
#      | user  | assignedBy  | assignToUser | lastBy | customerName     |
#      | admin | System User | System User  | System User | multipleMatching |
#      | admin | System User | System User  | System User | singleMatching   |
