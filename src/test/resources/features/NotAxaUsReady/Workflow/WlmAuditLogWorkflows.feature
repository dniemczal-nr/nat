#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TESTAUTOAI-350
@AXAGC-508
@HappyNewSprint

Feature: As a CoE Alert Investigator and Analyst I have privileges to access the audit log

  Background:
    Given I open NetReveal Environment

  @AXAGC-Smoke
  Scenario Outline: As a CoE Alert Investigator and Analyst I have see selected tabs and labels
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there are tabs with below labels on WLM Alert Details page:
      | Audit Logs       |
      | All Matches      |
      | BO Relationships |
      | Documents        |
      | Audit Logs       |
      | Subject Details  |
      | Alert Management |
    And I assert that there are labels with below names on WLM Alert Details page:
      | Audit         |
      | Alert Details |
      | Tasks         |
      | Subjects      |
      | Entities      |
      | Content       |
    When I am on Main Menu
    And I am logging out
    Examples:
      | user                  |
      | test_coe_analyst      |
      | test_coe_investigator |

  Scenario Outline: As a CoE Alert Investigator and Analyst I have privileges to access the audit log
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there are tabs with below labels on WLM Alert Details page:
      | Audit Logs |
    And I assert that there are labels with below names on WLM Alert Details page:
      | Audit |
    When I am on Main Menu
    And I am logging out
    Examples:
      | user                  |
      | test_coe_analyst      |
      | test_coe_investigator |