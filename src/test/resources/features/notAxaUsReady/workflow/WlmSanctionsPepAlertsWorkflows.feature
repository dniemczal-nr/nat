#mvn clean verify -Dtags="@AXAGC-496" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@TESTAUTOAI-341
@AXAGC-496
@P2
@HappyNewSprint

Feature: Set of queues for WLM Sanction and PEP alerts

  Background:
    Given I open NetReveal Environment

  @AXAGC-Smoke
  Scenario Outline: To check if selected users are created
    When I log into NetReveal as "<users>"
    And I am on Home Page
    Then I assert that the screen ID of the page contains: "EIM_InvestigatorHomePage"
    When I am on Main Menu
    And I am logging out
    Examples:
      | users             |
      | test_coe_analyst2 |
      | test_coe_analyst3 |
      | test_coe_analyst4 |

  @ignore
  @AXAGC-Sanctions
  Scenario: To check next Sanction alerts
    When I log into NetReveal as "test_coe_analyst2"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save alert identifier value for opened alert on WLM Alert Details page
    Then I assert that Check Name column contains following key words on WLM Alert Details page:
      | black list |
    And I assert that REASON_GROUP column in ALERT_REASONS table contains "black list" in database
    When I am on Main Menu
    And I am logging out

  @ignore
  @AXAGC-Pep
  Scenario: To check next PEP alerts
    When I log into NetReveal as "test_coe_analyst3"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save alert identifier value for opened alert on WLM Alert Details page
    Then I assert that Check Name column contains following key words on WLM Alert Details page:
     | PEP |
    And I assert that REASON_GROUP column in ALERT_REASONS table contains "PEP" in database
    When I am on Main Menu
    And I am logging out

  @ignore
  @AXAGC-Others
  Scenario: To check next Other alerts
    When I log into NetReveal as "test_coe_analyst4"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save alert identifier value for opened alert on WLM Alert Details page
    Then I assert that Check Name column contains following key words on WLM Alert Details page:
     | negative media |
    And I assert that REASON_GROUP column in ALERT_REASONS table contains "negative media" in database
    When I am on Main Menu
    And I am logging out