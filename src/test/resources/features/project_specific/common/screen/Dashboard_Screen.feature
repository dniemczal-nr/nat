@all
@screen
@P1
@DashboardScreen
Feature: [Dashboard][P1] Dashboard Screen

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3036
  Scenario Outline: [AC S1][DNBPLATMIG-3036] Case Name is editable and Case Details screen is not in correct format when CDD
  and WLM Cases opened ONLY from Cases Dashboard
    When I click on tab with label: "CDD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "UK LC" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    And I create new Case with narrativeCase: "test", type: "CDD - ODD", organizationUnit: "UK LC"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I select value: "<domain>" from tokenized list with name: "DNB_EIM__CasesDashboardDomain"
    And I click button with label: "Search"
    And I click element with label: "List View"
    And I see value: "<domain>" in field: "DOMAIN_CODE" in row: "1" in section name: "List View"
    And I click on link in row: "1" in field " CASE_NAME_LINK" in section name: "List View"
    And I click button with label: "Change Case Type"
    And I click button with label: "Cancel"
    And I logout from application

    Examples:
      | domain                    |
      | CDD - ODD                 |
      | CDD - Customer Acceptance |

  @DNBPLATMIG-3036
  Scenario Outline: [AC S1][DNBPLATMIG-3036] Case Name is editable and Case Details screen is not in correct format when CDD
  and WLM Cases opened ONLY from Cases Dashboard
    When I go to Customer with id: "0101070003B"
    And I click element with label: "Alerts"
    And I enter value: "WLM - Sanctions & PEP" to filter field: "Type/Sub-Type"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "UK LC" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I select value: "<domain>" from tokenized list with name: "DNB_EIM__CasesDashboardDomain"
    And I click button with label: "Search"
    And I click element with label: "List View"
    And I see value: "<domain>" in field: "DOMAIN_CODE" in row: "1" in section name: "List View"
    And I click on link in row: "1" in field " CASE_NAME_LINK" in section name: "List View"
    And I click button with label: "Change Case Type"
    And I click button with label: "Cancel"
    And I logout from application

    Examples:
      | domain                |
      | WLM - Sanctions & PEP |

  @DNBPLATMIG-2644
    @DNBPLATMIG-2058
  Scenario Outline: [DNBPLATMIG-2644] Application through an error on Alert Dashboard while Searching a alert type as WLM
    When I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
    And I select current date to
    And I click section with label: "Alert Attributes"
    And I select value: "<domain>" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    Then I do not see warning containing message: "DOMAIN_ID should be a valid number"
    And I logout from application

    Examples:
      | domain                       |
      | AML - Suspicious Activity    |
      | AML - Manual                 |
      | AML - External               |
      | AML - External Employee      |
      | AML - Employee               |
      | CDD - Customer Acceptance    |
      | CDD - Employee               |
      | CDD - ODD                    |
      | ODD - Employee               |
      | WLM - Employee               |
      | WLM - Filtering Transactions |
      | WLM - Sanctions & PEP        |

  @DNBPLATMIG-1282_1
  Scenario: [AC S3][DNBPLATMIG-1282] More historic data available in dashboard - validating dates
    #Test 1
   # And I select menu option: "Application Builder->Application Parameters" to call screen
   # And I select value: "DNB_MAIN" from dropdown list with name: "APPLICATION_ID"
   # And I enter value: "%MaxMonthsSpan" to text field: "APP_PARAM_NAME"
   # And I click button with label: "Filter"
   # Then I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "1" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "2" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "3" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "4" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "5" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "6" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "7" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "8" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "9" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "10" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "11" in section name: "Application Parameters"
   # And I see value: "12" in editable field: "APP_PARAM_VALUE" in row: "12" in section name: "Application Parameters"
    #Test 2
    When I select menu option: "Dashboards->WLM - Transaction Filtering MIS" to call screen
    Then I store value in field: "AT_TXN_UPDATE_DATE_TO" in section name: "Filter MIS TF"
    And I store value in field: "AT_TXN_UPDATE_DATE_FROM" in section name: "Filter MIS TF"
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Transaction Filtering MIS Alerts" to call screen
    Then I see value: "[AT_TXN_UPDATE_DATE_FROM]" in field: "WW_CREATION_TIMESTAMP_FROM" in section name: "Filter Alerts MIS TF"
    And I see value: "[AT_TXN_UPDATE_DATE_TO]" in field: "WW_CREATION_TIMESTAMP_TO" in section name: "Filter Alerts MIS TF"
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard" to call screen
    Then I see value: "[AT_TXN_UPDATE_DATE_FROM]" in field: "WW_CREATION_TIMESTAMP_FROM" in section name: "Search for Alerts"
    And I see value: "[AT_TXN_UPDATE_DATE_TO]" in field: "WW_CREATION_TIMESTAMP_TO" in section name: "Search for Alerts"
    And I logout from application

    # Test 3
  @DNBPLATMIG-1282_2
  Scenario Outline: [AC S3][DNBPLATMIG-1282] More historic data available in dashboard - validation dates on Dashboard page: <menuItem>
    When I select menu option: "Dashboards-><menuItem>" to call screen
    And I enter value: "<dateFrom>" to text field: "<fieldFrom>"
    And I enter value: "<dateTo>" to text field: "<fieldTo>"
    And I click button with label: "<button>"
    Then I do not see warning containing message: "The allowed difference between Created Date Between From and To dates is exceeded"
    And I logout from application

    Examples:
      | menuItem                                                  | dateFrom   | fieldFrom                  | dateTo     | fieldTo                  | button |
      | Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard | 01/03/2021 | WW_CREATION_TIMESTAMP_FROM | 01/03/2022 | WW_CREATION_TIMESTAMP_TO | Search |
      | Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard | 28/02/2020 | WW_CREATION_TIMESTAMP_FROM | 28/02/2021 | WW_CREATION_TIMESTAMP_TO | Search |
      | Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard | 28/02/2021 | WW_CREATION_TIMESTAMP_FROM | 28/02/2022 | WW_CREATION_TIMESTAMP_TO | Search |

    #Test 3 & 4
  @DNBPLATMIG-1282_2
  Scenario Outline: [AC S3][DNBPLATMIG-1282] More historic data available in dashboard - validation dates on Dashboard page: <menuItem>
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
      | WLM - Transaction Filtering MIS                           | 28/02/2020 | AT_TXN_UPDATE_DATE_FROM    | 28/02/2021 | AT_TXN_UPDATE_DATE_TO    | Submit | Alert Date |
      | WLM - Transaction Filtering MIS                           | 28/02/2021 | AT_TXN_UPDATE_DATE_FROM    | 28/02/2022 | AT_TXN_UPDATE_DATE_TO    | Submit | Alert Date |
      | Alerts dashboards->WLM - Transaction Filtering MIS Alerts | 28/02/2021 | WW_CREATION_TIMESTAMP_FROM | 28/02/2022 | WW_CREATION_TIMESTAMP_TO | Submit | Alert Date |
      | Alerts dashboards->WLM - Transaction Filtering MIS Alerts | 01/03/2021 | WW_CREATION_TIMESTAMP_FROM | 01/03/2022 | WW_CREATION_TIMESTAMP_TO | Submit | Alert Date |
      | Alerts dashboards->WLM - Transaction Filtering MIS Alerts | 28/02/2020 | WW_CREATION_TIMESTAMP_FROM | 28/02/2021 | WW_CREATION_TIMESTAMP_TO | Submit | Alert Date |
      | Alerts dashboards->WLM - Transaction Filtering MIS Alerts | 28/02/2021 | WW_CREATION_TIMESTAMP_FROM | 28/02/2022 | WW_CREATION_TIMESTAMP_TO | Submit | Alert Date |
       # > 1 year
      | Alerts dashboards->WLM - Transaction Filtering MIS Alerts | 01/03/2021 | WW_CREATION_TIMESTAMP_FROM | 02/03/2022 | WW_CREATION_TIMESTAMP_TO | Submit | Alert Date |
      # = 1 year
      | Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard | 01/03/2021 | WW_CREATION_TIMESTAMP_FROM | 02/03/2022 | WW_CREATION_TIMESTAMP_TO | Search | Created    |

    #Test 5
  @DNBPLATMIG-1282_3
  Scenario: [AC S3][DNBPLATMIG-1282] More historic data available in dashboard - adding parameters to Application Builder
    When I select menu option: "Application Builder->Application Parameters" to call screen
    And I enter value: "%MaxMonthsSpan" to text field: "APP_PARAM_NAME"
    And I enter value: "9" in row: "1" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "2" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "3" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "4" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "5" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "6" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "7" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "8" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "9" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "10" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "11" to field with name: "APP_PARAM_VALUE"
    And I enter value: "9" in row: "13" to field with name: "APP_PARAM_VALUE"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Update"
    Then I see success containing message: "Action completed successfully."
    And I logout from application

  @DNBPLATMIG-1282_4
  Scenario Outline: [AC S3][DNBPLATMIG-1282] More historic data available in dashboard - popup validation in <menuItem>
    When I select menu option: "Dashboards-><menuItem>" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "<messageBegin> Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_<fieldName>" in popup section
    When I click icon button with hint: "Close" in popup section
    And I logout from application


    Examples:
      | menuItem                                                  | fieldName                                             | messageBegin |
      | Customers dashboards->CDD Customer Risk Overview          | DNB_EIM__CustomerDashboardScoredBetweenHelp           | Scored       |
      | Customers dashboards->CDD Customer Risk Contributions     | DNB_EIM__CustomerDashboardScoredBetweenHelp           | Scored       |
      | Cases dashboards->Case Overview - Case Reason             | DNB_EIM__CasesDashboardCreatedBetweenHelp             | Created      |
      | Cases dashboards->Case Overview - WLM Lists               | DNB_EIM__CasesDashboardCreatedBetweenHelp             | Created      |
      | Alerts dashboards->Alerts Dashboard                       | EIM__AlertsDashboardCreatedBetweenHelp                | Created      |
      | Alerts dashboards->CDD Alerts Risk Contributions          | DNB_CDD_AlertsDashboardCreatedBetweenHelp             | Created      |
      | Alerts dashboards->AML Alerts Dashboard                   | DNB_AML_AlertsDashboardCreatedBetweenHelp             | Created      |
      | Alerts dashboards->WLM - Transaction Filtering MIS Alerts | DNB_TransactionFilteringDashboardAlertdateBetweenHelp | Created      |
      | Alerts dashboards->WLM - Sanctions & PEP MIS Alerts       | DNB_TransactionFilteringDashboardAlertdateBetweenHelp | Created      |
      | Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard | EIM__AlertsDashboardCreatedBetweenHelp                | Created      |
      | WLM - Transaction Filtering MIS                           | DNB_TransactionFilteringDashboardAlertdateBetweenHelp | Alert Date   |

