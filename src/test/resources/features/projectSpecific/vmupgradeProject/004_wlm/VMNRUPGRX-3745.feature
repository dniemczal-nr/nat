#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3745" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3745
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3745] - Verify that newly added alert types can be excluded from IET processing.

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment

  Scenario Outline: Check if newly added alert types can be excluded from IET processing
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click link with title: "Alert Type Code: ADHOC"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is selected
    And I click button with label: "Submit"
    When I click element by id: "VMIETWLM_buttonSectionVMIETWLM_AlertType_Add_button1"
#    And I enter value: "Automation test tz" to text field with Id: "VMIETWLM_AlertType_Add__VMIETWLM_AlertType_Code"
    And I generate random value with prefix: "Automation test tz" and enter it to the field with id: "VMIETWLM_AlertType_Add__VMIETWLM_AlertType_Code" and store as variable: "alertType"
    And I enter value: "Automation test tz" to text field with Id: "VMIETWLM_AlertType_Add__VMIETWLM_AlertType_Description"
    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Add__VMIETWLM_AlertType_IsActive" is deselected
    And I click button with label: "Submit"
    Then I assert that I can see any element with the following texts
      | IET WLM Alert Type List |
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_TZ_" from template, edit it with "" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I create customers file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    And I delete the file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./"
    Then I wait until WLM Full signal for endofday is marked deleted within "900" seconds
    And The remembered customer is present in Customers table
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I click on element with XPath: "//table[@id='VMEIM_ListCustomersMatching_interactiveListTable']//td[contains(@class, 'CUSTOMER_NAME')]/a"
    And I click on element with XPath: "//table[@id='VMEIM_CustomerAlertsList_interactiveListTable']//td[contains(@class, 'ALERT_IDENTIFIER')]/a"
    Then I ensure to see value greater than 0 in column: "IET Score" in row: "1" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"
    

    Examples:
      | user                |
      | test_lpe_risksysmgr |