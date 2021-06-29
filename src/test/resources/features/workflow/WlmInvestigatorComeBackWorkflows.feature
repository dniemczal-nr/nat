#mvn clean verify -Dtags="@TESTAUTOAI-328" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@EnterTheDragon
@TestCaseId:TESTAUTOAI-328
@AXAGC-328

Feature: As a CoE Alert Investigator when I receive external information I want to come back to investigation

  Background:
    Given I open NetReveal Environment

  @AXAGC-Escalation
  Scenario Outline: As a CoE Alert Analyst I provide Escalated alert to link an alert to the case
    When I log into NetReveal as "<user>"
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

    Examples:
      | user             |
      | test_coe_analyst |

  Scenario: As a CoE Alert Investigator when I receive external information I want to come back to investigation
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Request Information button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Awaiting Information" on WLM Alert Details page
    When I click Info Received button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Referred" on WLM Alert Details page
    And I log out