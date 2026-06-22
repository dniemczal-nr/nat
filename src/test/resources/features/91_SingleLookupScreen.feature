#mvn clean verify -Dtags="@91" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@91

Feature: 91 Single Lookup Screen Feature

  Background:
    Given I open NetReveal Environment

  @91-3
    @Positive
    @SingleLookup
  Scenario Outline: Verify that detection checks where alerts are generated and displayed at the top
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Processing Group to "<Processing Group>" on Single Lookup screen
    And I change Data Source to "<Data Source>" on Single Lookup screen
    And I enter following values to datasource fields on Single Lookup screen: "<Fields:Values>"
    And I process values with storing alerts on Single Lookup screen
    Then I assert that at least one alert was created on Single Lookup screen
    And I assert that checks where alerts are generated are displayed at the top on Single Lookup screen
    And I am on Main Menu
    And I log out

    @EBE000320-2883
    @Sanity
    @Sanity91-3
    @Sanity95_WLM
    @Sanity95
    Examples:
      | Processing Group     | Data Source | Fields:Values                                                |
      | WLM Processing Group | SWIFT_MX    | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE |

    @EBE000320-2883
    Examples:
      | Data Source | Fields:Values                                                                                                                                                                      |
      | SWIFT_MX    | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE,creditor_agent_bic:IR,ultimate_debtor_organization_issuer:IR                                                          |
      | SWIFT_MX    | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE,creditor_country:IR,remittance_additional_information:EK 30064,debtor_address_line:S Muhadjir                         |
      | SWIFT_MX    | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE,creditor_scheme_name:C P Trevor,ultimate_creditor_address_line:BELARUS                                                |
      | SWIFT_MX    | organisation:Nordea Bank Denmark,debtor_name:ROBERT MUGABE,ultimate_debtor_name:Son Muhadjir                                                                                       |
      | SWIFT_MX    | organisation:Nordea Bank Denmark,debtor_name:ROBERT MUGABE,creditor_agent_bic:IR,ultimate_debtor_organization_issuer:IR                                                            |
      | SWIFT_MX    | organisation:Nordea Bank Denmark,debtor_name:ROBERT MUGABE,remittance_additional_information:EK 30064,debtor_account:US991111200000001,header_settlement_account:US991111200000001 |
      | SWIFT_MX    | organisation:Nordea Bank Denmark,debtor_name:ROBERT MUGABE,remittance_additional_information:EK 30064,debtor_account:US991111200000086,header_settlement_account:US991111200000086 |
      | SWIFT_MX    | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE,ultimate_creditor_bicorbei:RCDFIQ,ultimate_debtor_bicorbei:RCDFIQ                                                     |