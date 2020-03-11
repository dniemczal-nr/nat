#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@ignore
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@EnterTheDragon
@TESTAUTOAI-320
@AXAGC-319

#nolockmodule

Feature: As a CoE Alert Analyst I want to have access to alerts which should be investigated in the first place and they are not assigned to anybody

  Background:
    Given I open NetReveal Environment

  Scenario: As a CoE Alert Analyst I want to have access to alerts which should be investigated in the first place
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I save alert identifier value for opened alert on WLM Alert Details page
    When I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that saved alert identifier value is same as opened alert on WLM Alert Details page
    When I am on Main Menu
    And I am logging out