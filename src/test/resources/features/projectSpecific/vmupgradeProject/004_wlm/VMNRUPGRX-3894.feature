#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3894" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3894
@wlm_regression
@full_regression
@tz_testing

Feature: [VMNRUPGRX-3894] - Verify the system's behaviour when all WLM alert types are deselected.

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment

  Scenario Outline: Check if WLM alert types can be deselected and the system behaves correctly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click link with title: "Alert Type Code: ADHOC"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    When I click button with label: "Submit"
    And I click link with title: "Alert Type Code: AME"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    When I click button with label: "Submit"
    And I click link with title: "Alert Type Code: Adverse Media"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    When I click button with label: "Submit"
    And I click link with title: "Alert Type Code: HMT_CONFI_DESIG"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    When I click button with label: "Submit"
    And I click link with title: "Alert Type Code: HR PEPS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    When I click button with label: "Submit"
    And I click link with title: "Alert Type Code: MYaLERTtYPE"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    When I click button with label: "Submit"
    And I click link with title: "Alert Type Code: OWL"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    When I click button with label: "Submit"
    And I click link with title: "Alert Type Code: PAPERS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    When I click button with label: "Submit"
    And I click link with title: "Alert Type Code: SANCTIONS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    When I click button with label: "Submit"
    And I click link with title: "Alert Type Code: SR PEPS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    And I click button with label: "Submit"
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_TZ_" from template, edit it with "" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I create customers file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    And I delete the file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted signals increased by "1" than stored for "210" seconds
    And The remembered customer is present in Customers table
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I click on element with XPath: "//table[@id='VMEIM_ListCustomersMatching_interactiveListTable']//td[contains(@class, 'CUSTOMER_NAME')]/a"
    And I get table with name "VMEIM_CustomerAlertsList_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field  | value             |
      | Status | WLM IET Disproved |

    Examples:
      | user                |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |