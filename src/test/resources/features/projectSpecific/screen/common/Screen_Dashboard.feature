@all
@screen
@P2
@DashboardScreen
Feature: [Dashboard][P2] Screen Common - Dashboard

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3644
  Scenario: [AC S7][DNBPLATMIG-3644] Dashboard screen performance is too slow - WLM Transaction Filtering MIS
    When I select menu option: "Dashboards->WLM - Transaction Filtering MIS" to call screen
    And I enter value: "04/07/2020" to text field: "AT_TXN_UPDATE_DATE_FROM"
    And I select current date for field: "Alert Date Between To Calendar Control"
    And I click button with label: "Submit"
    Then I see warning containing message: "The allowed difference between Alert Date Between From and To dates is exceeded. Check Search Help."
    And I logout from application

  @DNBPLATMIG-3400
  Scenario: [AC S7][DNBPLATMIG-3400] Graph Name is not correct on WLM-Sanctions & PEP MIS Dashboard as implemented as per DNBPLATMIG-2780
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP MIS Alerts" to call screen
    Then I see element with label: " Source"
    And I logout from application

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
