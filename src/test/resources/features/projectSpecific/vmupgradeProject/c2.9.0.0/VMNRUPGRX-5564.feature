#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-5564" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-5564
@2.9_regression
@full_regression
@cdd_regression

Feature: [VMNRUPGRX-5564][EE-10995] Customer CDD Risk History Pagination

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify pagination at CDD Risk History
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT c.CUSTOMER_SOURCE_REF_ID FROM (SELECT CUSTOMER_ID, COUNT(*) AS occurrence_count FROM CDD_CUSTOMER_SCORE_HISTORY GROUP BY CUSTOMER_ID HAVING COUNT(*) > 6 ) ch JOIN CUSTOMERS c ON c.CUSTOMER_ID = ch.CUSTOMER_ID ORDER BY ch.occurrence_count DESC |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I wait for end of the processing
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I click on element with XPath: "//a[@title='Go To Page 4']"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT c.CUSTOMER_SOURCE_REF_ID FROM (SELECT CUSTOMER_ID, COUNT(*) AS occurrence_count FROM CDD_CUSTOMER_SCORE_HISTORY GROUP BY CUSTOMER_ID HAVING COUNT(*) > 1 ) ch JOIN CUSTOMERS c ON c.CUSTOMER_ID = ch.CUSTOMER_ID ORDER BY ch.occurrence_count ASC |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I wait for end of the processing
    And I navigate to "CDD Risk" tab on Customer Details Page
    Then I ensure that element with Xpath: "//a[@title='Go To Page 4']" is not present
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT c.CUSTOMER_SOURCE_REF_ID FROM (SELECT CUSTOMER_ID, COUNT(*) AS occurrence_count FROM CDD_CUSTOMER_SCORE_HISTORY GROUP BY CUSTOMER_ID HAVING COUNT(*) > 6 ) ch JOIN CUSTOMERS c ON c.CUSTOMER_ID = ch.CUSTOMER_ID ORDER BY ch.occurrence_count DESC |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I wait for end of the processing
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT c.CUSTOMER_SOURCE_REF_ID FROM (SELECT CUSTOMER_ID, COUNT(*) AS occurrence_count FROM CDD_CUSTOMER_SCORE_HISTORY GROUP BY CUSTOMER_ID HAVING COUNT(*) > 1 ) ch JOIN CUSTOMERS c ON c.CUSTOMER_ID = ch.CUSTOMER_ID ORDER BY ch.occurrence_count ASC |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I wait for end of the processing
    And I navigate to "CDD Risk" tab on Customer Details Page
    Then I ensure that element with Xpath: "//a[@title='Go To Page 4']" is not present
    When I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    Then I ensure that element with Xpath: "//a[@title='Go To Page 4']" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_inv        |
      | test_lpe_supr       |
      | test_lpe_snrinv     |



