#mvn clean verify -Dcucumber.filter.tags="@PRO_161_Partner_Payout_Callback_WFA_Terminate_Partner" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_161_Partner_Payout_Callback_WFA_Terminate_Partner
@BHFSGEP-4996
@screenshot

Feature: Project Specific - 161 - Partner payout callback - WFA Terminate Partner

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Partner payout callback - WFA Terminate Partner
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and category "<customer category>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see value: "Block/Unblock Status" in field: "pairLeft captionspan_EIMBHFS_BlockUnblockStatus"
    And I see link with text: "Partner"
    When I click on link with text: "Partner"
    And I click element by text: "Terminate Partner"
    And I select value: "Terminate Partner - Outside BHFS risk appetite" from dropdown list with name: "REASON_CODE"
    And I select first value from dropdown list with name: "DISPLAY"
    And I enter value: "test" to text field with ValueName: "COMMENT"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in : "ab-notification success"
    And I see value: "Partner Termination Requested" in field: "pairRight fieldspan_EIMBHFS_BlockUnblockStatus "
    When I click on link with text: "Audit Log"
    Then I see text: "Terminate Partner - Outside BHFS risk appetite" in : " REASON_RESOURCE_KEY"
    And I see text: "Terminate Partner" in : " ACTION_RESOURCE_KEY"
    When I click on link with text: "Summary"
    And I click on link with text: "Partner"
    And I click element by text: "Terminate Partner"
    And I select value: "Terminate Partner - Outside BHFS risk appetite" from dropdown list with name: "REASON_CODE"
    And I select first value from dropdown list with name: "DISPLAY"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in : "ab-notification success"
    And I see value: "Partner Termination Requested" in field: "pairRight fieldspan_EIMBHFS_BlockUnblockStatus "
    When I click on link with text: "Audit Log"
    Then I see text: "Terminate Partner - Outside BHFS risk appetite" in : " REASON_RESOURCE_KEY"
    And I see text: "Terminate Partner" in : " ACTION_RESOURCE_KEY"

    Examples:
      | user         | customerType | customer category |
      | cdd-test3-l5 | Personal     | Retail            |