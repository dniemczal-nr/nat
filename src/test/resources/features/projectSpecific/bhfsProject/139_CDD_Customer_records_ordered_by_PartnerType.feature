#mvn clean verify -Dcucumber.filter.tags="@PRO_139_CDD_Customer_records_ordered_by_PartnerType"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_139_CDD_Customer_records_ordered_by_PartnerType
@BHFSGEP-1120
@screenshot

Feature: Project Specific - 139 - CDD_Customer_records_ordered_by_PartnerType(Ascending/Descending) from "Matching customer" section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD_Customer_records_ordered_by_PartnerType(Ascending/Descending) from "Matching customer" section
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and type "<partnerType>" and unit "<organizationUnit>"
    And I get first Customer Name on Customers Page
    Then I see text: "<partnerType>" in: " BKG_PARTNER_TYPE"

    Examples:
      | user  | customerType | partnerType | organizationUnit |
      | admin | Personal     | Chain       | Shared           |
      | admin | Personal     | Core        | Shared           |
      | admin | Personal     | Home        | Shared           |
      | admin | Personal     | MPP         | Shared           |

