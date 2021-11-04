#mvn clean verify -Dcucumber.filter.tags="@PRO_041_CDD_BkgPartnerTypeInEIM" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_041_CDD_BkgPartnerTypeInEIM
@BHFSGEP-1115
@screenshot

Feature: Project Specific - 041 - CDD Verify additional field BkgPartnerType In EIM  - In NR application verify the new additional field -BkgPartnerType

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Verify additional field BkgPartnerType In EIM
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with partner type "<partnerType>"
    Then I see value: "<partnerType>" in field: "BKG_PARTNER_TYPE sorting_1"

    Examples:
      | user  | partnerType |
      | admin | Home        |
      | admin | Core        |
      | admin | MPP         |