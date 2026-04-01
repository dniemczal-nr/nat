#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa29 -Dcucumber.filter.tags=@VMNRUPGRX-5871 -Dheadless=false

#@VMNRUPGRX-5871
#@wlm_regression
#@full_regression
#duplicate of features/projectSpecific/vmupgradeProject/c2.9.0.0/VMNRUPGRX-5871.feature

Feature: [VMNRUPGRX-5871] 'Add Note' button is greyed out in Notes Tab of WLM alert

  Background:
    Given I open NetReveal Environment
  Scenario Outline: 'Add Note' button is greyed out in Notes Tab of WLM alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait for end of the processing
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Inactive                    |
      | Status          | Closed                    |
      | Type/Sub-Type   | Sanctions & PEP           |
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    And I click element with label: "Notes"
    And I click button with label: "Add a note to Alert"
    And I enter value: "VMNRUPGRX-5871" to text field: "COMMENT_TEXT"
    And I click button with label: "Save"
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Content40_spanicon"
    And I click element by id: "EIM_AlertContentCommentarytab"
    And I click element by id: "EIM_AlertContentCommentaryEIM__Alert_AddNote_Popup5_spanicon"
    And I enter value: "VMNRUPGRX-5871" to text field: "COMMENT_TEXT"
    And I click button with label: "Save"
    And I click element by id: "EIM_View_AlertContentNotestab"
    And I click element by id: "EIM_View_AlertContentNotesEIM__Alert_AddNote_Popup1"
    And I enter value: "VMNRUPGRX-5871" to text field: "COMMENT_TEXT"
    And I click button with label: "Save"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait for end of the processing
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                   |
      | Status          | New                    |
      | Type/Sub-Type   | Sanctions & PEP           |
    And I click element by id: "Search"
    And I wait for end of the processing
    And I select the first available alert on All Alerts Page
    And I click element with label: "Notes"
    And I click button with label: "Add a note to Alert"
    And I enter value: "VMNRUPGRX-5871" to text field: "COMMENT_TEXT"
    And I click button with label: "Save"
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Content40_spanicon"
    And I click element by id: "EIM_AlertContentCommentarytab"
    And I click element by id: "EIM_AlertContentCommentaryEIM__Alert_AddNote_Popup5_spanicon"
    And I enter value: "VMNRUPGRX-5871" to text field: "COMMENT_TEXT"
    And I click button with label: "Save"
    And I click element by id: "EIM_View_AlertContentNotestab"
    And I click element by id: "EIM_View_AlertContentNotesEIM__Alert_AddNote_Popup1"
    And I enter value: "VMNRUPGRX-5871" to text field: "COMMENT_TEXT"
    And I click button with label: "Save"
    And I logout

    Examples:
      | user            |
      | test_lpe_supr   |
      | test_live_supr  |
      | test_lpe_inv |
      | test_live_inv   |