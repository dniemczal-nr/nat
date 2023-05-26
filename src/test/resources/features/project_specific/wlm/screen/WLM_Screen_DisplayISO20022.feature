@all
@screen
@P2
@WLM_DisplayISO20022
Feature: [WLM][P2][DNBPLATMIG-3923] Screen - Display ISO20022 Message Details on the screen

  Background:
    Given I open environment

  @DNBPLATMIG-3923
  Scenario Outline: [AC S12] Display ISO20022 Message Details on the screen
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I enter today's date into the field with name "Created Between From" from section with name "Search for WLM Alerts"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "SWIFT_ISO_20022_NO" from dropdown list: "AT_DATASOURCE_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    Then I see page with title: "EIM: Alert:"
    And I assert that value "TransactionId" from section "Message Details" is equal to value "transaction_reference" from section "Parsed Fields: 5000"
    And I logout from application

    Examples:
      | user  | password |
      | admin | password |