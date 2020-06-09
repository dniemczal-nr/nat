#mvn clean verify -Dtags="@AXAGC-811" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@ReportedDefect
@TestCaseId:TESTAUTOAI-402
@AXAGC-811

Feature: As a CoE Investigator L2 I want check if reason displayed

  Background:
    Given I open NetReveal Environment

    @helper
    Scenario: Alert escalation and changing status to Awaiting Information
    When I log into NetReveal as "test_coe_analyst"
    And I am on Home Page
    Then I assert that the screen ID of the page contains: "AXAGC_InvestigatorHomePage"
    When I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    And I enter a comment "Test1" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    But I assert that alert has no assignee on Database
    And I log out
    And I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Request Information button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Awaiting Information" on WLM Alert Details page
    And I log out

  Scenario: As a CoE Investigator L2 I want check if reason displayed is correct
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value                |
      | Date From       | 01/10/2009           |
      | Active/Inactive | Active               |
      | Status          | Awaiting Information |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "Awaiting Information" on WLM Alert Details page
    When I click Info Received button on WLM Alert Details page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Information Received |
    When I enter a comment "AT" and submit on Action Comment section
    Then I assert that status of the alert is "Referred" on WLM Alert Details page
    And I log out