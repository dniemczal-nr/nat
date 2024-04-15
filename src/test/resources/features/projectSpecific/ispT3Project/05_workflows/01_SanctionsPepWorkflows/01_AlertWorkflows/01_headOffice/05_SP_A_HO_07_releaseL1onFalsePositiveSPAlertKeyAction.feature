#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_07 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_HO_Workflows
@T3_05_SP_A_HO_07

  #TODO update Customer name to get single match only!
  #Only one path, being tested for only single match, without excluding,
Feature: 05 Workflows - 07 - Release L1 on an False Positive S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can 'release L1' an Alert as key action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | False positive  |
      | Type/Sub-Type   | Sanctions & PEP |
    # In order to get single-match alert
    And I filter results by "Description" column with "HOUDARY" value
    And I wait here for: "5" seconds
    And I select the first available alert on All Alerts Page
    And I select key action type: "Release L1"
    And I click on stay on this alert checkbox
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "Released L1"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user  | assignedBy  | assignToUser | lastBy      | reason                         |
      | admin | System User | System User  | System User | Match Closed as False Positive |
      | admin | System User | System User  | System User | Match Closed as False Positive |
      | admin | System User | System User  | System User | Match Closed as False Positive |
#      | NM_L1_Analyst_Maker_2 | NM_L1_Analyst_Maker_1 | NM_L1_Analyst_Maker_1  | NM_L1_Analyst_Maker_2 | No Match |
#      | NM_L1_Analyst_Maker_2 | NM_L1_Analyst_Maker_1 | NM_L1_Analyst_Maker_1  | NM_L1_Analyst_Maker_2 | Other    |
#      target
