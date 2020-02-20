#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@Dungeons&Dragons
@TESTAUTOAI-352
@AXAGC-510

Feature: To check if privilege to unlink alert for CoE Supervisor is visible

  Background:
    Given I open NetReveal Environment

  @AXAGC-Smoke
  Scenario: To check if screen All Alert is visible for test to check visibility of unlink alert for CoE Supervisor
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am on Main Menu
    And I am logging out

  Scenario: To check if privilege to unlink alert for CoE Supervisor is visible
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | WLM              |
      | Active/Inactive | Active           |
      | Status          | Linked/Confirmed |
    And I save alert identifier values for first "1" alerts in Matching Alerts section on All Alerts page
    And I select check box for first "1" alerts in Matching Alerts section on All Alerts page
    And I click on first alert id link on All Alerts page
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    And I assert that there is section Key Actions on WLM Alert Details page
    And I assert that Key Actions section has option Unlink on WLM Alert Details page
    When I am on Main Menu
    And I am logging out