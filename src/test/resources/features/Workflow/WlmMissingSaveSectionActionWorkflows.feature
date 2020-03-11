#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenCode
@TESTAUTOAI-380
@AXAGC-617

Feature: As a CoE Alert Investigator I want to check if an action on Save section is missing

  Background:
    Given I open NetReveal Environment

  Scenario Outline: As a CoE Alert Supervisor L2 I want to check if an action on Save section is missing close positive
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Active/Inactive | Active     |
      | Status          | <status>   |
    And I click on first alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "<status>" on WLM Alert Details page
    And I assert that "<keyActionAvailable>" button is on WLM Alert Details page
    When I click "<keyActionClick>" button on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "WLM__SelectReasonAndComment_GetNext"
    And I select action "<actionOnSave>" on save on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "<finalStatus>" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

    Examples:
    | status              | keyActionAvailable | keyActionClick | actionOnSave       | finalStatus |
    | Escalated           | Close              | Close          | Stay on this alert | Closed L2   |
    | Referred            | Close              | Close          | Stay on this alert | Closed L2   |
    | Under Investigation | Close              | Close          | Stay on this alert | Closed L2   |
    | Escalated           | Close              | Close          | Get next alert     | Escalated   |
    | Referred            | Close              | Close          | Get next alert     | Escalated   |
    | Under Investigation | Close              | Close          | Get next alert     | Escalated   |
    | Escalated           | Whitelist          | Close          | Stay on this alert | Closed L2   |
    | Under Investigation | Whitelist          | Close          | Get next alert     | Escalated   |
