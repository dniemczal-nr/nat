#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-1308 -Dheadless=false

@VMNRUPGRX-1308
@aml_regression
@aml_regression_set_01
@jc_testing
@full_regression

Feature: [VMNRUPGRX-1308] - Changes required to Customer Segment mapping - Scenario Manager

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in Customer Segment are displayed
    When I log into NetReveal as "<user>"
    And I wait here for: "2" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Date From     | 01/01/2015          |
      | Type/Sub-Type | AML - Legal Order   |
      | Status        | Under Investigation |
    And I wait for end of the processing
    Then I see section with name: "Matching Cases"
    When I scroll to element with id: "VM_EIM_ListCaseSearchResults_2_interactiveListTable_saveDialog"
    And I select the first non closed available case on All Cases Page
    And I select key action type: "Close"
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Assets Released      | REASON_CODE         |
      | Information supplied | REASON_CODE         |
      | Order Discharged     | REASON_CODE         |
      | Monitoring Expired   | REASON_CODE         |
    And I click button with label: "Cancel"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value                  |
      | Date From | 01/01/2015             |
      | Status    | Monitoring in Progress |
    Then I see section with name: "Matching Cases"
    #When I scroll to element with id: "VM_EIM_ListCaseSearchResults_2_interactiveListTable"
    And I wait here for: "3" seconds
	And I click on element with XPath: "(//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'STATUS_RESOURCE_KEY') and normalize-space()='Closed']) and not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'CASE_NAME')]/a)[1]"
    #And I select the first non closed available case on All Cases Page
    And I select key action type: "Close"
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Assets Released      | REASON_CODE         |
      | Information supplied | REASON_CODE         |
      | Order Discharged     | REASON_CODE         |
      | Monitoring Expired   | REASON_CODE         |
    And I click button with label: "Cancel"
    And I logout
    And I wait here for: "2" seconds

    Examples:
      | user                |
      | test_lpe_inv        |
