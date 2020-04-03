#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@EnterTheDragon
@TESTAUTOAI-322
@AXAGC-323

Feature: As a CoE Alert Analyst I only want to perform the following actions for WLM alerts as part of my investigation

  Background:
    Given I open NetReveal Environment

  Scenario: As a CoE Alert Analyst I only want to perform the following actions for WLM alerts as part of my investigation
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that "Close" button is on WLM Alert Details page
    And I assert that "Escalate" button is on WLM Alert Details page
    And I assert that "Whitelist" button is on WLM Alert Details page
    When I am on Main Menu
    And I am logging out