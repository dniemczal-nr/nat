#mvn clean verify -Dcucumber.filter.tags="@PRO_159_Partner_Payout_Callback_Customerscreens" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_159_Partner_Payout_Callback_Customerscreens
@BHFSGEP-4990
@screenshot

Feature: Project Specific - 159 - Partner payout callback - Customer screens

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Partner payout callback - Customer screens
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and category "<customer category>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see value: "Block/Unblock Status" in field: "pairLeft captionspan_EIMBHFS_BlockUnblockStatus"
    And I see link with text: "Partner"
    When I click on link with text: "Partner"
    Then I see link with title: "Block Pay-Out"
    And I see link with title: "Un-Block Pay-Out"
    And I see link with title: "Terminate Partner"

    Examples:
      | user  | customerType | customer category |
      | admin | Personal     | Retail            |
      | admin | Corporate    | Retail            |
