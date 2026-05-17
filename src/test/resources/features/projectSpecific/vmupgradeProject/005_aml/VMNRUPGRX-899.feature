#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-899" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-899
@aml_regression
@aml_regression_set_01
@jc_testing
@full_regression

Feature: [VMNRUPGRX-899] - Test Cases For Revert 'Close as Non Suspicious (Column = reasons)' and 'Close as Suspicious (Column = reasons)' to OOTB

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Close As "Close As Non Suspicious" reasons and form validation from All Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    #And I execute the following query and get an alert id
    #  | SELECT ah.ALERT_IDENTIFIER FROM ALERT_HEADER ah JOIN WORKFLOW_WORKITEM ww ON ah.ALERT_KEY=ww.ENTITY_KEY_NUM WHERE ah.IS_OPEN='Y' AND ah.WW_DOMAIN_CODE IN('SUSPICIOUS_ACTIVITY','AML') |
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Alert ID			 | A20%						 |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Alert Source	     | SM	                     |
      | Active/Inactive      | Active                    |
      | Status 				 | New 						 |
    #And I enter remembered value into field with id "VMEIM_AlertsSearch__VMEIM_SearchAlertId"
    And I click button with label: "Search"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
	And I wait here for: "5" seconds
    And I select the first available alert on All Alerts Page
    #And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
    And I wait here for: "3" seconds
    And I hove over Key Actions button
    And I click on element with XPath: "//a[@id='AML__uCloseAlertNonSusp(Triage)_v32' or .//span[normalize-space()='Close as Non Suspicious']]"
    #And I click element by id: "AML__uCloseAlertNonSusp(Triage)_v32"
	#And I click button with label: "Close as Non Suspicious"
    And I select key action type: "Close as Non Suspicious"
	#And I click on element with XPath: "//form[@name='EIM_AlertKeyActionForm']//a[starts-with(@id,'AML__uCloseAlertNonSusp') and .//span[normalize-space()='Close as Non Suspicious']]"
    #And I click on element with XPath: "//*[self::a or self::button][starts-with(@id,'AML__uCloseAlertNonSusp') or contains(normalize-space(.),'Close as Non Suspicious')]"
    And I wait here for: "3" seconds
    And I see only the following value-label pairs in dropdown field
      | DROPDOWN FIELD NAME	| VALUE        | LABEL                |
      | REASON_CODE 		| R_EIM_AL_007 | Already Investigated |
      | REASON_CODE 		| R_EIM_AL_008 | Already Reported     |
      | REASON_CODE 		| R_EIM_AL_005 | Irrelevant Alert     |
      | REASON_CODE 		| R_EIM_AL_006 | No Match             |
      | REASON_CODE 		| R_EIM_AL_009 | Nothing To Report    |
    #And I select key action type: "Close as Non Suspicious"
    And I click button with label: "Save"
    And I assert that Error message "CFG-10059 - There were validation errors, see below." is visible on Alert Details Page
    And I click radio button with label: "Stay on this alert"
    And I enter value: "NAT - QA Review ABTest" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed Non Suspicious"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify Close As "Close As Suspicious" reasons and form validation from All Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    #And I execute the following query and get an alert id
    #  | SELECT ah.ALERT_IDENTIFIER FROM ALERT_HEADER ah JOIN WORKFLOW_WORKITEM ww ON ah.ALERT_KEY=ww.ENTITY_KEY_NUM WHERE ah.IS_OPEN='Y' AND ah.WW_DOMAIN_CODE IN('SUSPICIOUS_ACTIVITY','AML') |
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Alert ID			 | A20%						 |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Alert Source	     | SM	                     |
      | Active/Inactive      | Active                    |
      | Status 				 | New 						 |
    #And I enter remembered value into field with id "VMEIM_AlertsSearch__VMEIM_SearchAlertId"
    And I click button with label: "Search"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
	And I wait here for: "5" seconds
	And I select the first available alert on All Alerts Page
    #And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
    And I wait here for: "3" seconds
    #And I click on element with XPath: "//a[@id='AML__uCloseAlertSusp(Triage)_v32' or .//span[normalize-space()='Close as Suspicious']]"
    And I hove over Key Actions button
	And I click on element with XPath: "//a[starts-with(@id,'AML__uCloseAlertSusp') and .//span[normalize-space()='Close as Suspicious']]"
    #And I click element by id: "AML__uCloseAlertSusp(Triage)_v32"
    #And I click button with label: "Close as Suspicious"
    #And I select key action type: "Close as Suspicious"
    #And I click on element with XPath: "//form[@name='EIM_AlertKeyActionForm']//a[starts-with(@id,'AML__uCloseAlertSusp') and .//span[normalize-space()='Close as Suspicious']]"
    #And I click on element with XPath: "//*[self::a or self::button][starts-with(@id,'AML__uCloseAlertSusp') or contains(normalize-space(.),'Close as Suspicious')]"
    And I wait here for: "3" seconds
    And I see only the following value-label pairs in dropdown field
      | DROPDOWN FIELD NAME | VALUE        | LABEL                |
      | REASON_CODE         | R_EIM_AL_007 | Already Investigated |
      | REASON_CODE         | R_EIM_AL_008 | Already Reported     |
      | REASON_CODE         | R_AML_AL_001 | External System Used |
    And I click button with label: "Save"
    And I assert that Error message "CFG-10059 - There were validation errors, see below." is visible on Alert Details Page
    And I click radio button with label: "Stay on this alert"
    And I enter value: "NAT - QA Review ABTest" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed Suspicious"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify Close As "Close As Non Suspicious" reasons and form validation from Open AML Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    #And I execute the following query and get an alert id
    #  | SELECT ALERT_IDENTIFIER FROM (SELECT ah.CUSTOMER_SOURCE_REF_ID, ah.ALERT_IDENTIFIER, ROW_NUMBER() OVER (PARTITION BY ah.CUSTOMER_SOURCE_REF_ID ORDER BY ah.ALERT_IDENTIFIER) AS rn, COUNT(*) OVER (PARTITION BY ah.CUSTOMER_SOURCE_REF_ID) AS customer_alert_count FROM ALERT_HEADER ah JOIN WORKFLOW_WORKITEM ww ON ah.ALERT_KEY = ww.ENTITY_KEY_NUM WHERE ah.IS_OPEN = 'Y' AND ah.CUSTOMER_SOURCE_REF_ID IS NOT NULL AND ah.WW_DOMAIN_CODE IN ('SUSPICIOUS_ACTIVITY', 'AML')) t WHERE rn = 1 ORDER BY customer_alert_count DESC |
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Alert ID			 | A20%						 |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Alert Source	     | SM	                     |
      | Active/Inactive      | Active                    |
      | Status 				 | Triage					 |
    #And I enter remembered value into field with id "VMEIM_AlertsSearch__VMEIM_SearchAlertId"
    And I click button with label: "Search"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
	And I wait here for: "5" seconds
    And I select the first available alert on All Alerts Page
    #And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
    And I wait here for: "3" seconds
    #And I click on element with XPath: "//a[@id='AML__uCloseAlertNonSusp(Triage)_v32' or .//span[normalize-space()='Close as Non Suspicious']]"
    And I hove over Key Actions button
	And I click on element with XPath: "//a[@id='AML__uCloseAlertNonSusp(Triage)_v32' or .//span[normalize-space()='Close as Non Suspicious']]"
    #And I click element by id: "AML__uCloseAlertNonSusp(Triage)_v32"
    #And I click button with label: "Close as Non Suspicious"
    #And I select key action type: "Close as Non Suspicious"
    #And I click on element with XPath: "//form[@name='EIM_AlertKeyActionForm']//a[starts-with(@id,'AML__uCloseAlertNonSusp') and .//span[normalize-space()='Close as Non Suspicious']]"
    #And I click on element with XPath: "//*[self::a or self::button][starts-with(@id,'AML__uCloseAlertNonSusp') or contains(normalize-space(.),'Close as Non Suspicious')]"
    And I wait here for: "3" seconds
    And I see only the following value-label pairs in dropdown field
      | DROPDOWN FIELD NAME | VALUE        | LABEL                |
      | REASON_CODE         | R_EIM_AL_007 | Already Investigated |
      | REASON_CODE         | R_EIM_AL_008 | Already Reported     |
      | REASON_CODE         | R_EIM_AL_005 | Irrelevant Alert     |
      | REASON_CODE         | R_EIM_AL_006 | No Match             |
      | REASON_CODE         | R_EIM_AL_009 | Nothing To Report    |
    And I click button with label: "Save"
    And I assert that Error message "CFG-10059 - There were validation errors, see below." is visible on Alert Details Page
    And I click radio button with label: "Stay on this alert"
    And I enter value: "NAT - QA Review ABTest" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed Non Suspicious"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify Close As "Close As Suspicious" reasons and form validation from Open AML Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    #And I execute the following query and get an alert id
    #  | SELECT ALERT_IDENTIFIER FROM (SELECT ah.CUSTOMER_SOURCE_REF_ID, ah.ALERT_IDENTIFIER, ROW_NUMBER() OVER (PARTITION BY ah.CUSTOMER_SOURCE_REF_ID ORDER BY ah.ALERT_IDENTIFIER) AS rn, COUNT(*) OVER (PARTITION BY ah.CUSTOMER_SOURCE_REF_ID) AS customer_alert_count FROM ALERT_HEADER ah JOIN WORKFLOW_WORKITEM ww ON ah.ALERT_KEY = ww.ENTITY_KEY_NUM WHERE ah.IS_OPEN = 'Y' AND ah.CUSTOMER_SOURCE_REF_ID IS NOT NULL AND ah.WW_DOMAIN_CODE IN ('SUSPICIOUS_ACTIVITY', 'AML')) t WHERE rn = 1 ORDER BY customer_alert_count DESC |
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Alert ID			 | A20%						 |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Alert Source	     | SM	                     |
      | Active/Inactive      | Active                    |
    #And I enter remembered value into field with id "VMEIM_AlertsSearch__VMEIM_SearchAlertId"
    And I click button with label: "Search"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
	And I wait here for: "5" seconds
	And I select the first available alert on All Alerts Page
    #And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
    And I wait here for: "3" seconds"
    #And I click on element with XPath: "//a[@id='AML__uCloseAlertSusp(Triage)_v32' or .//span[normalize-space()='Close as Suspicious']]"
    And I hove over Key Actions button
	And I click on element with XPath: "//a[starts-with(@id,'AML__uCloseAlertSusp') and .//span[normalize-space()='Close as Suspicious']]"
    #And I click element by id: "AML__uCloseAlertSusp(Triage)_v32"
    #And I click button with label: "Close as Suspicious"
    #And I select key action type: "Close as Suspicious"
	#And I click on element with XPath: "//form[@name='EIM_AlertKeyActionForm']//a[starts-with(@id,'AML__uCloseAlertSusp') and .//span[normalize-space()='Close as Suspicious']]"
    #And I click on element with XPath: "//*[self::a or self::button][starts-with(@id,'AML__uCloseAlertSusp') or contains(normalize-space(.),'Close as Suspicious')]"
    And I wait here for: "3" seconds
    And I see only the following value-label pairs in dropdown field
      | DROPDOWN FIELD NAME | VALUE        | LABEL                |
      | REASON_CODE         | R_EIM_AL_007 | Already Investigated |
      | REASON_CODE         | R_EIM_AL_008 | Already Reported     |
      | REASON_CODE         | R_AML_AL_001 | External System Used |
    And I click button with label: "Save"
    And I assert that Error message "CFG-10059 - There were validation errors, see below." is visible on Alert Details Page
    And I click radio button with label: "Stay on this alert"
    And I enter value: "NAT - QA Review ABTest" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed Suspicious"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
