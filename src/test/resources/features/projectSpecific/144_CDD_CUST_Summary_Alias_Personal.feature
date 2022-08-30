#mvn clean verify -Dcucumber.filter.tags="@PRO_144_CDD_CUST_Summary_Alias_Personal" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_144_CDD_CUST_Summary_Alias_Personal
@BHFSGEP-1266
@screenshot

Feature: Project Specific - 144 - CDD_CUST_Summary_Alias -Personal

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD_CUST_Summary_Alias -Personal
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with ctype "<customerType>" and ptype "<partnerType>" and category "<customerCategory>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see value: "<partnerType>" in field: "ab-value ab-read-only ab-text-field"
    And I see text: "Alias" in : "pairLeft captionspan_EIMBHFS_Alias_CP"

    Examples:
      | user  | customerType | partnerType | customerCategory |
      | admin | Personal     | Home        | Connected Party  |
      | admin | Personal     | MPP         | Connected Party  |