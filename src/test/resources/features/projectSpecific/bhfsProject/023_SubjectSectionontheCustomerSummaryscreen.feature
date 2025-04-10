#mvn clean verify -Dcucumber.filter.tags="@PRO_023_SubjectSectionontheCustomerSummaryscreen" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@Smoke
@NetRevealGenericPermissionsCdd
@PRO_023_SubjectSectionontheCustomerSummaryscreen
@BHFSGEP-1676
@screenshot

Feature: Project Specific - 023 - Subject section on the Customer summary screen  - Verify Corporate/Personal Customers navigation to the proper customer Summary screen in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Corporate/Personal Customers Navigation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and category "<customerCategory>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustAssocSubjectsHeadSubjectstab"
    And I click on link in row: "1" in field "LINKED_CUSTOMER_NAME" in section id: "EIMBHFS_CustomerAssociatedCustomers_interactiveListTable_wrapper"
    Then I see link with text: "Summary"

    Examples:
      | user  | customerType | customerCategory | screen               |
#      | admin | Corporate    | Connected Party  | Company Overview     |
      | admin | Personal     | Connected Party  | Biographical Summary |