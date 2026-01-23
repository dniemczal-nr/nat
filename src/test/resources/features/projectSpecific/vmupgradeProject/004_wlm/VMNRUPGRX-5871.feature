#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa29 -Dcucumber.filter.tags=@VMNRUPGRX-5871 -Dheadless=false

@VMNRUPGRX-5871
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-5871] 'Add Note' button is greyed out in Notes Tab of WLM alert

  Background:
    Given I open NetReveal Environment
  Scenario Outline: 'Add Note' button is greyed out in Notes Tab of WLM alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait for end of the processing
    And I enter value: "01/01/2016" to text field with Id: "VMEIM_AlertsSearch__VMEIM_SearchAlertCreatedBetween__FROM"
    #And I enter value: "01/01/2016" to text field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "VMEIM__AllAlerts_SupplementaryAttributes"
    And I select value: "Sanctions & PEP" from dropdown list with id: "VMEIM_AlertsSearch__DOMAIN_ID"
    And I select value: "Active" from dropdown list with id: "VMEIM_AlertsSearch__ACTIVE_FLAG"
    And I select first value from dropdown list with id: "VMEIM_AlertsSearch__STATUS_ID"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    And I logout
    Examples:
      | user            |
      | test_lpe_supr   |
     # | test_live_supr  |
     # | test_lpe_inv |
     # | test_live_inv   |