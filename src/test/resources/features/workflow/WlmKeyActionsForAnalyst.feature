#mvn clean verify -Dtags="@AXAGC-654" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-654" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@Dungeons&Dragons
@TestCaseId:TESTAUTOAI-445
@AXAGC-654

Feature: As a CoE Alert Analyst (L1) I only want to perform certain actions for WLM alerts as part of my investigation

  Background:
    Given I open NetReveal Environment

  Scenario: As a CoE Alert Analyst (L1) I only want to perform certain actions for WLM alerts as part of my investigation
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that in Key Actions section available actions on WLM Alert Details page are:
      | Close     |
      | Escalate  |
      | Whitelist |
    And I log out