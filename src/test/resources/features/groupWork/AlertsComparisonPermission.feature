#mvn clean verify -Dtags="@TestCaseId:TESTAUTOAI-451" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@messagecomparison" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-451
@AXAGC-1208

Feature: Tests alert comparison button visibility on Home page

  Background:
    Given I open NetReveal Environment

  @AXAGC-Smoke
  Scenario Outline: Check if compare button is visible for user
    When I log into NetReveal as "<USER>"
    And I assert that Compare button is visible on Home page
    And I log out

    Examples:
      | USER                             |
      | test_coe_investigator            |
      | test_coe_supervisor_l2           |
      | test_coe_analyst                 |
      | test_coe_qa_analyst              |

  @AXAGC-Smoke
  Scenario Outline: Check if compare button is not visible for user
    When I log into NetReveal as "<USER>"
    And I assert that Compare button is not visible on Home page
    And I log out

    Examples:
      | USER                             |
      | test_cdd_investigator            |
      | test_cdd_supervisor              |
      | test_aml_entity_alert_supervisor |
      | test_aml_entity_investigator     |
      | test_aml_alert_analyst           |
      | test_cdd_amlo                    |
