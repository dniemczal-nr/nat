#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-3879" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3879
@aml_regression
@aml_regression_set_03
@full_regression

Feature: [VMNRUPGRX-3879] [NU-2590] "Current Exemptions" Displaying Incorrect Information

  Background: Check if Current Exemptions are displayed correct information
    Given I open NetReveal Environment

  Scenario Outline:
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "%c%" to text field with Id: "VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"
    And I click button with label: "Search"
    Then I assert table with name "VMEIM_ListCustomersMatching_interactiveListTable" has at least one row
    When I select the first available Customer on Customers Page
    And I click on element with XPath: "//*[@id='EIM_CustExemtionsHeadtab']"
    And I select value: "Exempt_All (AML - Suspicious Activity)" from dropdown list with name: "SHARED_LIST_ID"
    And I select value: "Exempt customer" from dropdown list with name: "REASON"
    And I enter date value with offset 10 days to text field with id: "EIM_CustExemptCustomer__EIM_CustExemptCustomerExpiryDate"
    And I enter value: "test" to text field with Id: "EIM_CustExemptCustomer__EIM_CustExemptCustomerComments"
    And I click button with label: "EIM_CustExemptCustomerEIM_CustExemptAddOrUpdate0"
    #2Scenario:
    And I select value: "Exempt_CYB010 (AML - Suspicious Activity)" from dropdown list with name: "SHARED_LIST_ID"
    And I select value: "Exemption Expired" from dropdown list with name: "REASON"
    And I enter date value with offset 5 days to text field with id: "EIM_CustExemptCustomer__EIM_CustExemptCustomerExpiryDate"
    And I enter value: "test2" to text field with Id: "EIM_CustExemptCustomer__EIM_CustExemptCustomerComments"
    And I click button with label: "EIM_CustExemptCustomerEIM_CustExemptAddOrUpdate0"
    #3Scenario:
    And I select value: "Exempt_CYB010 (AML - Suspicious Activity)" from dropdown list with name: "SHARED_LIST_ID"
    And I select value: "Exemption Expired" from dropdown list with name: "REASON"
    And I enter date value with offset -5 days to text field with id: "EIM_CustExemptCustomer__EIM_CustExemptCustomerExpiryDate"
    And I enter value: "test2" to text field with Id: "EIM_CustExemptCustomer__EIM_CustExemptCustomerComments"
    And I click button with label: "EIM_CustExemptCustomerEIM_CustExemptAddOrUpdate0"
    And I get table with name "EIM_CustCurrentExemptions_listTable" and store in TABLE_CONTENT
    Then I assert all dates in column "Expires On" in TABLE_CONTENT are in the future

    Examples:
      | user  |
      | admin |

