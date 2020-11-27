#mvn clean verify -Dtags="@91" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@91" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@ignore
@NetReveal
@91
@Screens
Feature: 91 Single Lookup Screen Feature

  Background:
    Given I open NetReveal Environment

  @91-1
    @Positive
    @P3
    @EBE000320-2883
  Scenario Outline: Verify that by default the radio button 'No' is selected
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "<Data Source>" on Single Lookup screen
    Then I assert that "No" option is checked on Single Lookup screen
    Examples:
      | Data Source        |
      | GenericTransaction |
      | SWIFT              |
      | SWIFT_MX           |
      | SWIFT_MX_CPL       |
      | Subject            |

  @91-2
    @Positive
    @P3
    @EBE000320-2883
  Scenario Outline: Verify that org unit is mandatory before the alerts are processed
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "<Data Source>" on Single Lookup screen
    And I enter following values to datasource fields on Single Lookup screen: "<Fields:Values without orgunit>"
    And I process values with storing alerts on Single Lookup screen
    Then I assert that I see an error or warning message
    When I enter following values to datasource fields on Single Lookup screen: "<Fields:Values with orgunit>"
    And I process values with storing alerts on Single Lookup screen
    Then I assert that I do not see any error or warning message

    Examples:
      | Data Source        | Fields:Values with orgunit                                                  | Fields:Values without orgunit           |
      | GenericTransaction | organization_id:Nordea Bank Denmark,intermediary_institution_1_name:Abu Ali | intermediary_institution_1_name:Abu Ali |
      | SWIFT              | organization:Nordea Bank Denmark,70_text:ROBERT MUGABE                      | 70_text:ROBERT MUGABE                   |
      | SWIFT_MX           | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE                | creditor_name:ROBERT MUGABE             |
      | SWIFT_MX_CPL       | organisation:Nordea Bank Denmark                                            | beneficiary_address_line:BELARUS        |
      | Subject            | organization:Nordea Bank Denmark                                            | subject_name:ROBERT MUGABE              |

  @91-3
    @Positive
    @P3
    @EBE000320-2883
  Scenario Outline: Verify that detection checks where alerts are generated are displayed at the top
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "<Data Source>" on Single Lookup screen
    And I enter following values to datasource fields on Single Lookup screen: "<Fields:Values>"
    And I process values with storing alerts on Single Lookup screen
    Then I assert that at least one alert was created on Single Lookup screen
    And I assert that checks where alerts are generated are displayed at the top on Single Lookup screen

    Examples:
      | Data Source        | Fields:Values                                                                                                                                                                      |
      | GenericTransaction | organization_id:Nordea Bank Denmark,intermediary_institution_1_name:Abu Ali                                                                                                        |
      | SWIFT              | organisation:Nordea Bank Denmark,70_text:ROBERT MUGABE                                                                                                                             |
      | SWIFT_MX           | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE                                                                                                                       |
      | SWIFT_MX           | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE,creditor_agent_bic:IR,ultimate_debtor_organization_issuer:IR                                                          |
      | SWIFT_MX           | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE,creditor_country:IR,remittance_additional_information:EK 30064,debtor_address_line:S Muhadjir                         |
      | SWIFT_MX           | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE,creditor_scheme_name:C P Trevor,ultimate_creditor_address_line:BELARUS                                                |
      | SWIFT_MX           | organisation:Nordea Bank Denmark,debtor_name:ROBERT MUGABE,ultimate_debtor_name:Son Muhadjir                                                                                       |
      | SWIFT_MX           | organisation:Nordea Bank Denmark,debtor_name:ROBERT MUGABE,creditor_agent_bic:IR,ultimate_debtor_organization_issuer:IR                                                            |
      | SWIFT_MX           | organisation:Nordea Bank Denmark,debtor_name:ROBERT MUGABE,remittance_additional_information:EK 30064,debtor_account:US991111200000001,header_settlement_account:US991111200000001 |
      | SWIFT_MX           | organisation:Nordea Bank Denmark,debtor_name:ROBERT MUGABE,remittance_additional_information:EK 30064,debtor_account:US991111200000086,header_settlement_account:US991111200000086 |
      | SWIFT_MX           | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE,ultimate_creditor_bicorbei:RCDFIQ,ultimate_debtor_bicorbei:RCDFIQ                                                     |

  @91-4
    @Positive
    @P3
    @EBE000320-2794
  Scenario Outline: Verify that detection checks where alerts are generated are displayed at the top
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "<Data Source>" on Single Lookup screen
    And I enter following values to datasource fields on Single Lookup screen: "<Fields:Values>"
    And I process values without storing alerts on Single Lookup screen
    Then I assert that at least one alert was created on Single Lookup screen
    And I assert that following values are highlighted in content field on Single Lookup screen "<Highlighted Values>"

    Examples:
      | Data Source | Fields:Values                                                | Highlighted Values |
      | SWIFT_MX    | organisation:Nordea Bank Denmark,creditor_name:ROBERT MUGABE | Robert Mugabe      |