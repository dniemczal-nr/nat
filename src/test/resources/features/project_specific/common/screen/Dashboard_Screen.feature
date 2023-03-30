@all
@common
@P1
@DashboardScreen
Feature: [Dasboard][P1] Dashboard Screen

  Background:
    Given I open environment


  @DNBPLATMIG-3036
  Scenario Outline: [AC S1] Dashboard Screen - Case Name is editable and Case Details screen is not in correct format when CDD
  and WLM Cases opened ONLY from Cases Dashboard
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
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
  Scenario Outline: [AC S1] Dashboard Screen - Case Name is editable and Case Details screen is not in correct format when CDD
  and WLM Cases opened ONLY from Cases Dashboard
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "0101070003B"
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
  Scenario Outline: Application through an error on Alert Dashboard while Searching a alert type as WLM
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
    And I select current date to
    And I click section with label: "Alert Attributes"
    And I select value: "<domain>" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    And I do not see warning containing message: "DOMAIN_ID should be a valid number"
    And I logout from application
    Then I am on login page

    Examples:
      | domain                       |
      | AML                          |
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
      | WLM                          |
      | WLM - Filtering Transactions |
      | WLM - Sanctions & PEP        |

  @DNBPLATMIG-1282
  Scenario: [AC S3] More historic data available in dashboard
    #Test 1
    When I log into application by login: "admin" and password: "password"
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
    #Test 3 & 4
    When I select menu option: "Dashboards->WLM - Transaction Filtering MIS" to call screen
    And I enter value: "01/03/2021" to text field: "AT_TXN_UPDATE_DATE_FROM"
    And I enter value: "02/03/2022" to text field: "AT_TXN_UPDATE_DATE_TO"
    And I click button with label: "Submit"
    Then I see warning containing message: "The allowed difference between Alert Date Between From and To dates is exceeded"
    When I enter value: "01/03/2021" to text field: "AT_TXN_UPDATE_DATE_FROM"
    And I enter value: "01/03/2022" to text field: "AT_TXN_UPDATE_DATE_TO"
    And I click button with label: "Submit"
    Then I do not see warning containing message: "The allowed difference between Alert Date Between From and To dates is exceeded"
    When I enter value: "28/02/2020" to text field: "AT_TXN_UPDATE_DATE_FROM"
    And I enter value: "28/02/2021" to text field: "AT_TXN_UPDATE_DATE_TO"
    And I click button with label: "Submit"
    Then I do not see warning containing message: "The allowed difference between Alert Date Between From and To dates is exceeded"
    When I enter value: "28/02/2021" to text field: "AT_TXN_UPDATE_DATE_FROM"
    And I enter value: "28/02/2022" to text field: "AT_TXN_UPDATE_DATE_TO"
    And I click button with label: "Submit"
    Then I do not see warning containing message: "The allowed difference between Alert Date Between From and To dates is exceeded"
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Transaction Filtering MIS Alerts" to call screen
    And I enter value: "01/03/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I enter value: "02/03/2022" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I click button with label: "Submit"
    Then I see warning containing message: "The allowed difference between Alert Date Between From and To dates is exceeded"
    When I enter value: "01/03/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I enter value: "01/03/2022" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I click button with label: "Submit"
    Then I do not see warning containing message: "The allowed difference between Alert Date Between From and To dates is exceeded"
    When I enter value: "28/02/2020" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I enter value: "28/02/2021" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I click button with label: "Submit"
    Then I do not see warning containing message: "The allowed difference between Alert Date Between From and To dates is exceeded"
    When I enter value: "28/02/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I enter value: "28/02/2022" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I click button with label: "Submit"
    Then I do not see warning containing message: "The allowed difference between Alert Date Between From and To dates is exceeded"
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard" to call screen
    And I enter value: "01/03/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I enter value: "02/03/2022" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I click button with label: "Search"
    Then I see warning containing message: "The allowed difference between Created Between From and To dates is exceeded."
    When I enter value: "01/03/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I enter value: "01/03/2022" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I click button with label: "Search"
    Then I do not see warning containing message: "The allowed difference between Created Between From and To dates is exceeded."
    When I enter value: "28/02/2020" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I enter value: "28/02/2021" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I click button with label: "Search"
    Then I do not see warning containing message: "The allowed difference between Created Between From and To dates is exceeded."
    When I enter value: "28/02/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I enter value: "28/02/2022" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I click button with label: "Search"
    Then I do not see warning containing message: "The allowed difference between Created Between From and To dates is exceeded."
    #Test 5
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
    Then I click button with label: "Update"
    And I see success containing message: "Action completed successfully."
    When I select menu option: "Dashboards->Customers dashboards->CDD Customer Risk Overview" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Scored Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_DNB_EIM__CustomerDashboardScoredBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "Dashboards->Customers dashboards->CDD Customer Risk Contributions" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Scored Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_DNB_EIM__CustomerDashboardScoredBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Created Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_DNB_EIM__CasesDashboardCreatedBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "Dashboards->Cases dashboards->Case Overview - Case Reason" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Created Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_DNB_EIM__CasesDashboardCreatedBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "Dashboards->Cases dashboards->Case Overview - WLM Lists" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Created Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_DNB_EIM__CasesDashboardCreatedBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Created Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_EIM__AlertsDashboardCreatedBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "Dashboards->Alerts dashboards->CDD Alerts Risk Contributions" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Created Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_DNB_CDD_AlertsDashboardCreatedBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "Dashboards->Alerts dashboards->AML Alerts Dashboard" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Created Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_DNB_AML_AlertsDashboardCreatedBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Transaction Filtering MIS Alerts" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Alert Date Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_DNB_TransactionFilteringDashboardAlertdateBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP MIS Alerts" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Alert Date Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_DNB_TransactionFilteringDashboardAlertdateBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Created Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_EIM__AlertsDashboardCreatedBetweenHelp" in popup section
    And I click icon button with hint: "Close" in popup section
    When I select menu option: "WLM - Transaction Filtering MIS" to call screen
    And I click icon button with hint: "Search Help"
    Then I see value: "Alert Date Between From date must be no more than 9 months earlier than To date." in field: "fieldspan_DNB_TransactionFilteringDashboardAlertdateBetweenHelp " in popup section

