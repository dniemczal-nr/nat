#mvn clean verify -Dtags="@AXAGC-1563" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-685" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@AXAGC-1586

Feature: To check if alerts for users can see Network Tab

  Background:
    Given I open NetReveal Environment

  Scenario Outline: To check if user <USER> can see Network Tab on Alert Details Page
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And  I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "AlertDetails"
    When I navigate to "Network" tab on Alert Details Page
    And I log out

    Examples:
      | USER                             |
      | test_aml_alert_supervisor        |
      | test_aml_entity_alert_supervisor |
      | test_cdd_amlo                    |
      | test_aml_coe_qa_analyst          |
      | test_aml_entity_alert_supervisor |
      | test_aml_entity_qa_analyst       |
      | test_cdd_investigator            |
      | test_cdd_entity_alert_supervisor |
      | test_cdd_entity_qa_analyst       |
      | test_coe_investigator            |
      | test_coe_supervisor_l2           |
      | test_coe_qa_analyst              |
      | test_entity_alert_supervisor     |
      | test_entity_qa_analyst           |


  Scenario Outline: To check if user <USER> can see Network Tab on Alert Details Page
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "AlertDetails"
    When I navigate to "Network" tab on Alert Details Page
    And I log out

    Examples:
      | USER                             |
      | test_coe_analyst                 |



  Scenario Outline: To check if user <USER> can see Network Tab on Alert Details Page
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next AMM Alert"
    Then I assert that the screen ID of the page contains: "AlertDetails"
    When I navigate to "Network" tab on Alert Details Page
    And I log out

    Examples:
      | USER                             |
      | test_aml_alert_analyst           |

  Scenario Outline: To check if user <USER> can see Network Tab on Case Details Page
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "CaseDetails"
    When I navigate to "Network" tab on Case Details Page
    And I log out

    Examples:
      | USER                             |
      | test_aml_alert_supervisor        |
      | test_aml_entity_alert_supervisor |
      | test_cdd_amlo                    |
      | test_aml_entity_investigator     |
      | test_aml_coe_qa_analyst          |
      | test_aml_entity_alert_supervisor |
      | test_aml_entity_qa_analyst       |
      | test_cdd_investigator            |
      | test_cdd_entity_alert_supervisor |
      | test_cdd_entity_qa_analyst       |
      | test_coe_investigator            |
      | test_coe_supervisor_l2           |
      | test_coe_qa_analyst              |
      | test_entity_alert_supervisor     |
      | test_entity_qa_analyst           |


  Scenario Outline: To check if user <USER> can see Network Tab on Customer Details Page
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    When I am providing and submitting a search criteria on Customers:
      | field       | value |
      | Customer ID | %1%   |
    And I click on first not locked account id link on Customers
    Then I assert that the screen ID of the page contains: "CustomerSummary"
    When I select "Network" tab on Personal Customer Summary screen
    And I log out

    Examples:
      | USER                             |
      | test_aml_alert_supervisor        |
      | test_aml_entity_alert_supervisor |
      | test_cdd_amlo                    |
      | test_aml_alert_analyst           |
      | test_aml_entity_investigator     |
      | test_aml_coe_qa_analyst          |
      | test_aml_entity_alert_supervisor |
      | test_aml_entity_qa_analyst       |
      | test_cdd_investigator            |
      | test_cdd_entity_alert_supervisor |
      | test_cdd_entity_qa_analyst       |
      | test_coe_analyst                 |
      | test_coe_investigator            |
      | test_coe_supervisor_l2           |
      | test_coe_qa_analyst              |
      | test_entity_alert_supervisor     |
      | test_entity_qa_analyst           |

