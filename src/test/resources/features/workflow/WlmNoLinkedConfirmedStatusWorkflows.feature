#mvn clean verify -Dtags="@AXAGC-812" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenCode
@TestCaseId:TESTAUTOAI-410
@AXAGC-812

Feature: As a CoE Alert Supervisor L2 I want to check if Status is correct in Alerts Management Tab

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"

  Scenario: As a CoE Alert Supervisor L2 I want to check if Status is correct in Alerts Management Tab
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Active/Inactive | Active           |
      | Status          | Linked/Confirmed |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    When I go to tab with label "Alert Management" on WLM Alert Details page
    Then I assert that status of the alert is "Linked Confirmed" in Alert Management Tab on WLM Alert Details page
    And I log out