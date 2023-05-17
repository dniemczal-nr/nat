@ignore
@UNDONE
@common
@P1
@WLM_InactiveCustMappedToWlmPaymentAlert

Feature: [WLM][P1][DNBPLATMIG-4101] Permissions - [HOT FIX] Inactive Customers are getting mapped to WLM Payment Alerts

# Multiple Customer not ready
  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4101_1
  Scenario Outline: [AC S12] Multiple customer
    When I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    And I click on tab with part of label: "Message Details"
    Then I see following values in table
      | VALUE                                 | FIELD NAME           | ROW NUMBER | SECTION NAME    |
      | Multiple customers have been detected | MessageDetailsCustNo | 1          | Message Details |
    When I click icon button with hint: "Customer Details"
    Then I see following values in table in popup section
      | VALUE     | FIELD NAME                                         | ROW NUMBER |
      | <custID>  | cell_Customer_Details_PopUp_Customer_Source_Ref_Id | <rowNo>    |
      | <orgUnit> | cell_Customer_Details_PopUp_OrgUnit                | <rowNo>    |
    When I click on link in row: "<rowNo>" in field "cell_Customer_Details_PopUp_Customer_Source_Ref_Id" in popup name: "Customer Details"
    Then I see page with title: "EIM: Customer: <custName>"
    When I click on tab with label: "CDD Risk"
    Then I see value: "<orgUnit>" in field: "pairRight fieldspan_DNB_CDD_OrgUnit"
    When I select value: "CUSTOMER_ID, CUSTOMER_SOURCE_REF_ID" from "ALERT_HEADER" where "at_message_identifier = '<messageID>'"
    Then I assert that SELECT query returned following values
      | COLUMN NAME            | VALUE    |
      | CUSTOMER_ID            | null     |
      | CUSTOMER_SOURCE_REF_ID | <custID> |
    And I logout from application

    Examples:
      | messageID | custID    | custName      | orgUnit | rowNo |
      | Real test | 900187753 | Romelu Lukaku | SMNO    | 1     |
      | Real test | 900187753 | Romelu Lukaku | LCNO    | 2     |

  @DNBPLATMIG-4101_2
  Scenario Outline: [AC S12] One customer
    When I run DB update: "UPDATE CUSTOMERS SET CUSTOMER_STATUS_CODE = 'A' WHERE CUSTOMER_SOURCE_REF_ID = '<custID>'"
    And I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    And I click on tab with part of label: "Message Details"
    Then I see following values in table
      | VALUE    | FIELD NAME           | ROW NUMBER | SECTION NAME    |
      | <custID> | MessageDetailsCustNo | 1          | Message Details |
    When I click on link with text: "<custID>"
    Then I see page with title: "EIM: Customer: <custName>"
    When I click on tab with label: "Alerts"
    And I click on tab with part of label: "Open WLM Alerts"
    Then I see part of value: "WDR" in field: "ALERT_IDENTIFIER"
    When I click on link with text: "WDR"
    And I click on tab with part of label: "Alert Details"
    Then I see value: "<custID>" in field: "pairRight fieldspan_WLM_AlertDetails_CustomerID"
    When I select value: "CUSTOMER_ID, CUSTOMER_SOURCE_REF_ID" from "ALERT_HEADER" where "AT_MESSAGE_IDENTIFIER='<messageID>'"
    Then I assert that SELECT query returned following values
      | COLUMN NAME            | VALUE    |
      | CUSTOMER_ID            | <custID> |
      | CUSTOMER_SOURCE_REF_ID | <custID> |
    And I logout from application

    Examples:
      | messageID    | custID      | custName       |
      | One customer | 13201050000 | AHMAD ZERFAOUI |