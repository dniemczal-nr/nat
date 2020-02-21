#mvn clean verify -Dtags="@AXAGC-34" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@messagecomparison" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenCode
@TESTAUTOAI-392
@AXAGC-737

Feature: Tests display of alert status on WLM Alerts Comparison page

  Background:
    Given I open NetReveal Environment

  @AXAGC-737-helper
  Scenario: Whitelisting two alerts to check if the whitelisted status is displayed properly on WLM Alerts Comparison page
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I select all matches and click on Exclude button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Whitelisted" on WLM Alert Details page
    When I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I select all matches and click on Exclude button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Whitelisted" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @AXAGC-737-checking_display_of_WLM_alerts_statuses
  Scenario: Checking that status of whitelisted WLM alerts is displayed properly on WLM Alerts Comparison page
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value       |
      | Date From       | 01/10/2009  |
      | Type/Sub-Type   | WLM         |
      | Active/Inactive | Inactive    |
      | Status          | Whitelisted |
    And I select check box for first "2" alerts in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert that the screen ID of the page contains: "AXA_GC_Alert_Comparison"
    And I assert that Status fields have value Whitelisted on Alerts Comparison page
    When I am on Main Menu
    And I am logging out