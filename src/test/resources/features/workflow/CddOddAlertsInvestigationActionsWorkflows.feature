#mvn clean verify -Dtags="@AXAGC-1059" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-455
@AXAGC-1059

Feature: As a CoE Alert Investigator I want to close WLM alerts as part of my investigation without excluding any alert matches

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu

  Scenario: As a CoE Alert Investigator I want to close WLM alerts as part of my investigation without excluding any alert matches
    When I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click Assign to me button on CDD Alert Details page
    Then I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click Send for Review button on CDD Alert Details page
    Then I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I assert that Key Actions section has no buttons on CDD Alert Details page
    And I log out