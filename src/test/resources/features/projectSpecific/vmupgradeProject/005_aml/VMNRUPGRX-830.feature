#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-830" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-830
@aml_regression
@aml_regression_set_01
@full_regression

Feature: [VMNRUPGRX-830] NU-1184 For Manual AML Alert, Unable to change main customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: For Manual AML Alert, Unable to change main customer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                     |
      | Assignment        | <user>                    |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Description       | VMNRUPGRX-830                      |
      | Organization Unit | Virgin Money UK                    |
      | Score             | 55                        |
      | Due Date          | default                   |
    Then I assert that Alert is created on Alert Details Page
    And I assert that Alert status is "Triage" on Alert Details Page
    And I click on element with XPath: "//span[text()='Subjects']"
    And I click on element with XPath: "//a[@title='Link Customer To Alert']"
    And I enter value: "A%" to text field with Id: "VMEIM__SearchCustomer_Search__EIM_SearchCustomer_CustomerName"
    And I enter value: "Armed%" to text field with Id: "EIM__SearchCustomer_SearchResult_interactiveListTable_EIM_SearchCustomerResult_SelectCustomer_filterCell_0"
    And I click element by id: "Search"
    When I select first available Customer on Customer Details Page
    And I click on element with XPath: "//a[@title='Link Customer To Alert']"
    And I enter value: "B%" to text field with Id: "VMEIM__SearchCustomer_Search__EIM_SearchCustomer_CustomerName"
    And I enter value: "BV%" to text field with Id: "EIM__SearchCustomer_SearchResult_interactiveListTable_EIM_SearchCustomerResult_SelectCustomer_filterCell_0"
    And I click element by id: "Search"
    And I select first available Customer on Customer Details Page
    And I logout
    Examples:
      | user  |
      | admin |

