#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-2253" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-2253
@wlm_regression
@full_regression
@wlm_regression_set_02

Feature: [VMNRUPGRX-2253] - The field 'Status' have invalid LOV's 'Awaiting information' 'Linked', 'Confirmed' and 'Linked-Confirmed' in 'All Batch Alerts' screen

  Background:
    Given I open NetReveal Environment
  Scenario Outline: Check if specified elements in are displayed correctly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I click element by id: "WLM_batch_DataSource_EimInt_tokenised_dropdown_WLM_ActiveWLMBatchesFilter_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    Then I click button with label: "Submit"
    Then I click on element with XPath: "//*[@id='WLM_ActiveWLMBatches_EimInt_interactiveListTable']/tbody/tr[1]/td[2]/a"
    Then I click on element with XPath: "//*[@id='WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable_WLM_status_EimInt_filterCell']/span/button"
    Then I see only following values in dropdown field "ui-id-2" without duplicates:
      | VALUE                                         |
      | Assigned                                      |
      | Closed                                        |
      | Disproved                                     |
      | New                                           |
      | Referred                                      |
      | Reopened                                      |
      | Ringfenced                                    |
      | Suspected                                     |
      | True - Inside AMS Policy                      |
      | True - Inside AMS Policy (Basic Account Only) |
      | True - Inside PEP Policy                      |
      | True - OWL                                    |
      | True - Outside AMS Policy                     |
      | True - Outside PEP Policy                     |
      | True - Sanction                               |
      | WLM IET Disproved                             |
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |