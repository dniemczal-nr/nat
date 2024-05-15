#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_25 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_25
  #  DEL-07 Chapter: 2.5.3.26
  # Can be done by NM L1 Analyst Maker, NM L1 Analyst Checker, NM L1 Supervisor, NM L2 FIUAC HO, NM L3 Aml Officer
Feature: 05 SP Alert IC Workflows - 25 - Request info on an S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Request information on an Alert (key action)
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
    And I select the first available alert on All Alerts Page
    And I select key action type: "Request info"
    And I fill the comment, reason and hit save on "Further Information Required" and Comment screen
    Then I assert that Alert status is "Pending RFI"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I save the alert ID in the file "<filename>"

    Examples:
      | user               | lastBy             | filename        | status |
      | nmL1AnalystMaker   | nmL1AnalystMaker   | makerNew        | New    |
      | nmL1AnalystChecker | nmL1AnalystChecker | checkerAssigned | New    |
      | nmL1Supervisor     | nmL1Supervisor     | superFalPos     | New    |
      | nmL2FiuacHo        | nmL2FiuacHo        | fiuacPosTruHit  | New    |
      | nmL3AmlOfficer     | nmL3AmlOfficer     | amlLinked       | New    |
