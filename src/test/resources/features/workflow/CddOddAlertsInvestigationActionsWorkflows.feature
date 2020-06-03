#mvn clean verify -Dtags="@AXAGC-1059" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@TestCaseId:TESTAUTOAI-455
@AXAGC-1059
@AXAGC-1457

Feature: As a CDD Investigator I want to perform Ready for Review for CDD/ODD Cases as part of investigation

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu

  Scenario: As a CDD Investigator I want to perform Ready for Review for CDD/ODD Cases as part of investigation
    When I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that the title of the page contains: "CDD - Customer Acceptance Alert"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click on "Assign to me" action button on CDD Alert Details page
    Then I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click on "Send for Review" action button on CDD Alert Details page
    Then I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I assert that Key Actions section has no buttons on CDD Alert Details page
    And I log out