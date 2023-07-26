#mvn clean verify -Dcucumber.filter.tags="@PRO_040_CDD_CUST_Summary_PartnerTypePersonal" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_040_CDD_CUST_Summary_PartnerTypePersonal
@BHFSGEP-1121
@screenshot

Feature: Project Specific - 040 - CDD CUST Summary PartnerType Personal - Verify PartnerType in CDD- risk_customer summary screen (BioGraphical Summary section)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD CUST Summary PartnerType Personal
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and type "<partnerType>" and unit "<organizationUnit>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see value: "<partnerType>" in field: "ab-value ab-read-only ab-text-field"

    Examples:
      | user  | customerType | partnerType | organizationUnit |
      | admin | Personal     | Home        | Shared           |
      | admin | Personal     | MPP         | Shared           |
      | admin | Personal     | Core        | Shared           |
      | admin | Personal     | Chain       | Shared           |