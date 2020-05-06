#mvn clean verify -Dtags="@AXAGC-521" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-521" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@NoTimeToFail
@TestCaseId:TESTAUTOAI-448
@AXAGC-521
@AXAGC-1158

Feature: Checking if hyperlinks on WLM__BatchAlertDetails_Subject_EimInt_v47 do not log off users

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if Subject ID hyperlink redirects user to Customer Summary page
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click on Subject ID hyperlink on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "CustomerSummary"
    And I log out

    Examples:
      | User                  |
      | test_coe_analyst      |
      | test_coe_investigator |

  Scenario Outline: Checking if Detailed hyperlink does not redirect user to Customer Summary page
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click on Detailed hyperlink on WLM Alert Details page
    Then I assert that the title of the page contains: "Matching Watchperson and Customer Details Screen"
    And I assert that the screen ID of the page contains: "WLM__WatchPersonAndSubjectDetailsCustomer_v47"
    And I assert that Watchperson Details section contains elements with text on Matching Watchperson page:
      | List Name         |
      | Description       |
      | Detailed Row Info |
    And I log out

    Examples:
      | User                  |
      | test_coe_analyst      |
      | test_coe_investigator |