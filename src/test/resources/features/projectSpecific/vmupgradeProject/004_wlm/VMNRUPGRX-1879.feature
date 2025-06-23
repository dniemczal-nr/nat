#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1879" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1879
@wlm_regression
@full_regression
@ab_testing
Feature: [VMNRUPGRX-1879] - WLM Alert -Audit logs are not updating fully once Reopened and updating the status

#  Background:
#    Given I open NetReveal Environment

#  @MetroBaseRegression_WLM_Action_QA
#    @MetroBatchLoading_WLM_BaseRegression_QA
#  Scenario Outline: Batch Rescore
    # Prerequirements
#    When I rename all files in "<directory>" local batch directory by removing incremented endofday
#    And I check if there are no undeleted calendar signals to proceed batch processing
#    And I am changing ids in batch files for incrementing one in directory "<directory>"
    # Test
#    And I check & store CURRENTDAY date in NetReveal DB
#    And I set connection with 1 BATCH server
#    And I set SFTP Channel connection with connected REMOTE server
#    And I increment the latest endofday from Acquisition Progress page by one
#    And I rename all files in "<directory>" local batch directory by adding incremented endofday
#    And I put test file from directory "<directory>" into a waiting folder
#    When I create flag test file in directory "<directory>"
#    And I put flag test file from directory "<directory>" into a waiting folder


#    Examples:
#      | directory |
#      | MBv9-938  |

@PEPTypeCustomerInsidePEPPolicy

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify alert count for given CUSTOMER_ID in WLM_PEP domain with reason PEP
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I select value: "PEP" from tokenized list with name: "Check Reason"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG = 'Y' AND ah.FIRST_REASON = 'PEP' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)>1 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    # To change value at the end of writing AT to "New"
    And I filter results by "Status" column with "Reopened" value
    And I select the first available alert on All Alerts Page
  #  And I select key action "Assign" on Alert Details Page <- additional step for final test case
    And I select key action "Match" on Alert Details Page
    And I hove over Key Actions button
    And I select key action type: "True - Inside PEP Policy"
    And I fulfill PEP Type with "High Risk PEP" and click Save on WLM Action Comment Page
    And I go to the the Audit Log on Alert Details Page
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    And I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I select value: "PEP" from tokenized list with name: "Check Reason"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    # To change value at the end of writing AT to "New"
    And I filter results by "Status" column with "Reopened" value
    And I select the first available alert on All Alerts Page
  #  And I select key action "Assign" on Alert Details Page <- additional step for final test case
    And I select key action "Match" on Alert Details Page
    And I hove over Key Actions button
    And I select key action type: "True - Inside PEP Policy"
    And I fulfill PEP Type with "High Risk PEP" and click Save on WLM Action Comment Page
    And I go to the the Audit Log on Alert Details Page
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    And I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
#      | test_lpe_mgr       |
#      | test_lpe_risksymgr |
#      | test_lpe_fraudtech |
#      | test_lpe_supr      |
#      | test_lpe_snrinv    |

  @PEPTypeCustomerOutsidePEPPolicy

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify alert count for given CUSTOMER_ID in WLM_PEP domain with reason PEP
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I select value: "PEP" from tokenized list with name: "Check Reason"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG = 'Y' AND ah.FIRST_REASON = 'PEP' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)>1 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    # To change value at the end of writing AT to "New"
    And I filter results by "Status" column with "Reopened" value
    And I select the first available alert on All Alerts Page
  #  And I select key action "Assign" on Alert Details Page <- additional step for final test case
    And I select key action "Match" on Alert Details Page
    And I hove over Key Actions button
    And I select key action type: "True - Outside PEP Policy"
    And I fulfill PEP Type with "High Risk PEP" and click Save on WLM Action Comment Page
    And I go to the the Audit Log on Alert Details Page
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    And I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I select value: "PEP" from tokenized list with name: "Check Reason"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    # To change value at the end of writing AT to "New"
    And I filter results by "Status" column with "Reopened" value
    And I select the first available alert on All Alerts Page
  #  And I select key action "Assign" on Alert Details Page <- additional step for final test case
    And I select key action "Match" on Alert Details Page
    And I hove over Key Actions button
    And I select key action type: "True - Outside PEP Policy"
    And I fulfill PEP Type with "High Risk PEP" and click Save on WLM Action Comment Page
    And I go to the the Audit Log on Alert Details Page
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    And I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
#      | test_lpe_mgr       |
#      | test_lpe_risksymgr |
#      | test_lpe_fraudtech |
#      | test_lpe_supr      |
#      | test_lpe_snrinv    |

  @TypeCustomerOWL

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify alert count for given CUSTOMER_ID in WLM_PEP domain with reason PEP
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I select value: "PEP" from tokenized list with name: "Check Reason"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG = 'Y' AND ah.FIRST_REASON = 'OWL' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)>1 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    # To change value at the end of writing AT to "New"
    And I filter results by "Status" column with "Reopened" value
    And I select the first available alert on All Alerts Page
  #  And I select key action "Assign" on Alert Details Page <- additional step for final test case
    And I select key action "Match" on Alert Details Page
    And I hove over Key Actions button
    And I select key action type: "True - OWL"
    And I fulfill PEP Type with "High Risk PEP" and click Save on WLM Action Comment Page
    And I go to the the Audit Log on Alert Details Page
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    And I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I select value: "PEP" from tokenized list with name: "Check Reason"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    # To change value at the end of writing AT to "New"
    And I filter results by "Status" column with "Reopened" value
    And I select the first available alert on All Alerts Page
  #  And I select key action "Assign" on Alert Details Page <- additional step for final test case
    And I select key action "Match" on Alert Details Page
    And I hove over Key Actions button
    And I select key action type: "True - OWL"
    And I fulfill PEP Type with "High Risk PEP" and click Save on WLM Action Comment Page
    And I go to the the Audit Log on Alert Details Page
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    And I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
#      | test_lpe_mgr       |
#      | test_lpe_risksymgr |
#      | test_lpe_fraudtech |
#      | test_lpe_supr      |
#      | test_lpe_snrinv    |

  @TypeCustomerSanction

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify alert count for given CUSTOMER_ID in WLM_PEP domain with reason PEP
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I select value: "PEP" from tokenized list with name: "Check Reason"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG = 'Y' AND ah.FIRST_REASON = 'SAN' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)>1 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    # To change value at the end of writing AT to "New"
    And I filter results by "Status" column with "Reopened" value
    And I select the first available alert on All Alerts Page
  #  And I select key action "Assign" on Alert Details Page <- additional step for final test case
    And I select key action "Match" on Alert Details Page
    And I hove over Key Actions button
    And I select key action type: "True - Sanction"
    And I fulfill PEP Type with "High Risk PEP" and click Save on WLM Action Comment Page
    And I go to the the Audit Log on Alert Details Page
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    And I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I select value: "PEP" from tokenized list with name: "Check Reason"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    # To change value at the end of writing AT to "New"
    And I filter results by "Status" column with "Reopened" value
    And I select the first available alert on All Alerts Page
  #  And I select key action "Assign" on Alert Details Page <- additional step for final test case
    And I select key action "Match" on Alert Details Page
    And I hove over Key Actions button
    And I select key action type: "True - Sanction"
    And I fulfill PEP Type with "High Risk PEP" and click Save on WLM Action Comment Page
    And I go to the the Audit Log on Alert Details Page
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |

    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    And I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                            |
      | Comment | Open WLM Alert Flag on Subject has been set to N |
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
#      | test_lpe_mgr       |
#      | test_lpe_risksymgr |
#      | test_lpe_fraudtech |
#      | test_lpe_supr      |
#      | test_lpe_snrinv    |