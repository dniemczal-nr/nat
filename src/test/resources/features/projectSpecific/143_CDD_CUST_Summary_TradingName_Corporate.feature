#mvn clean verify -Dcucumber.filter.tags="@PRO_143_CDD_CUST_Summary_TradingName_Corporate" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_143_CDD_CUST_Summary_TradingName_Corporate
@BHFSGEP-1265
@screenshot

Feature: Project Specific - 143 - CDD_CUST_Summary_TradingName - Corporate

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD_CUST_Summary_TradingName - Corporate
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and type "<partnerType>" and unit "<organizationUnit>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see value: "<partnerType>" in field: "ab-value ab-read-only ab-text-field"
    And I see text: "Trading Name" in : "pairLeft captionspan_EIMBHFS_Trading_Name"

    Examples:
      | user  | customerType | partnerType | organizationUnit |
      | admin | Corporate    | Home        | Shared           |
      | admin | Corporate    | MPP         | Shared           |