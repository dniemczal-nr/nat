#mvn clean verify -Dtags="@AXAGC-811" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@ReportedDefect
@TESTAUTOAI-XXX
@AXAGC-811

Feature: As a CoE Alert Analyst I want check if reason displayed

  Background:
    Given I open NetReveal Environment

  Scenario: As a CoE Alert Analyst I want check if reason displayed is correct
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value                |
      | Date From       | 01/10/2009           |
      | Active/Inactive | Active               |
      | Status          | Awaiting Information |
    And I click on first alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "Awaiting Information" on WLM Alert Details page
    When I click Info Received button on WLM Alert Details page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Information Received |
    When I enter a comment "AT" and submit on Action Comment section
    Then I assert that status of the alert is "Referred" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out