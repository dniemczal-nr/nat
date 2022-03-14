#mvn clean verify -Dcucumber.filter.tags="@PRO_098_RenameCustomerID_Brandfields_CustomerSummary" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_098_RenameCustomerID_Brandfields_CustomerSummary
@BHFSGEP-2687
@screenshot

Feature: Project Specific - 098 - Rename Customer ID, Brand fields on P/C Customer Summary & Full Record screens, section caption for Customer > Subjects > Customers (8.3)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Rename Customer ID, Brand fields on P/C Customer Summary & Full Record screens
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and category "<customerCategory>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link with text: "<screen>"
    Then I see value: "Subject ID" in field: "pairLeft captionspan_EIMBHFS_BioSummary_CustRefID_CCP"
    And I see value: "Brand On-boarding Date" in field: "pairLeft captionspan_EIMBHFS_Brand_Onboarding_Date_Pers_CP"
    When I click on link with text: "Subjects"
    Then I see link with text: "Customers and Subjects"

    Examples:
      | user  | customerType | customerCategory | screen               |
      | admin | Corporate    | Connected Party  | Company Overview     |
      | admin | Corporate    |                  | Company Overview     |
      | admin | Personal     | Connected Party  | Biographical Summary |
      | admin | Personal     |                  | Biographical Summary |