#mvn clean verify -Dcucumber.filter.tags="@PRO_147_CDD_CUST_TradingName_Alias-WLMAlert_ComparativeInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_147_CDD_CUST_TradingName_Alias-WLMAlert_ComparativeInformation
@BHFSGEP-1270
@screenshot

Feature: Project Specific - 147 - CDD_CUST_TradingName/Alias-WLMAlert_Comparative Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD_CUST_TradingName/Alias-WLMAlert_Comparative Information
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I enter value: "W%" to text field with Id: "EIMBHFS_CustomerAlerts_AllAlerts_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER sorting_1" in section id: "EIMBHFS_CustomerAlerts_AllAlerts_interactiveListTable_wrapper"
    Then I see link with text: "Assemble and View Alert Information"
    And I see link with text: "Comparative Information for Watchlist Entry ID"
    And I see text: "Trading Name/Alias" in: "cell_WLMBHFS_EntityFields_v47"

    Examples:
      | user  | id                |
      | admin | CUST-ALL-DATA-QA% |
