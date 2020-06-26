#mvn clean verify -Dtags="@TestCaseId:TESTAUTOAI-495" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-484" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@NoTimeToFail
@TestCaseId:TESTAUTOAI-495
@AXAGC-1330

Feature: Check if Customer ID based search is working in Operations Search page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if Customer ID based search is working in Operations Search page
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Back Office->Operations"
    Then I assert that the screen ID of the page contains: "INS_Operation_Search"
    When I provide and submit a search criteria on Operation Search page:
      | field                       | value      |
      | Customer ID                 | %5%        |
      | Operation Date Between From | 05/04/2010 |
    Then I assert that there is no error message on Operation Search page
    When I provide and submit a search criteria on Operation Search page:
      | field                       | value      |
      | Customer ID                 | %5%        |
      | Operation Date Between From | 05/04/2010 |
    And I click on first operation id link on Operation Search page
    Then I assert that the screen ID of the page contains: "INS__iOperationSummaryDetails"
    And I log out

    Examples:
      | USER                             |
      | test_coe_investigator            |
      | test_coe_supervisor_l2           |
      | test_entity_alert_supervisor     |
      | test_coe_qa_analyst              |
      | test_cdd_investigator            |
      | test_cdd_entity_alert_supervisor |
      | test_aml_alert_supervisor        |
      | test_aml_entity_investigator     |
      | test_aml_entity_alert_supervisor |
      | test_group_compliance            |
      | test_cdd_amlo                    |
      | test_aml_entity_qa_analyst       |
      | test_cdd_entity_qa_analyst       |
      | test_aml_coe_qa_analyst          |
      | test_entity_qa_analyst           |