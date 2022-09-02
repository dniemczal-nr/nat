#mvn clean verify -Dcucumber.filter.tags="@PRO_162_Partner_Payout_Callback_WFA_BlockPayOut" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_162_Partner_Payout_Callback_WFA_BlockPayOut
@BHFSGEP-4995
@screenshot

Feature: Project Specific - 162 - Partner payout callback - WFA Block Pay-Out

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Partner payout callback - WFA Block Pay-Out
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and category "<customer category>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see value: "Block/Unblock Status" in field: "pairLeft captionspan_EIMBHFS_BlockUnblockStatus"
    And I see link with text: "Partner"
    When I click on link with text: "Partner"
    And I click element by text: "Block Pay-Out"
    And I select value: "Block Payout - EDD Required" from dropdown list with name: "REASON_CODE"
    And I select value: "Block Payout - Positive Sanctions Match" from dropdown list with name: "REASON_CODE"
    And I select value: "Block Payout - Additional Information Required" from dropdown list with name: "REASON_CODE"
    And I select value: "Block Payout - EDD Required" from dropdown list with name: "REASON_CODE"
    And I select value: "Block Payout - Other" from dropdown list with name: "REASON_CODE"
    And I select first value from dropdown list with name: "DISPLAY"
    And I enter value: "test" to text field with ValueName: "COMMENT"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in : "ab-notification success"
    And I see value: "Block Requested" in field: "pairRight fieldspan_EIMBHFS_BlockUnblockStatus "
    When I click on link with text: "Audit Log"
    Then I see text: "Block Payout - Other" in : " REASON_RESOURCE_KEY"
    And I see text: "Block Pay-Out" in : " ACTION_RESOURCE_KEY"
    And I see text: "test" in : " COMMENT_TEXT"
    When I click on link with text: "Summary"
    And I click on link with text: "Partner"
    And I click element by text: "Block Pay-Out"
    And I select value: "Block Payout - EDD Required" from dropdown list with name: "REASON_CODE"
    And I select first value from dropdown list with name: "DISPLAY"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in : "ab-notification success"
    And I see value: "Block Requested" in field: "pairRight fieldspan_EIMBHFS_BlockUnblockStatus "
    When I click on link with text: "Audit Log"
    Then I see text: "Block Payout - EDD Required" in : " REASON_RESOURCE_KEY"
    And I see text: "Block Pay-Out" in : " ACTION_RESOURCE_KEY"

    Examples:
      | user         | customerType | customer category |
      | cdd-test3-l5 | Personal     | Retail            |