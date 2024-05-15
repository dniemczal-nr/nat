#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_06 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_06
  #  DEL-07 Chapter: 2.5.3.7
  # Can be done by NM L1 Analyst Maker

Feature: 05 SP Alert IC Workflows - 06 - False positive on an Assigned S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform 'False Positive' an Assigned Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Assigned to     | <assignToUser>  |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I wait here for: "5" seconds
#    To select single match alert
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first available alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "False Positive"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "False Positive"
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user  | lastBy      | assignToUser | reason   |
      | admin | System User | System User  | No Match |
      | admin | System User | System User  | Other    |
#      | user  | assignedBy  | assignToUser | reason      |
#      | admin | System User | System User  | No Match    |
#      | admin | System User | System User  | No Match    |
