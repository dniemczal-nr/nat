#mvn clean verify -Dcucumber.filter.tags="@PRO_165_Partner_payout_callback_Permissions" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_165_Partner_payout_callback_Permissions
@BHFSGEP-4994
@screenshot

Feature: Project Specific - 165 - Partner payout callback - Permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Partner payout callback - Permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and category "<customer category>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see value: "Block/Unblock Status" in field: "pairLeft captionspan_EIMBHFS_BlockUnblockStatus"
    And I see link with text: "Partner"
    When I click on link with text: "Partner"
    Then I "<BlockPay-Out>" link with title: "Block Pay-Out"
    And I "<Un-Block Pay-Out>" link with title: "Un-Block Pay-Out"
    And I "<Terminate Partner>" link with title: "Terminate Partner"

    Examples:
      | user                 | customerType | customer category | BlockPay-Out | Un-Block Pay-Out | Terminate Partner |
      | cdd-test3-l5         | Personal     | Retail            | see          | see              | see               |
#      | aml-test-l5          | Personal     | Retail            | see          | see              | see               |
#      | cdd-test1            | Personal     | Retail            | see          | see              | donotsee          |
#      | aml-test-l4          | Corporate    | Retail            | see          | see              | donotsee          |
#      | test-wlml4           | Corporate    | Retail            | see          | see              | donotsee          |
#      | cdd-test2-l3         | Corporate    | Retail            | see          | donotsee         | donotsee          |
#      | aml-test-l3          | Personal     | Retail            | see          | donotsee         | donotsee          |
#      | test-wlml3           | Personal     | Retail            | see          | donotsee         | donotsee          |
