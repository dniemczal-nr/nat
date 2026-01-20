#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-5524" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-5524
@2.9_regression
@full_regression

Feature: [VMNRUPGRX-5524] Customer is being rescored for the AML Alert status 'Closed as Non Suspicious'.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if the customer is being rescored for specific circumstances
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM ALERT_HEADER ah WHERE ah.SOURCE_SYSTEM='SM' AND ah.WW_STATUS_CODE in (select CODE from WORKFLOW_STATUSES where NAME ='New') |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I wait for end of the processing
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I remember value at "//*[@id='VMCDD_CDDScoreHistory__VMCDD_ScoreTimeStamp__0']" and store it as "SavedDate"
    And I navigate to "Summary" tab on Customer Details Page
    And I filter results by "Status" column with "New" value
    And I select the first available alert on Customer Page
    And I select key action type: "Close as Non Suspicious"
    And I add and save comment on the Reason and Comment page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I wait here for: "60" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I remember value at "//*[@id='VMCDD_CDDScoreHistory__VMCDD_ScoreTimeStamp__0']" and store it as "SavedDate1"
    Then I compare scenario variable "SavedDate" with scenario variable "SavedDate1"
    When I navigate to "Summary" tab on Customer Details Page
    And I filter results by "Status" column with "Closed Non Suspicious" value
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait for end of the processing
    And I click on element with XPath: "(//td[contains(@class, 'ALERT_IDENTIFIER')]//a)[1]"
    And I select key action type: "Reopen"
    And I add and save comment on the Reason and Comment page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I wait here for: "60" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I remember value at "//*[@id='VMCDD_CDDScoreHistory__VMCDD_ScoreTimeStamp__0']" and store it as "SavedDate2"
    Then I compare scenario variable "SavedDate" with scenario variable "SavedDate2"
    When I navigate to "Summary" tab on Customer Details Page
    And I filter results by "Status" column with "Triage" value
    And I click on element with XPath: "(//td[contains(@class, 'ALERT_IDENTIFIER')]//a)[1]"
    And I select key action type: "Close as Suspicious"
    And I add and save comment on the Reason and Comment page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I wait here for: "120" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I remember value at "//*[@id='VMCDD_CDDScoreHistory__VMCDD_ScoreTimeStamp__0']" and store it as "SavedDate3"
    Then I compare scenario variable "SavedDate" is different from scenario variable "SavedDate3"
    When I navigate to "Summary" tab on Customer Details Page
    And I filter results by "Status" column with "Closed Suspicious" value
    And I click on element with XPath: "(//td[contains(@class, 'ALERT_IDENTIFIER')]//a)[1]"
    And I select key action type: "Reopen"
    And I add and save comment on the Reason and Comment page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I wait here for: "120" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I remember value at "//*[@id='VMCDD_CDDScoreHistory__VMCDD_ScoreTimeStamp__0']" and store it as "SavedDate4"
    Then I compare scenario variable "SavedDate3" is different from scenario variable "SavedDate4"
    And I logout

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_inv        |
      | test_lpe_supr       |
      | test_lpe_snrinv     |



