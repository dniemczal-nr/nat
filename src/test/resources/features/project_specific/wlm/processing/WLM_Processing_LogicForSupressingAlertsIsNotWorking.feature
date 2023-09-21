@all
@wlm
@P1
@wlm_LogicForSupressingAlertsNotWorking

Feature: [WLM][P1][DNBPLATMIG-4621] Processing - Logic for supressing alerts in cust_xx where c/o and v/ is not occuring, is not working

  Background:
    Given I open environment

  @DNBPLATMIG-4621
  Scenario Outline: [AC S14] Changing Address for out of Norway
    When I log into application by login: "admin" and password: "password"
    And I send "1" number of messages with name: "DNBPLATMIG-4621_Cust.xml"
    And I go to Customer with name: "<custName>"
    And I click on tab with label: "Alerts"
    Then I see following values in table
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | CDD - Customer Acceptance | DOMAIN_CODE | 1          | All Alerts   |
      | WLM - Sanctions & PEP     | DOMAIN_CODE | 2          | All Alerts   |
    When I run DB update: "UPDATE CUSTOMERS SET FULL_ADDRESS='Morska 1, Siedlce, 25, PL', ADDRESS='Morska 1', CITY='Siedlce', POSTAL_CODE='25-222',COUNTRY_OF_RESIDENCE='PL'WHERE CUSTOMER_NAME='<custName>'"
    And I click refresh button
    Then I see following values in table
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | CDD - Customer Acceptance | DOMAIN_CODE | 1          | All Alerts   |
      | WLM - Sanctions & PEP     | DOMAIN_CODE | 2          | All Alerts   |

    Examples:
      | custName         |
      | Henrik Lundqvist |