#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1879" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1879
@wlm_regression
@full_regression
  @tz_testing

Feature: [VMNRUPGRX-1879] - WLM Alert -Audit logs are not updating fully once Reopened and updating the status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Open WLM Alert Flag is not changing while customer still has active WLM Alerts - True - Inside PEP Policy
    When I log into NetReveal as "<user>"
    And I wait here for: "2" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Inactive   |
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG='N' AND ah.FIRST_REASON = 'PEP' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)>1 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I select key action type: "Reopen"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Inactive   |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I select key action type: "Reopen"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I select key action "Match" on Alert Details Page
    And I hove over Key Actions button
    And I select key action type: "True - Inside PEP Policy"
    And I fulfill PEP Type with "High Risk PEP" and click Save on WLM Action Comment Page
    And I go to the the Audit Log on Alert Details Page
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I assert there is no row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    And I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I assert there is no row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user                |
      | test_lpe_risksysmgr |


#  Scenario Outline: Verify Open WLM Alert Flag is changing while customer has not active WLM Alerts - True - Inside PEP Policy
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#      | Active/Inactive      | Active     |
#    And I execute the following query and get a customer id
#      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG='Y' AND ah.WW_STATUS_CODE in (select CODE from WORKFLOW_STATUSES where NAME ='New') AND ah.FIRST_REASON = 'PEP' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)=1 |
#    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Assign"
#    And I select key action "Match" on Alert Details Page
#    And I hove over Key Actions button
#    And I select key action type: "True - Inside PEP Policy"
#    And I fulfill PEP Type with "High Risk PEP" and click Save on WLM Action Comment Page
#    And I go to the the Audit Log on Alert Details Page
#    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
#    Then I assert there is a row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#    When I am on Main Menu
#    And I open menu item: "Back Office->Subjects->Customers"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
#    And I click button with label: "Search"
#    And I select the first available Customer on Customers Page
#    And I click element by id: "EIM_CustHistoryHeadHistorytab"
#    And I assert that remembered comment is present on Audit Log list on Customer Details Page
#    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
#    Then I assert there is a row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#
#    Examples:
#      | user                |
#      | test_lpe_inv        |
#      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |
#
#  Scenario Outline: Verify Open WLM Alert Flag is not changing while customer still has active WLM Alerts - True - Outside PEP Policy
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#      | Active/Inactive      | Inactive   |
#    And I execute the following query and get a customer id
#      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG='N' AND ah.FIRST_REASON = 'PEP' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)>1 |
#    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Reopen"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#      | Active/Inactive      | Inactive   |
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Reopen"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I hove over Key Actions button
#    And I select key action "Match" on Alert Details Page
#    And I hove over Key Actions button
#    And I select key action type: "True - Outside PEP Policy"
#    And I click button with label: "Save"
#    And I go to the the Audit Log on Alert Details Page
#    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
#    Then I assert there is no row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#    When I am on Main Menu
#    And I open menu item: "Back Office->Subjects->Customers"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
#    And I click button with label: "Search"
#    And I select the first available Customer on Customers Page
#    And I click element by id: "EIM_CustHistoryHeadHistorytab"
#    And I assert that remembered comment is present on Audit Log list on Customer Details Page
#    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
#    Then I assert there is no row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#
#    Examples:
#      | user                |
#      | test_lpe_inv        |
#      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |
#
#  Scenario Outline: Verify Open WLM Alert Flag is changing while customer has not active WLM Alerts - True - Outside PEP Policy
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#      | Active/Inactive      | Active     |
#    And I execute the following query and get a customer id
#      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG='Y' AND ah.WW_STATUS_CODE in (select CODE from WORKFLOW_STATUSES where NAME ='New') AND ah.FIRST_REASON = 'PEP' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)=1 |
#    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Assign"
#    And I select key action "Match" on Alert Details Page
#    And I hove over Key Actions button
#    And I select key action type: "True - Outside PEP Policy"
#    And I click button with label: "Save"
#    And I go to the the Audit Log on Alert Details Page
#    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
#    Then I assert there is a row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#    When I am on Main Menu
#    And I open menu item: "Back Office->Subjects->Customers"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
#    And I click button with label: "Search"
#    And I select the first available Customer on Customers Page
#    And I click element by id: "EIM_CustHistoryHeadHistorytab"
#    And I assert that remembered comment is present on Audit Log list on Customer Details Page
#    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
#    Then I assert there is a row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#
#    Examples:
#      | user                |
#      | test_lpe_inv        |
#      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |
#
#  Scenario Outline: Verify Open WLM Alert Flag is not changing while customer still has active WLM Alerts - True - OWL
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#      | Active/Inactive      | Inactive   |
#    And I execute the following query and get a customer id
#      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG='N' AND ah.FIRST_REASON = 'OWL' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)>1 |
#    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Reopen"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#      | Active/Inactive      | Inactive   |
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Reopen"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I select key action "Match" on Alert Details Page
#    And I hove over Key Actions button
#    And I select key action type: "True - OWL"
#    And I click button with label: "Save"
#    And I go to the the Audit Log on Alert Details Page
#    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
#    Then I assert there is no row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#    When I am on Main Menu
#    And I open menu item: "Back Office->Subjects->Customers"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
#    And I click button with label: "Search"
#    And I select the first available Customer on Customers Page
#    And I click element by id: "EIM_CustHistoryHeadHistorytab"
#    And I assert that remembered comment is present on Audit Log list on Customer Details Page
#    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
#    Then I assert there is no row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#
#    Examples:
#      | user                |
#      | test_lpe_inv        |
#      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |
#
#  Scenario Outline: Verify Open WLM Alert Flag is changing while customer has not active WLM Alerts - True - OWL
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#      | Active/Inactive      | Active     |
#    And I execute the following query and get a customer id
#      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG='Y' AND ah.WW_STATUS_CODE in (select CODE from WORKFLOW_STATUSES where NAME ='New') AND ah.FIRST_REASON = 'OWL' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)=1 |
#    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Assign"
#    And I select key action "Match" on Alert Details Page
#    And I hove over Key Actions button
#    And I select key action type: "True - OWL"
#    And I click button with label: "Save"
#    And I go to the the Audit Log on Alert Details Page
#    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
#    Then I assert there is a row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#    When I am on Main Menu
#    And I open menu item: "Back Office->Subjects->Customers"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
#    And I click button with label: "Search"
#    And I select the first available Customer on Customers Page
#    And I click element by id: "EIM_CustHistoryHeadHistorytab"
#    And I assert that remembered comment is present on Audit Log list on Customer Details Page
#    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
#    Then I assert there is a row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#
#    Examples:
#      | user                |
#      | test_lpe_inv        |
#      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |
#
#  Scenario Outline: Verify Open WLM Alert Flag is not changing while customer still has active WLM Alerts - True - Sanction
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#      | Active/Inactive      | Inactive   |
#    And I execute the following query and get a customer id
#      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG='N' AND ah.FIRST_REASON = 'SAN' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)>1 |
#    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Reopen"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#      | Active/Inactive      | Inactive   |
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Reopen"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I select key action "Match" on Alert Details Page
#    And I hove over Key Actions button
#    And I select key action type: "True - Sanction"
#    And I click button with label: "Save"
#    And I go to the the Audit Log on Alert Details Page
#    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
#    Then I assert there is no row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#    When I am on Main Menu
#    And I open menu item: "Back Office->Subjects->Customers"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
#    And I click button with label: "Search"
#    And I select the first available Customer on Customers Page
#    And I click element by id: "EIM_CustHistoryHeadHistorytab"
#    And I assert that remembered comment is present on Audit Log list on Customer Details Page
#    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
#    Then I assert there is no row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#
#    Examples:
#      | user                |
#      | test_lpe_inv        |
#      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |
#
#  Scenario Outline: Verify Open WLM Alert Flag is changing while customer has not active WLM Alerts - True - Sanction
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#      | Active/Inactive      | Active     |
#    And I execute the following query and get a customer id
#      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG='Y' AND ah.WW_STATUS_CODE in (select CODE from WORKFLOW_STATUSES where NAME ='New') AND ah.FIRST_REASON = 'SAN' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)=1 |
#    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Assign"
#    And I select key action "Match" on Alert Details Page
#    And I hove over Key Actions button
#    And I select key action type: "True - Sanction"
#    And I click button with label: "Save"
#    And I go to the the Audit Log on Alert Details Page
#    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
#    Then I assert there is a row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#    When I am on Main Menu
#    And I open menu item: "Back Office->Subjects->Customers"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
#    And I click button with label: "Search"
#    And I select the first available Customer on Customers Page
#    And I click element by id: "EIM_CustHistoryHeadHistorytab"
#    And I assert that remembered comment is present on Audit Log list on Customer Details Page
#    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
#    Then I assert there is a row in the table with Date "[TODAY_DATE]" and Comment "Open WLM Alert Flag on Subject has been set to N"
#
#    Examples:
#      | user                |
#      | test_lpe_inv        |
#      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |