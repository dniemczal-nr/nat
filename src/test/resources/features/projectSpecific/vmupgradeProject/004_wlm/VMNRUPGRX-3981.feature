#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3981" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3735
@wlm_regression
@full_regression
@ab_testing

Feature: [VMNRUPGRX-3981] - Verify that IET processes only WLM alerts with a "New" status when active.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify that IET processes only WLM alerts with a "New" status when active
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "HMT_CONFI_DESIG"
  #  And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is not selected
    And I click button with label: "Submit"
     #Here will be steps with ingesting appropriate customers, will has one SANCTIONS and OWL Alert
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"


    And I click button with label: "Search"
    And I filter results by "Check Reason" column with "SAN" value
    And I filter results by "Status" column with "New" value
    And I select and remember multiple available checkbox on All Alerts Page
    And I get the Alert ID from the first Alert on the All Alerts Page
    And I get the Alert ID from the second Alert on the All Alerts Page
    And I assign alert to user "VM LPE Risk Systems Manager Test" from user group "eu-aml-lpe-fc-risk-systems-managers" using Mass Action Assign on All Alerts Page
    #Here will be steps with ingesting appropriate second customers, will has one SANCTIONS and OWL Alerts
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is selected
    Then I click button with label: "Submit"
    And I click element with label: "OWL"
    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is selected
    Then I click button with label: "Submit"

    And I get table with name "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value     |
      | Status          | Assigned  |
      | Check Name      | SANCTIONS |
      | Alert ID        | [alertId] |
    Then I extract and verify the presence of values in the table
      | field      | value             |
      | Status     | WLM IET Disproved |
      | Check Name | SANCTIONS         |
    Then I extract and verify the presence of values in the table
      | field      | value             |
      | Status     | WLM IET Disproved |
      | Check Name | OWL               |

    Examples:

      | user                |
      | test_lpe_risksysmgr |
  #    | test_lpe_fraudtech  |
