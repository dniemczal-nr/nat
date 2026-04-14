#mvn clean verify -Dcucumber.filter.tags="@331_Check_if_exlusion_list_is_not_visible_alert"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

@All
@NetRevealGenericPermissionsCdd
@331_Check_if_exlusion_list_is_not_visible_alert
@BHFS-4297
@Negative
@screenshot

Feature: Project Specific - 332 - Verifying Next Review Date changes

  Background:
    Given I open NetReveal Environment

  @BHFS-4316
  Scenario Outline: Verifying if change Next Review Date is possible
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subject->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I select value: "<customerType>" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I select value: "<customerCategory>" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link in section "pairRight fieldspan_EIMBHFS_BioSummary_NextReviewDate"
    And I enter value: "test" to text field with Id: "CDD_NextReviewDatePopUp__CDD_AuditComment"
    And I enter value: "14/12/2025" to text field with Id: "CDD_NextReviewDatePopUp__CDD_NextReviewDate"
    And I click button with label: "Today"
    And I click element by id: "CDD_NextReviewDatePopUpCDD_NextReviewDateSubmit20"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user   | customerType  |  customerCategory |
#      | admin  | Personal      | Retail            |
#      | admin  | Corporate     | Connected Party   |
#      | admin  | Corporate     | KYB_Review        |
      | admin  | Corporate     | Prospect          |
#      | admin  | Corporate     | Retail            |

  @NetRevealGenericPermissions
  @BHFS-4316
  @Negative
  Scenario Outline: Verifying if change Next Review Date is not visible
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subject->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I select value: "<customerType>" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I select value: "<customerCategory>" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I do not see link with id: "popup_null__EIMBHFS_BioSummary_NextReviewDate__CDD_NextReviewDatePopUp"

    Examples:
      | user   | customerType  |  customerCategory |
#      | admin  | Personal      | KYB_Review        |
      | admin  | Personal      | IDV-Review        |
      | admin  | Personal      | Prospect          |
