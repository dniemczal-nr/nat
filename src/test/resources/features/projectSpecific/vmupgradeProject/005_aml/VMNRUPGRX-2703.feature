#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-2703" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-2703
@aml_regression
@aml_regression_set_02
@full_regression

Feature: [VMNRUPGRX-2703] - The Alert Description in the 'Active Alert' pop-up displayed description differs to the actual alert in the 'BO Relationships' tab from within the Summary details section of the customer record

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if the Alert Description in the 'Active Alert' pop-up displayed description
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT c.customer_source_ref_id FROM customers c JOIN customer_customer_link l ON c.customer_id = l.customer1_id FETCH FIRST 1 ROW ONLY |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    Then I assert table with name "VMEIM_ListCustomersMatching_interactiveListTable" has at least one row
    When I select the first available Customer on Customers Page
    And I click on element with XPath: "//*[@id='EIM_BO_Relationships_EimInt_v48tab']"
    And I click on element with XPath: "//table[@id='EIM_BO_Relationships_EimInt_v48_listTable']//tbody/tr[not(contains(@style,'display: none'))][1]//a[1]"
    And I click on element with XPath: "//*[@id='VMEIM_CustomerAlertsListtab']"
    And I scroll to element with id: "VMEIM_CustomerAlertsList_interactiveListTable"
    And I hover over element using xpath: "//*[@id='VMEIM_CustomerAlertsListEIM_CreateNewAlertLinkCustomer20_spanicon']" and click element using xpath: "//*[@id='VMEIM_CustomerAlertsListAML_SA_CreateNewAlertLinkCustomerEIM_CreateNewAlertLinkCustomer20']"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter value: "AP test" to text field with Id: "VMAML__ManualAlertDetails_v32__AML__AlertDescription_Edit_v32"
    And I click button with label: "VMAML__ManualAlertDetails_v32AML__AlertUpdateSave_v321"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I am on Main Menu
    And  I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I select the first available Customer on Customers Page
    And I click on element with XPath: "//*[@id='EIM_BO_Relationships_EimInt_v48tab']"
    And I click element by id: "popup_EIM_BO_Relationships_EimInt_v48row0__EIM_BO_AllSubjectAlerts_EimInt_v48__VMEIM_BO_AlertsOnSubject_v48"
    And I get table with name "VMEIM_BO_AlertsOnSubject_v48_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value   |
      | Description | AP test |

    Examples:
      | user  |
      | admin |
