#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_26 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_26
  #  DEL-07 Chapter: 2.5.3.27
  # Can be done by NM L1 Analyst Maker, NM L1 Analyst Checker, NM L1 Supervisor, NM L2 FIUAC HO, NM L3 Aml Officer
  # Only new
Feature: 05 SP Alert IC Workflows - 27 - Info received on Pending RFI S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform Info received on an Alert (key action)
    When I log into NetReveal as "<user>"
    And I read the alert ID from the file "<filename>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I select key action type: "Info Received"
    And I fill the comment, reason and hit save on "Information Received" and Comment screen
    Then I assert that Alert status returned to previous value
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user               | lastBy             |
      | nmL1AnalystMaker   | nmL1AnalystMaker   |
      | nmL1AnalystChecker | nmL1AnalystChecker |
      | nmL1Supervisor     | nmL1Supervisor     |
      | nmL2FiuacHo        | nmL2FiuacHo        |
      | nmL3AmlOfficer     | nmL3AmlOfficer     |
