#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1274
@wlm_regression
@full_regression
@tz_testing

Feature: [VMNRUPGRX-1274] - IETWLMSP Workflow Changes - Reopen Hibernated Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value             |
      | Alert ID             | W%                |
      | Created Between/From | 01/01/2015        |
      | Active/Inactive      | Inactive          |
      | Status               | WLM IET Disproved |
    Then  I see at least: "1" rows in All Alerts section
    Then I will remember First Available Alert Id on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    Then I click element by id: "VMWLM__uSPReOpen(WLMIETDisproved)"
    Then I assert that I can see any element with the following texts
      | Action                                  |
      | Reason                                  |
      | Comment                                 |
      | The rows to remove from exclusion lists |
    Then I click radio button with label: "All"
    Then I click radio button with label: "None"
    Then I click radio button with label: "Select"
    Then I assert that I can see any button with the following XPath "/html/body/table/tbody/tr/td/div/div[2]/div/div/div[3]/div/div[3]/a[2]"
    Then I assert that I can see any button with the following XPath "/html/body/table/tbody/tr/td/div/div[2]/div/div/div[3]/div/div[3]/a[1]"
    Then I assert that I can see any button with the following XPath "/html/body/table/tbody/tr/td/div/div[2]/div/div/div[3]/div/div[2]/a"
    Then I click button with label: "Cancel"
    Then I assert that I can see any element with the following texts
      | WLM Sanctions and PEP Alert |
    Then I assert that Alert status is "WLM IET Disproved"
    And I click element by id: "VMWLM_BatchAlertDetails_Section_EimInt_v47tab"
    Then I see text: "" in : "VMWLM_BatchAlertDetails_Section_EimInt_v47__WLM_assignedToName_v47"
    Then I see text: "" in : "VMWLM_BatchAlertDetails_Section_EimInt_v47__WLM_assignedBy_Name_v47"
    Then I see text: "<user>" in : "VMWLM_BatchAlertDetails_Section_EimInt_v47__WLM_Alert_LastUpdatedBy_v47"





    Examples:
      | user         |
      | test_lpe_inv |
      #| test_lpe_supr  |
      #|test_lpe_snrinv  |
