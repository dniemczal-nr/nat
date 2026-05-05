#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3162" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3162
@aml_regression
@aml_regression_set_02
@full_regression

Feature: [VMNRUPGRX-3162] - Group Work-> Alerting subjects Primary Activity is not populated under Primary Activity/Occupation section for corporate customers.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Primary Activity/Occupation for corporate customers at Alerting Subjects screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM customers WHERE CUSTOMER_TYPE_CODE = 'C' AND BUSINESS_SEGMENT_1 IS NOT NULL AND CUSTOMER_ID IN (SELECT subject_id FROM ALERTING_SUBJECTS) |
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I remember the text at element with xpath "//span[contains(@class,'fieldspan_EIM_CorpBioSummary_primaryActivity_1')]//span[contains(@class,'ab-value')]" as "primaryValue"
    When I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I wait here for: "20" seconds
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_AlertingSubjects_interactiveListTable_EIM_AlertingSubjects_ID_filterCell_0"]"
    And I wait here for: "20" seconds
    And I click on element with XPath: "//a[@id='ToolTables_VMEIM_AlertingSubjects_interactiveListTable_8']"
    And I ensure checkbox "//a[@id='ToolTables_VMEIM_AlertingSubjects_interactiveListTable_35']/input[@type='checkbox']" is selected
    And I click on element with XPath: "//div[contains(@class,'DTTT_collection_background')]"
    Then I compare the value in the column with header "Primary Activity/Occupation" in table with id containing "VMEIM_AlertingSubjects_interactiveListTable" should be equal to remembered "primaryValue"

    Examples:

      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
