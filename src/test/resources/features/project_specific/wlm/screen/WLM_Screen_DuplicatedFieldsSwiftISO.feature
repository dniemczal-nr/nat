@all
@common
@P2
@WLM_DuplicatedFieldsSwiftISO
Feature: [WLM][P2][DNBPLATMIG-3983] Screen - Two new fields related to Swift ISO

  Background:
    Given I open environment

  @DNBPLATMIG-3983
  Scenario Outline: [AC S12] Two new fields related to Swift ISO
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I enter today's date into the field with name "Created Between From" from section with name "Search for WLM Alerts"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<datasource>" from dropdown list with name: "AT_DATASOURCE_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    Then I see page with title: "EIM: Alert: WSR"
    When I click on tab with part of label: "Parsed Fields"
    Then I assert that following values are not duplicated
      | FIELD NAME                      | VALUE                                |
      | creditor_account                | GB29NWBK60161331926819               |
      | creditor_address                | GB                                   |
      | creditor_agent_bic              | NWBKGB2L                             |
      | creditor_ctry                   | GB                                   |
      | creditor_name                   | OSAMA BIN LADEN                      |
      | debtor_account                  | 1234568400                           |
      | debtor_address                  | New York                             |
      | debtor_agent_bic                | CRESUS33                             |
      | debtor_ctry                     | US                                   |
      | debtor_name                     | ABC Corporation                      |
      | end_to_end_id                   | gww77777                             |
      | header_msg_id                   | NONREF                               |
      | instructed_agent_bic            | DNBAGB2L                             |
      | instructing_agent_bic           | CRESUS33                             |
      | interbank_settlement_amount     | EUR                                  |
      | interbank_settlement_currency   | EUR                                  |
      | intermediary_parties_currencies | EUR                                  |
      | mti                             | FIToFICstmrCdtTrf                    |
      | remittance_info                 | CINV/ABCD1234                        |
      | transaction_reference           | 20220613002                          |
      | uetr_supplementary_info         | 8a562c67-ca16-48ba-b074-63481be6f011 |
    And I logout from application


    Examples:
      | user  | password | datasource         |
      | admin | password | SWIFT_ISO_20022_CN |
      | admin | password | SWIFT_ISO_20022_DE |
      | admin | password | SWIFT_ISO_20022_DK |
      | admin | password | SWIFT_ISO_20022_FI |
      | admin | password | SWIFT_ISO_20022_GB |
      | admin | password | SWIFT_ISO_20022_NO |
      | admin | password | SWIFT_ISO_20022_SE |
      | admin | password | SWIFT_ISO_20022_SG |


