#mvn clean verify -Dcucumber.filter.tags="@PRO_043_CDD_CUST_Summary_PartnerType_ConnectedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_043_CDD_CUST_Summary_PartnerType_ConnectedParty
@BHFSGEP-1138
@screenshot

Feature: Project Specific - 043 - CDD CUST Summary PartnerType with connected party - Verify PartnerType in CDD- risk with connected party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD CUST Summary PartnerType with connected party
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with ctype "<customerType>" and ptype "<partnerType>" and category "<customerCategory>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see value: "<partnerType>" in field: "ab-value ab-read-only ab-text-field"

    Examples:
      | user  | customerType | partnerType | customerCategory |
      | admin | Personal     | Home        | Connected Party  |
      | admin | Personal     | MPP         | Connected Party  |
      | admin | Corporate    | Core        | Connected Party  |
      | admin | Corporate    | Chain       | Connected Party  |