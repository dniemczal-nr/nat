#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-5524" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-5524
@2.9_regression
@full_regression
@cdd_regression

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
    And I remember variable "rescoreFlag1" after executing the following query for column "need_rescore_flag":
      | SELECT need_rescore_flag FROM customer_dynamic WHERE customer_id = (SELECT CUSTOMER_ID FROM CUSTOMERS WHERE CUSTOMER_SOURCE_REF_ID = '[customerId]') |
    And I select the first available alert on Customer Page
    And I select key action type: "Close as Non Suspicious"
    And I add and save comment on the Reason and Comment page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I remember variable "rescoreFlag2" after executing the following query for column "need_rescore_flag":
      | SELECT need_rescore_flag FROM customer_dynamic WHERE customer_id = (SELECT CUSTOMER_ID FROM CUSTOMERS WHERE CUSTOMER_SOURCE_REF_ID = '[customerId]') |
    Then I compare scenario variable "rescoreFlag1" with scenario variable "rescoreFlag2"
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
    And I remember variable "rescoreFlag3" after executing the following query for column "need_rescore_flag":
      | SELECT need_rescore_flag FROM customer_dynamic WHERE customer_id = (SELECT CUSTOMER_ID FROM CUSTOMERS WHERE CUSTOMER_SOURCE_REF_ID = '[customerId]') |
    Then I compare scenario variable "rescoreFlag2" with scenario variable "rescoreFlag3"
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
    And I remember variable "rescoreFlag4" after executing the following query for column "need_rescore_flag":
      | SELECT need_rescore_flag FROM customer_dynamic WHERE customer_id = (SELECT CUSTOMER_ID FROM CUSTOMERS WHERE CUSTOMER_SOURCE_REF_ID = '[customerId]') |
    Then I compare scenario variable "rescoreFlag3" is different from scenario variable "rescoreFlag4"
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
    And I remember variable "rescoreFlag5" after executing the following query for column "need_rescore_flag":
      | SELECT need_rescore_flag FROM customer_dynamic WHERE customer_id = (SELECT CUSTOMER_ID FROM CUSTOMERS WHERE CUSTOMER_SOURCE_REF_ID = '[customerId]') |
    Then I compare scenario variable "rescoreFlag3" is different from scenario variable "rescoreFlag5"
    And I logout

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_inv        |
      | test_lpe_supr       |
      | test_lpe_snrinv     |



