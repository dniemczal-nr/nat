@all
@screen
@P1
@DashboardScreen
Feature: [Dashboard][P1][DNBPLATMIG-1282] Screen Common - More historic data available in dashboard

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-1282_1
  Scenario: [AC S3] Filter MIS TF value validation
    #Test 2
    When I select menu option: "Dashboards->WLM - Transaction Filtering MIS" to call screen
    And I store value in field: "AT_TXN_UPDATE_DATE_TO" in section name: "Filter MIS TF"
    And I store value in field: "AT_TXN_UPDATE_DATE_FROM" in section name: "Filter MIS TF"
    And I select menu option: "Dashboards->Alerts dashboards->WLM - Transaction Filtering MIS Alerts" to call screen
    Then I see value: "[AT_TXN_UPDATE_DATE_FROM]" in field: "WW_CREATION_TIMESTAMP_FROM" in section name: "Filter Alerts MIS TF"
    And I see value: "[AT_TXN_UPDATE_DATE_TO]" in field: "WW_CREATION_TIMESTAMP_TO" in section name: "Filter Alerts MIS TF"
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard" to call screen
    Then I see value: "[AT_TXN_UPDATE_DATE_FROM]" in field: "WW_CREATION_TIMESTAMP_FROM" in section name: "Search for Alerts"
    And I see value: "[AT_TXN_UPDATE_DATE_TO]" in field: "WW_CREATION_TIMESTAMP_TO" in section name: "Search for Alerts"
    And I logout from application

    # Test 3
  @DNBPLATMIG-1282_2
    @DNBPLATMIG-3432
  Scenario Outline: [AC S3][DNBPLATMIG-3432] Validation dates on Dashboard page: <menuItem>
    When I select menu option: "Dashboards-><menuItem>" to call screen
    And I enter value: "<dateFrom>" to text field: "<fieldFrom>"
    And I enter value: "<dateTo>" to text field: "<fieldTo>"
    And I click button with label: "<button>"
    Then I do not see warning containing message: "The allowed difference between Created Date Between From and To dates is exceeded"
    And I logout from application

    Examples:
      | menuItem                                                  | dateFrom   | fieldFrom                  | dateTo     | fieldTo                  | button |
      | Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard | 01/03/2021 | WW_CREATION_TIMESTAMP_FROM | 01/03/2022 | WW_CREATION_TIMESTAMP_TO | Search |
      | Cases dashboards->Cases Dashboard                         | 19/04/2018 | CREATION_DATE_FROM         | 19/04/2022 | CREATION_DATE_TO         | Search |
      | Cases dashboards->Cases Dashboard                         | 19/04/2018 | CREATION_DATE_FROM         |            | CREATION_DATE_TO         | Search |
      | Cases dashboards->Cases Dashboard                         |            | CREATION_DATE_FROM         | 19/04/2022 | CREATION_DATE_TO         | Search |

    #Test 3 & 4
  @DNBPLATMIG-1282_2
  Scenario Outline: [AC S3] Validation dates on Dashboard page: <menuItem>
    When I select menu option: "Dashboards-><menuItem>" to call screen
    And I enter value: "<dateFrom>" to text field: "<fieldFrom>"
    And I enter value: "<dateTo>" to text field: "<fieldTo>"
    And I click button with label: "<button>"
    Then I see warning containing message: "The allowed difference between <message> Between From and To dates is exceeded"
    And I logout from application

    Examples:
      | menuItem                                                  | dateFrom   | fieldFrom                  | dateTo     | fieldTo                  | button | message    |
      # > 1 year
      | WLM - Transaction Filtering MIS                           | 01/03/2021 | AT_TXN_UPDATE_DATE_FROM    | 02/03/2022 | AT_TXN_UPDATE_DATE_TO    | Submit | Alert Date |
      # = 1 year
      | WLM - Transaction Filtering MIS                           | 01/03/2021 | AT_TXN_UPDATE_DATE_FROM    | 01/03/2022 | AT_TXN_UPDATE_DATE_TO    | Submit | Alert Date |
      | Alerts dashboards->WLM - Transaction Filtering MIS Alerts | 28/02/2020 | WW_CREATION_TIMESTAMP_FROM | 28/02/2021 | WW_CREATION_TIMESTAMP_TO | Submit | Alert Date |
       # > 1 year
      | Alerts dashboards->WLM - Transaction Filtering MIS Alerts | 01/03/2021 | WW_CREATION_TIMESTAMP_FROM | 02/03/2022 | WW_CREATION_TIMESTAMP_TO | Submit | Alert Date |
      # = 1 year
      | Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard | 01/03/2021 | WW_CREATION_TIMESTAMP_FROM | 02/03/2022 | WW_CREATION_TIMESTAMP_TO | Search | Created    |