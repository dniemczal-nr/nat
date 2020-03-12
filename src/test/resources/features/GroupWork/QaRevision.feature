#mvn clean verify -Dtags="@AXAGC-717" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenCode
@AXAGC-717
@AXAGC-474
@TestCaseId:TESTAUTOAI-391

Feature: QA Revision - checks

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_coe_qa_analyst"
    And I am on Main Menu

  Scenario Outline: Check QA Revision tab on Alert Details screen - operation summary
    When I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I search and save an alert from Qa Decisions on All Alerts page
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM_BatchAlertDetails_Subject_EimInt_v47 "
    When I go to tab with label "QA Review" on WLM Alert Details page
    And I provide "<CommentText>" comment into Comment QA Review and click on "<DecisionButton>" button on WLM Alert Details page
    Then I assert that alert has proper comment text "<CommentText>" and decision "<DecisionStatus>" in database
    When I am on Main Menu
    And I am logging out
    Examples:
    | CommentText       | DecisionButton | DecisionStatus |
    | test_comment_pass | Pass           | Passed         |
    | test_comment_fail | Fail           | Failed         |