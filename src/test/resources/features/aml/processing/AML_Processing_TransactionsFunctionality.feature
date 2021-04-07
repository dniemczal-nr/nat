@ignore
@REVIEW_ME
@all
@common
@P3
@Transactions
Feature: [AML][P3] Processing - More details in the Transaction Search Screen

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario:  Transactions - More details in the Transaction Search Screen
    When I run test for following jira stories: "DNBPLATMIG-487"
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Back Office->Transactions" to call screen
    And I click calendar icon button with hint: "Origination Date Between To Calendar Control"
    And I click button with label: "Today"
    And I enter value: "TXN-NUM-10-20090105" to text field: "SOURCE_TXN_NUM"
    When I run test for following jira stories: "DNBPLATMIG-487,DNBPLATMIG-965"
    And I click section with label: "OTHER TRANSACTION ATTRIBUTES"
    And I enter value: "5" to text field: "BRANCH_ID"
    And I click button with label: "Search"
    And I see following columns in section
      | COLUMN NAME          | SECTION NAME |
      | Counterparty Name    | List View    |
      | Counterparty Address | List View    |
      | Description          | List View    |
      | Account ID           | List View    |
      | Branch ID            | List View    |
    And I wait here for: "3" seconds
    When I run test for following jira stories: "DNBPLATMIG-487,DNBPLATMIG-965"
    And I see following values in table
      | VALUE                       | FIELD NAME           | ROW NUMBER | SECTION NAME |
      | Barnaby Tiffany             | COUNTER_PARTY_NAME   | 1          | List View    |
      | 2777 CONSCIOUSNESS STREET   | COUNTERPARTY_ADDRESS | 1          | List View    |
      | Lorem ipsum dolor sit amet. | MENTION              | 1          | List View    |
      | 5                           | BRANCH_ID            | 1          | List View    |
    And I see value: "REFACCTEST11020090105" in field: "ACCOUNT_SOURCE_REF_ID" in row: "1" in section name: "List View"
    And I click on link in row: "1" in field "SOURCE_TXN_NUM" in section name: "List View"
    And I see value: "SAJA SAJA" in field: "CUSTOMER_NAME"
    And I see value: "Lorem ipsum dolor sit amet." in field: "DESCRIPTION"
    And I click element with label: "Counterparty (Beneficiary)"
    And I see following values in field
      | VALUE                     | FIELD NAME                  |
      | Barnaby Tiffany           | BENEFICIARY_COUNTER_NAME    |
      | 2777 CONSCIOUSNESS STREET | BENEFICIARY_COUNTER_ADDRESS |
    When I run test for following jira stories: "DNBPLATMIG-985"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
#    And I enter value: "A202003101009" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click section with label: "Supplementary Attributes"
    And I select value: "SM" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
#    And I click on link in row: "1" in field " ALERT_IDENTIFIER" in section: "Matching Alerts"
#    And I click element by id: "AML_Alert_ContributingTransactionstab"
#    And I see no rows in section name: "Contributing Transactions"
#    And I click on link in row: "1" in field "TRANSACTIONS" in section: "AML__SMAlertDetectionDetails_v45"
#    And I see following values in table
#      | VALUE                 | FIELD NAME            | ROW NUMBER | SECTION NAME              |
#      | REFACCTEST32120090105 | ACCOUNT_SOURCE_REF_ID | 1          | Contributing Transactions |
##      | REFACCTEST33520090106 | ACCOUNT_SOURCE_REF_ID | 1          | Contributing Transactions |
#    And I click icon button with hint: "[Alt+B] Back"
#    And I click button with label: "Clear"
##    And I enter value: "A202002221010" to text field: "ALERT_IDENTIFIER"
#    And I click section with label: "Supplementary Attributes"
#    And I select value: "SM" from dropdown list with name: "SOURCE_SYSTEM"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field " ALERT_IDENTIFIER" in section: "Matching Alerts"
#    And I click element by id: "AML_Alert_ContributingTransactionstab"
#    And I see no rows in section name: "Contributing Transactions"
#    And I click on link in row: "1" in field "TRANSACTIONS" in section: "AML__SMAlertDetectionDetails_v45"
#    And I see following values in table
#      | VALUE                 | FIELD NAME            | ROW NUMBER | SECTION NAME              |
#      | REFACCTEST32120090105 | ACCOUNT_SOURCE_REF_ID | 1          | Contributing Transactions |
##      | REFACCTEST33520090106 | ACCOUNT_SOURCE_REF_ID | 1          | Contributing Transactions |
    And I select menu option: "Logout" to call screen
    Then I am on login page



    