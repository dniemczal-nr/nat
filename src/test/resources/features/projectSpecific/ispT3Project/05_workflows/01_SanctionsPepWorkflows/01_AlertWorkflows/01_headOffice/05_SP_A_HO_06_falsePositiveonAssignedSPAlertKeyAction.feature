#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_06 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_HO_Workflows
@T3_05_SP_A_HO_06

  #TODO update with relevant users, assigning other users etc.
  #TODO NM L1 Analyst Maker
Feature: 05 Workflows - 06 - False positive on an assigned S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can 'false positive' an Alert as key action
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
  #    This is to specify whether it's a single or multiple matches
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first available alert on All Alerts Page
    And I select key action type: "False Positive"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "False Positive"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user  | assignedBy  | assignToUser | lastBy      | reason   |
      | admin | System User | System User  | System User | No Match |
      | admin | System User | System User  | System User | Other    |
#      | NM_L1_Analyst_Maker_2 | NM_L1_Analyst_Maker_1 | NM_L1_Analyst_Maker_1  | NM_L1_Analyst_Maker_2 | No Match |
#      | NM_L1_Analyst_Maker_2 | NM_L1_Analyst_Maker_1 | NM_L1_Analyst_Maker_1  | NM_L1_Analyst_Maker_2 | Other    |
#      target
