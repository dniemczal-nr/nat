#mvn clean verify -Dcucumber.filter.tags="@PRO_042_CDD_CUST_Summary_PartnerTypeCorporate" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_042_CDD_CUST_Summary_PartnerTypeCorporate
@BHFSGEP-1122
@screenshot

Feature: Project Specific - 042 - CDD CUST Summary PartnerType Corporate - Verify PartnerType in CDD- risk_customer summary screen (Company section )

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD CUST Summary PartnerType Corporate
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and type "<partnerType>" and unit "<organizationUnit>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see value: "<partnerType>" in field: "ab-value ab-read-only ab-text-field"

    Examples:
      | user  | customerType | partnerType | organizationUnit |
      | admin | Corporate    | Home        | Shared           |
      | admin | Corporate    | MPP         | Shared           |
      | admin | Corporate    | Core        | Shared           |
      | admin | Corporate    | Chain       | Shared           |