#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-1993" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1993
@aml_regression
@aml_regression_set_01
@full_regression

Feature: [VMNRUPGRX-1993] User is able to link same customer more than once to the AML alert while unlinking it removed the automatically linked customer and customer details in 'All subject section' and 'Subject' details section

  Background: Check if User is not able to link same customer more than once to the AML alert
    Given I open NetReveal Environment

  Scenario Outline:
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
      | Status          | New                       |
      | Alert Source    | SM                        |
    Then I see section with name: "Matching Alerts"
    When I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I wait here for: "3" seconds
    Then I see at least: "1" rows in All Alerts section
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    When I select the first available alert on All Alerts Page
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects20"
    And I click on element with XPath: "//*[@id='EIM_AlertCustomers_interactiveListTable']//th[normalize-space(.)='Change Main Customer']"
    And I click on element with XPath: "//*[@id='EIM_AlertCustomers_interactiveListTable']//th[normalize-space(.)='Change Main Customer']"
    And I get and store first Customer Id on Customers Page
    And I click button with label: "EIM_AlertCustomersEIM_AlertSubjects_LinkCustomer2"
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click link with title: "Select Customer:"
    Then I assert there are no duplicate customers in the Customers section
    And I assert there are no duplicate Main Customer values in the Customers section

    Examples:
      | user  |
      | admin |

