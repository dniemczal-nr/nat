#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-948" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@wlm_set3
@VMNRUPGRX-948
@wlm_regression
@wlm_regression_set_01
@full_regression

Feature: [VMNRUPGRX-948] - Test Cases Summary For New Fields to be added on Search All Alerts WLM View(WLM View 2b)..

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Setting WLM Alert to Reopened status and executing QA Review on it
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Inactive   |
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG='N' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)>1 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I select key action type: "Reopen"
    And I enter value: "NAT - ABTest" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "5" seconds
    And I select key action type: "QA Review"
    And I click button with label: "Save"
    And I wait here for: "5" seconds
    And I assert that Error message "CFG-10059 - There were validation errors, see below." is visible on Alert Details Page
    And I select value: "Amber" from dropdown list with name: "OUTCOME"
    And I enter value: "NAT - QA Review ABTest" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "5" seconds
    And I click on element with XPath: "//*[@id='VMWLM_BatchAlertDetails_Section_EimInt_v47tab']"
    And I wait for end of the processing
    Then I see text: "Y" in element with XPath: "//span[contains(@class,'fieldspan_VMWLM_AlertManagement_QAFlag')]"
    And I see text: "Amber" in element with XPath: "//span[contains(@class,'fieldspan_VMWLM_AlertManagement_QAOutcome')]"
    When I am on Main Menu
    And I execute the following query and get an alert id
      | SELECT ALERT_IDENTIFIER FROM ALERT_HEADER WHERE WW_DOMAIN_CODE='WLM_PEP' AND WW_STATUS_ACTIVE_FLAG='Y' AND QA_FLAG ='Y' AND QA_OUTCOME='Amber' ORDER BY WW_LATEST_ACTION_TIMESTAMP DESC |
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Reopened   |
    And I click element by id: "VMWLM_AlertsSearch__VMWLM_SearchAlertWLMQAPerformedOn__FROM"
    And I click button with label: "Today"
    And I select value: "Yes" from dropdown list with name: "QA_FLAG"
    And I select value: "Amber" from dropdown list with name: "QA_OUTCOME"
    And I click button with label: "Search"
    Then I get table with name "WLM_AlertsSearchResults_interactiveListTable" and store in TABLE_CONTENT
    And I extract and verify the presence of values in the table
      | field            | value    |
      | Alert Identifier | $alertId |
    And I wait for end of the processing
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait for end of the processing
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Reopened   |
    And I click element by id: "VMWLM_AlertsSearch__VMWLM_SearchAlertWLMQAPerformedOn__FROM"
    And I click button with label: "Today"
    And I select value: "No" from dropdown list with name: "QA_FLAG"
    And I select value: "Amber" from dropdown list with name: "QA_OUTCOME"
    And I click button with label: "Search"
    Then I get table with name "WLM_AlertsSearchResults_interactiveListTable" and store in TABLE_CONTENT
    And I extract and verify the absence of values in the table
      | field    | value    |
      | Alert ID | $alertId |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Reopened   |
    And I select value: "Yes" from dropdown list with name: "QA_FLAG"
    And I select value: "Amber" from dropdown list with name: "QA_OUTCOME"
    And I click on element with XPath: "//*[@id='VMWLM_AlertsSearch__VMWLM_SearchAlertWLMQAPerformedOn__FROM']"
    And I select date "4" days from now for field: "VMWLM_AlertsSearch__VMWLM_SearchAlertWLMQAPerformedOn__FROM"
    And I click button with label: "Search"
    Then I get table with name "WLM_AlertsSearchResults_interactiveListTable" and store in TABLE_CONTENT
    And I extract and verify the absence of values in the table
      | field    | value    |
      | Alert ID | $alertId |

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
    #  | test_lpe_fraudtech  |
      | test_lpe_supr       |

