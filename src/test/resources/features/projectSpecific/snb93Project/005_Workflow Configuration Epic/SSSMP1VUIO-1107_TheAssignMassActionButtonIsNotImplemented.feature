#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-32 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-1107
@snb_apps_93_2.00.0
#moving to 005 for time saving
@snb_apps_93_005


Feature: SSSMP1VUIO-1107 - The Assign mass action button is not implemented

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare Inactive Compliance alerts
    When I log into NetReveal as "admin"
    #1st alert
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/05/2009 |
#    And I wait for end of the processing
    And I filter results by following criteria
      | column              | value            |
      | Type/Sub-Type       | Compliance       |
      | Realtime Message ID | BEAST_DM_COMPL_1 |
      | Status              | New              |
#    And I filter results by "Type/Sub-Type" column with "Compliance" value
#    And I filter results by "Realtime Message ID" column with "BEAST_DM_COMPL_1" value
#    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "System User" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "System User" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I hove over Key Actions button
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
#    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    #2nd alert
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Search"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field           | value      |
#      | Date From       | 01/05/2009 |
#    And I wait for end of the processing
    And I filter results by following criteria
      | column              | value            |
      | Type/Sub-Type       | Compliance       |
      | Realtime Message ID | BEAST_DM_COMPL_1 |
      | Status              | New              |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "System User" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "System User" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I hove over Key Actions button
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
#    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    Then I am logging out

  Scenario Outline: Preparing inactive alerts for SSU, AML and Payment Operations
    When I log into NetReveal as "admin"
    #1st alert
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/05/2009 |
#    And I wait for end of the processing
    And I filter results by following criteria
      | column        | value    |
      | Type/Sub-Type | <domain> |
      | Status        | New      |
#    And I filter results by "Type/Sub-Type" column with "<domain>" value
#    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "System User" user in "<Group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "System User" user in "<Group2>" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I hove over Key Actions button
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
#    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
     #2nd alert
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Search"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field           | value      |
#      | Date From       | 01/05/2009 |
#    And I wait for end of the processing
    And I filter results by following criteria
      | column        | value    |
      | Type/Sub-Type | <domain> |
      | Status        | New      |
#    And I filter results by "Type/Sub-Type" column with "<domain>" value
#    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "System User" user in "<Group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "System User" user in "<Group2>" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I hove over Key Actions button
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
#    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    Then I am logging out

    Examples:
      | domain             | Group1                                | Group2                              |
      | AML                | AML Investigator Group                | AML Supervisor Group                |
      | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group |
      | SSU                | SSU Investigator Group                | SSU Supervisor Group                |

  Scenario Outline: Verify if Inactive Alerts cannot be actioned as a part of Mass Assign Action
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Inactive   |
#    And I wait for end of the processing
    And I filter results by "Type/Sub-Type" column with "<domain>" value
    And I select checkboxes for alerts with values in column "DOMAIN_CODE" and remember their ids
      | <domain> |
      | <domain> |
    And I click button with label: "Assign"
    And I assert that Error message "WRN5556 - You can only mass assign active alerts." is visible on Alert Details Page
    Then I am logging out

    Examples:
      | users                    | domain             |
      | compliance_investigator  | Compliance         |
      | compliance_supervisor    | Compliance         |
      | aml_investigator         | AML                |
      | aml_supervisor           | AML                |
      | payment_ops_investigator | Payment Operations |
      | payment_ops_supervisor   | Payment Operations |
      | ssu_investigator         | SSU                |
      | ssu_supervisor           | SSU                |

  Scenario Outline: Verify if Alerts with different domains cannot be actioned as a part of Mass Assign Action
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
    And I filter results by following criteria
      | column              | value           |
      | Realtime Message ID | <RealtimeMsgID> |
      | Status              | <Status>        |
#    And I filter results by "Status" column with "<Status>" value
#    And I filter results by "Realtime Message ID" column with "<RealtimeMsgID>" value
#    And I wait here for: "5" seconds
    And I select checkboxes for alerts with values in column "STATUS_CODE" and remember their ids
      | <Status> |
      | <Status> |
    And I click button with label: "Assign"
    And I assert that Error message "WRN5602 - Selected alerts are in different domains. Please select alerts from the same domain to proceed." is visible on Alert Details Page
    Then I am logging out

    Examples:
      | users                   | RealtimeMsgID  | Status |
      | compliance_investigator | BEAST_DM_MIX_1 | New    |
      | compliance_supervisor   | BEAST_DM_MIX_1 | New    |

  Scenario Outline: Verify if Alerts with the same domain With status New can be actioned as a part of Mass Assign Action from All Alerts screen and change status to Under Investigation.
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by following criteria
      | column              | value           |
      | Type/Sub-Type       | <domain>        |
      | Realtime Message ID | <RealtimeMsgID> |
#    And I filter results by "Type/Sub-Type" column with "<domain>" value
#    And I filter results by "Realtime Message ID" column with "<RealtimeMsgID>" value
    And I select checkboxes for alerts with values in column "DOMAIN_CODE" and remember their ids
      | <domain> |
      | <domain> |
    And I click button with label: "Assign"
    And I select value: "<Group>" from dropdown list with name: "GROUP_ID"
    And I search and select for "System User" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Confirmation page
    #And I am clearing search criteria on All Alerts Page
    And I wait here for: "3" seconds
    And I search remembered Alert number 1 on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
     #Check audit log
    When I go to the the Audit Log on Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    And I assert that following domain: "<domain>" is present on Alert Audit Log page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait here for: "3" seconds
    And I search remembered Alert number 2 on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #And I wait for end of the processing
    Then I go to the the Audit Log on Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    And I assert that following domain: "<domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | users                    | Action               | Comment          | AuditFromStatus1 | AuditToStatus1      | Reason                           | domain             | Group                                 | RealtimeMsgID        |
      | compliance_investigator  | Assign (Mass Action) | Autotest Comment | New              | Under Investigation | Investigation Initial Assignment | Compliance         | Compliance Investigator Group         | BEAST_DM_COMPL_2_INV |
      | compliance_supervisor    | Assign (Mass Action) | Autotest Comment | New              | Under Investigation | Investigation Initial Assignment | Compliance         | Compliance Supervisor Group           | BEAST_DM_COMPL_2_SUP |
      | aml_investigator         | Assign (Mass Action) | Autotest Comment | New              | Under Investigation | Investigation Initial Assignment | AML                | AML Investigator Group                | BEAST_DM_AML_1_INV   |
      | aml_supervisor           | Assign (Mass Action) | Autotest Comment | New              | Under Investigation | Investigation Initial Assignment | AML                | AML Supervisor Group                  | BEAST_DM_AML_1_SUP   |
      | payment_ops_investigator | Assign (Mass Action) | Autotest Comment | New              | Under Investigation | Investigation Initial Assignment | Payment Operations | Payment Operations Investigator Group | BEAST_DM_PO_1_INV    |
      | payment_ops_supervisor   | Assign (Mass Action) | Autotest Comment | New              | Under Investigation | Investigation Initial Assignment | Payment Operations | Payment Operations Supervisor Group   | BEAST_DM_PO_1_SUP    |
      | ssu_investigator         | Assign (Mass Action) | Autotest Comment | New              | Under Investigation | Investigation Initial Assignment | SSU                | SSU Investigator Group                | BEAST_DM_SSU_1_INV   |
      | ssu_supervisor           | Assign (Mass Action) | Autotest Comment | New              | Under Investigation | Investigation Initial Assignment | SSU                | SSU Supervisor Group                  | BEAST_DM_SSU_1_SUP   |

  Scenario Outline: Verify if multiple Alerts with the same domain can be actioned as a part of Mass Assign Action from All Alerts screen.
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |
      | Status          | Under Investigation |
    And I filter results by following criteria
      | column              | value           |
      | Type/Sub-Type       | <domain>        |
      | Realtime Message ID | <RealtimeMsgID> |
#    And I filter results by "Type/Sub-Type" column with "<domain>" value
#    And I filter results by "Realtime Message ID" column with "<RealtimeMsgID>" value
    And I select checkboxes for alerts with values in column "DOMAIN_CODE" and remember their ids
      | <domain> |
      | <domain> |
    And I click button with label: "Assign"
    And I select value: "<Group>" from dropdown list with name: "GROUP_ID"
    And I search and select for "%<AssignTo>%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I search remembered Alert number 1 on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Check audit log
    Then I go to the the Audit Log on Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    And I assert that following domain: "<domain>" is present on Alert Audit Log page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert number 2 on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    Then I go to the the Audit Log on Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    And I assert that following domain: "<domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | users                    | Action               | Comment          | AuditFromStatus1    | AuditToStatus1      | Reason                    | domain             | Group                                 | AssignTo                | RealtimeMsgID        |
      | compliance_investigator  | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | Compliance         | Compliance Investigator Group         | compliance_investigator | BEAST_DM_COMPL_2_INV |
      | compliance_supervisor    | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | Compliance         | Compliance Supervisor Group           | compliance_supervisor   | BEAST_DM_COMPL_2_SUP |
      | aml_investigator         | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | AML                | AML Investigator Group                | aml_investigator        | BEAST_DM_AML_1_INV   |
      | aml_supervisor           | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | AML                | AML Supervisor Group                  | SNB aml_supervisor      | BEAST_DM_AML_1_SUP   |
      | payment_ops_investigator | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | Payment Operations | Payment Operations Investigator Group | Operations Investigator | BEAST_DM_PO_1_INV    |
      | payment_ops_supervisor   | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | Payment Operations | Payment Operations Supervisor Group   | Operations Supervisor   | BEAST_DM_PO_1_SUP    |
      | ssu_investigator         | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | SSU                | SSU Investigator Group                | ssu_investigator        | BEAST_DM_SSU_1_INV   |
      | ssu_supervisor           | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | SSU                | SSU Supervisor Group                  | ssu_supervisor          | BEAST_DM_SSU_1_SUP   |

  Scenario Outline: Verify if Alerts with different domains cannot be actioned as a part of Mass Assign Action from My Active Alerts screen
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
    And I filter results by following criteria
      | column              | value           |
      | Realtime Message ID | <RealtimeMsgID> |
      | Status              | <Status>        |
#    And I filter results by "Realtime Message ID" column with "<RealtimeMsgID>" value
#    And I filter results by "Status" column with "<Status>" value
    And I select checkboxes for alerts with values in column "STATUS_CODE" and remember their ids
      | <Status> |
    And I click button with label: "Assign"
    And I select value: "<Group>" from dropdown list with name: "GROUP_ID"
    And I search and select for "<User>" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Confirmation page
#    And I wait for end of the processing
    #And I am on Main Menu
    #And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
    And I filter results by following criteria
      | column              | value           |
      | Realtime Message ID | <RealtimeMsgID> |
      | Status              | <Status>        |
#    And I filter results by "Status" column with "<Status>" value
#    And I filter results by "Realtime Message ID" column with "<RealtimeMsgID>" value
    And I select checkboxes for alerts with values in column "STATUS_CODE" and remember their ids
      | <Status> |
    And I click button with label: "Assign"
    And I select value: "<Group>" from dropdown list with name: "GROUP_ID"
    And I search and select for "<User>" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximise SEARCH MY ALERTS section
    And I am providing and submitting a search criteria on My Alerts:
      | field     | value      |
      | Date From | 01/05/2009 |
    And I filter results by "Realtime Message ID" column with "<RealtimeMsgID>" value
    And I select checkboxes for alerts with values in column "STATUS_CODE" and remember their ids
      | <Status2> |
      | <Status2> |
    And I click button with label: "Assign"
    And I assert that Error message "WRN5602 - Selected alerts are in different domains. Please select alerts from the same domain to proceed." is visible on Alert Details Page
    Then I am logging out

    Examples:
      | users                   | Group                         | RealtimeMsgID  | Status | Status2             | User                      |
      | compliance_investigator | Compliance Investigator Group | BEAST_DM_MIX_1 | New    | Under Investigation | %compliance_investigator% |
      | compliance_supervisor   | Compliance Supervisor Group   | BEAST_DM_MIX_2 | New    | Under Investigation | %compliance_supervisor%   |


  Scenario Outline: Verify if My Active Alerts can be actioned as a part of Mass Assign Action from My Active Alerts screen
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximise SEARCH MY ALERTS section
    And I am providing and submitting a search criteria on My Alerts:
      | field     | value      |
      | Date From | 01/05/2009 |
    And I filter results by following criteria
      | column              | value           |
      | Type/Sub-Type       | <domain>        |
      | Status              | <Status>        |
      | Realtime Message ID | <RealtimeMsgID> |
#    And I filter results by "Status" column with "<Status>" value
#    And I filter results by "Type/Sub-Type" column with "<domain>" value
#    And I filter results by "Realtime Message ID" column with "<RealtimeMsgID>" value
    And I select checkboxes for alerts with values in column "DOMAIN_CODE" and remember their ids
      | <domain> |
      | <domain> |
    And I click button with label: "Assign"
    And I select value: "<Group>" from dropdown list with name: "GROUP_ID"
    And I search and select for "System User" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert number 1 on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Check audit log
    When I go to the the Audit Log on Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    And I assert that following domain: "<domain>" is present on Alert Audit Log page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert number 2 on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    Then I go to the the Audit Log on Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    And I assert that following domain: "<domain>" is present on Alert Audit Log page
    Then I am logging out


    Examples:
      | users                    | Action               | Comment          | AuditFromStatus1    | AuditToStatus1      | Reason                    | domain             | Group                                 | Status              | RealtimeMsgID        |
      | compliance_investigator  | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | Compliance         | Compliance Investigator Group         | Under Investigation | BEAST_DM_COMPL_2_INV |
      | compliance_supervisor    | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | Compliance         | Compliance Supervisor Group           | Under Investigation | BEAST_DM_COMPL_2_SUP |
      | aml_investigator         | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | AML                | AML Investigator Group                | Under Investigation | BEAST_DM_AML_1_INV   |
      | aml_supervisor           | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | AML                | AML Supervisor Group                  | Under Investigation | BEAST_DM_AML_1_SUP   |
      | payment_ops_investigator | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | Payment Operations | Payment Operations Investigator Group | Under Investigation | BEAST_DM_PO_1_INV    |
      | payment_ops_supervisor   | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | Payment Operations | Payment Operations Supervisor Group   | Under Investigation | BEAST_DM_PO_1_SUP    |
      | ssu_investigator         | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | SSU                | SSU Investigator Group                | Under Investigation | BEAST_DM_SSU_1_INV   |
      | ssu_supervisor           | Assign (Mass Action) | Autotest Comment | Under Investigation | Under Investigation | Alert Ready For Treatment | SSU                | SSU Supervisor Group                  | Under Investigation | BEAST_DM_SSU_1_SUP   |


  Scenario: Verify if Alerts with 2 different statuses will have different reasons
    #Preparation of alert different then New status, that will be easily visible on Alert Search screen
    When I prepare an unique WLM TF messages from SVN file "1107_testdata.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value   |
      | Alert ID        | %W%     |
      | Active/Inactive | Active  |
      | Status          | New     |
      | Data Source     | SarieMX |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO#SARIEMX#PayOps#2201" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "System User" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "System User" user in "Query Team Group" group on the Search EIM User Page
    And I assert that Alert status is "Information Requested"
    And I click button with label: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I click popup field by id: "popup_null__SNB_WLM_AlertDetails_PriorityFlag__SNB_WLM_Priority_Popup"
    And I wait here for: "3" seconds
    And I select value: "Yes" from dropdown list name: "SNB_PRIORITY_FLAG" in the popup with id: "SNB_WLM_Priority_Popup"
    And I click element by id: "SNB_WLM_Priority_PopupSNB_WLM_Priority_Popup_Save0"
    #Preparation of alert in the New status, that will be easily visible on Alert Search screen
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value   |
      | Alert ID        | %W%     |
      | Active/Inactive | Active  |
      | Status          | New     |
      | Data Source     | SarieMX |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO#SARIEMX#PayOps#2201" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I click button with label: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I click popup field by id: "popup_null__SNB_WLM_AlertDetails_PriorityFlag__SNB_WLM_Priority_Popup"
    And I wait here for: "3" seconds
    And I select value: "Yes" from dropdown list name: "SNB_PRIORITY_FLAG" in the popup with id: "SNB_WLM_Priority_Popup"
    And I click element by id: "SNB_WLM_Priority_PopupSNB_WLM_Priority_Popup_Save0"
   #Searching, selecting those 2 alerts on Group Alerts search screen and performing Mass Assign action
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
      | Priority?       | Yes        |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO#SARIEMX#PayOps#2201" value
    And I select checkboxes for alerts with values in column "STATUS_CODE" and remember their ids
      | Information Requested |
      | New                   |
    And I click button with label: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "System User" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I select value: "Reassign in absence" from dropdown list with name: "REASON_CODE"
    And I enter value: "Mass_assign_test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I assert that Workflow completion success message is visible on Confirmation page
    #Check audit log for Information Requested alert
    And I search remembered Alert number 1 on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    When I go to the the Audit Log on Alert Details Page
    Then I assert that following action: "Assign (Mass Action)" is present on Alert Audit Log page
    Then I assert that following comment: "Mass_assign_test" is present on Alert Audit Log page
    Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following reason: "Reassign in absence" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Check audit log for New alert
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert number 2 on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    Then I go to the the Audit Log on Alert Details Page
    Then I assert that following action: "Assign (Mass Action)" is present on Alert Audit Log page
    Then I assert that following comment: "Mass_assign_test" is present on Alert Audit Log page
    Then I assert that following from status: "New" is present on Alert Audit Log page
    Then I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    Then I assert that following reason: "Investigation Initial Assignment" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    Then I am logging out

