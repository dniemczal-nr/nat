#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3735" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3735
@wlm_regression
@full_regression
@ab_testing

Feature: [VMNRUPGRX-3735] - Verify that authorized users can include specific WLM alert types (e.g., Sanctions) for IET processing.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is selected
    Then I click button with label: "Submit"
    #Here will be steps with ingesting appropriate customer

    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I click element by id: "WLM_batch_DataSource_EimInt_tokenised_dropdown_WLM_ActiveWLMBatchesFilter_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    Then I click button with label: "Submit"
    And I click on element with XPath: "//a[contains(@title, 'WLM_FullSubjectsVsDeltaList')]"
    And I get table with name "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field      | value              |
      | Status     | WLM IET Disproved  |
      | Check Name | like '%SANCTIONS%' |

    Examples:

      | user                |
      | test_lpe_risksysmgr |
  #    | test_lpe_fraudtech  |
