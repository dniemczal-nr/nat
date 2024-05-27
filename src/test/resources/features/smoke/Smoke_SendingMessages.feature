@all
@smoke
@P2
@Smoke_SendingMessageFeature

Feature: Smoke - Sending Message

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @smoke_sendingMessage
  Scenario Outline: Sending messages
    When I send "<number>" number of messages with name: "<fileName>"
    And I logout from application

    Examples: 
      # CustId: 4716KVH
      | number | fileName                        |
      | 1      | DNBPLATMIG-4716_CustomerKVH.xml |
      # Alert with datasource: SWIFT_DE
      | 1      | DNBPLATMIG-4549_SWIFT_DE.xml    |

  @smoke_sendingMessageValidationCustomer
  Scenario Outline: Validation of appearance of values from messages - Customer
    When I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I see value: "<custID>" in field: "CUSTOMER_SOURCE_REF_ID" in the table
    And I logout from application

    Examples:
      | custID  |
      | 4716KVH |

  @smoke_sendingMessageValidationAlert
  Scenario Outline: Validation of appearance of values from messages - Customer
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<datasource>" from dropdown list with name: "AT_DATASOURCE_ID"
    And I click button with label: "Search"
    Then I see value: "<datasource>" in field: "AT_DATASOURCE_ID" in the table
    And I logout from application

    Examples:
      | datasource |
      | SWIFT_DE   |