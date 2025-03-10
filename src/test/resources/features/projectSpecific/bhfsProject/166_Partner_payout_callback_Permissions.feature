#mvn clean verify -Dcucumber.filter.tags="@PRO_166_Partner_payout_callback_Permissions" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_166_Partner_payout_callback_Permissions
@BHFSGEP-4994
@screenshot

Feature: Project Specific - 166 - Partner payout callback - Permissions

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
    And I do not see link with text: "Partner"

    Examples:
      | user                 | customerType | customer category |
#      | cdd-test-l2          | Personal     | Retail            |
#      | test-amlsupervisor   | Personal     | Retail            |
      | test-wlmsupervisor   | Personal     | Retail            |
      | test-cddinvestigator | Personal     | Retail            |
#      | test-amlinvestigator | Personal     | Retail            |
      | test-wlminvestigator | Personal     | Retail            |