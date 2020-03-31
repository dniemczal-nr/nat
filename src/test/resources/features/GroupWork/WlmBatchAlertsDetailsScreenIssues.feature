#mvn clean verify -Dtags="@AXAGC-521" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-521" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@NoTimeToFail
@TestCaseId:TESTAUTOAI-448
@AXAGC-521

Feature: Checking if hyperlinks on WLM__BatchAlertDetails_Subject_EimInt_v47 do not log off users

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if Subject ID hyperlink does not log off user
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I click on first alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click on Subject ID hyperlink on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "CustomerSummary"
    And I log out

    Examples:
      | User                  |
      | test_coe_analyst      |
      | test_coe_investigator |

  Scenario Outline: Checking if Detailed hyperlink does not log off user
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I click on first alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click on Detailed hyperlink on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "CustomerSummary"
    And I log out

    Examples:
      | User                  |
      | test_coe_analyst      |
      | test_coe_investigator |