#mvn clean verify -Dtags="@AXAGC-1128" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-1128" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-412
@AXAGC-1128

Feature: Checks if workflow users can access customer summary screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: For "<User>" user check if he can access customer summary screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am providing and submitting a search criteria on Customers:
      | field       | value |
      | Customer ID | %1%   |
    And I click on first not locked account id link on Customers
    Then I assert that the screen ID of the page contains: "CustomerSummary"
    When I am on Home Page
    And I log out

    Examples:
      | User                             |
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