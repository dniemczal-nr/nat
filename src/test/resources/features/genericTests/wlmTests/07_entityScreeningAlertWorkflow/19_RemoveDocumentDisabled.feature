#mvn clean verify -Dcucumber.filter.tags="19_RemoveDocumentDisabled" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@19_RemoveDocumentDisabled
@TESTAUTOAI-626
#@QuickRegressionAlerts

Feature: WLM - ES - 019 - Alert - Remove Document Disabled

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if Remove Document Icon from TF Alert action is Disabled
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted Entities"
    And I click element by id: "WLMRB_CustomerFilter__WLMRB_Work_AlertDateBetween_DATE__FROM"
    And I select today date for field: "WLMRB_CustomerFilter__WLMRB_Work_AlertDateBetween_DATE__FROM"
    And I enter value: "AVAL" to alerted entities organization unit text field
    And I enter value: "1" to text field with Id: "WLMRB_SelectedCustomer_interactiveListTable_WLMRB_TransactionWorklistNumberOfAlerts_E_filterCell_0"
    And I enter value: "1" to text field with Id: "WLMRB_SelectedCustomer_interactiveListTable_WLMRB_TransactionWorklistNumberOfAlerts_E_filterCell_1"
    And I click element by id: "Search_spanicon"
    And I enter value: "<status>" to text field with title: "Consolid. Status"
    And I wait for end of the processing
    And I click link with title: "Linked Alerts: ∇"
    And I wait for end of the processing
    And I select the first not locked alert on Trade Finance All Alerts Page
    And I navigate to "Attached Files" tab on TF Alert Details Page
    And I attach document on Alert Details Page
    Then I assert that remembered document is present on Alert Details Page
    When I check if first attached document Trash icon is disabled on Alert Details Page

    Examples:
      | user      |
      | rbi-admin |
