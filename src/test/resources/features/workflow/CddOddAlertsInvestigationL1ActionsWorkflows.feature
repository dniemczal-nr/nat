#mvn clean verify -Dtags="@AXAGC-1104" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@TestCaseId:TESTAUTOAI-436
@AXAGC-1104

Feature: As a CDD Investigator I want to perform Ready for Review for CDD/ODD Cases as part of investigation from All Cases

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu

  Scenario: As a CDD Investigator I want to perform Ready for Review for CDD/ODD Cases as part of investigation from All Cases
    When I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field              | value               |
      | Created Between To | /Today/             |
      | Type/Sub-Type      | CDD                 |
      | Status             | Under Investigation |
    And I select first not locked case link on All Cases page
    Then I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click Send for Review button on CDD Alert Details page
    Then I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I assert that Key Actions section has no buttons on CDD Alert Details page
    And I log out