#mvn clean verify -Dcucumber.filter.tags="@PRO_148_ConfigureRiskFactor_SourceOfFundsRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_148_ConfigureRiskFactor_SourceOfFundsRisk
@BHFSGEP-3433
@screenshot

Feature: Project Specific - 148 - Configure Risk Factor - Source Of Funds Risk - screen changes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Configure Risk Factor - Source Of Funds Risk - screen changes
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see text: "Source of Funds" in : "EIMBHFS_BiographicalSummaryNew__EIMBHFS_BioSummary_CddRiskDivider"
    When I click element by id: "CDD_CustRiskHeadtab"
    Then I see text: "Source Of Funds Risk" in : "cell_CDD_ContributionCheckName_1"

    Examples:
      | user  | id    |
      | admin | 3453* |
