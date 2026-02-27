#@e2eTesting
#@snb93Project
#@SSSMP1VUIO-673
#@SSSMP1VUIO-794
#@SSSMP1VUIO-796
#@SSSMP1VUIO-938
#@SSSMP1VUIO-940
#@RefactoredE2ETestsRelease


Feature: Refactored E2E Testing - New to Release Workflow for SARIE MX Messages

  This feature consolidates all New-to-Release workflow test cases for various SARIE MX message types.
  Test cases verify alert processing from New status through the complete release workflow including:
  - Assign
  - Request Escalation
  - Escalate to Compliance
  - Compliance Request Release
  - Release (final status)
  
  Background:
    Given I open NetReveal Environment

  # ==================== SSSMP1VUIO-673 ====================

  Scenario: SSSMP1VUIO-673 Prepare test message
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    And I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-673_pacs.004_testMessage.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save the responses to file "testFiles/MxMessages/sanity/messages/mxMessage673.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/mxMessage673.xml.out"
    Then I remember the transactions IDs from the response file "testFiles/MxMessages/sanity/messages/mxMessage673.xml.out"
    
  Scenario Outline: SSSMP1VUIO-673 Test Alert from Hit New to Released
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                                              |
      | Date From       | <today>                                                                            |
      | Active/Inactive | Active                                                                             |
      | Status          | New                                                                                |
      | Data Source     | GenericTransaction                                                                 |
      | Detection Check | 3rd_reimbursement_agent_acc_currency against Internal Currency List (Currency ISO) |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-673%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-673_fieldValues.txt"
    # Assignment action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    # Request Escalation action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Request Escalation"
    And I select value: "Require Compliance Investigation" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    # Escalate to Compliance action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    # Compliance Request Release action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    # Release action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Release"
    And I see following values in dropdown field
      | VALUE                                                   | DROPDOWN FIELD NAME |
      | No concern after reviewing the provided information     | REASON_CODE         |
      | No match between the watchperson and the party involved | REASON_CODE         |
      | No sanctions concern                                    | REASON_CODE         |
      | Others                                                  | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
    # Check second response after alert is Released
    And I wait for end of the processing
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/673secondResponse.xml.out"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "testFiles/MxMessages/673secondResponse.xml.out"
    
    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain     |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | Compliance |

  # ==================== SSSMP1VUIO-794 ====================

  Scenario: SSSMP1VUIO-794 Prepare test message
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-794_pacs.009_testMessage_SOAP.xml |
    
  Scenario Outline: SSSMP1VUIO-794 Test Alert from Hit New to Released
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                             |
      | Date From       | <today>                                                           |
      | Active/Inactive | Active                                                            |
      | Status          | New                                                               |
      | Data Source     | SarieMX                                                           |
      | Type/Sub-Type   | Payment Operations                                                |
      | Detection Check | other_field_values against Worldcheck Sanctions SARIE List (Name) |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-794%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-794_fieldValues.txt"
    # Assignment action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    # Request Escalation action
    And I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I select value: "Require Compliance Investigation" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    # Escalate to Compliance action
    And I hove over Key Actions button
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    # Compliance Request Release action
    And I hove over Key Actions button
    And I select key action type: "Compliance Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    # Release action
    And I clear the message queue "SNB.FROM.NETREVEAL.1"
    And I hove over Key Actions button
    And I select key action type: "Release"
    And I see following values in dropdown field
      | VALUE                                                   | DROPDOWN FIELD NAME |
      | No concern after reviewing the provided information     | REASON_CODE         |
      | No match between the watchperson and the party involved | REASON_CODE         |
      | No sanctions concern                                    | REASON_CODE         |
      | Others                                                  | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
    # Check second response after alert is Released
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/794secondResponse.xml.out"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "testFiles/MxMessages/794secondResponse.xml.out"
    
    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain     |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | Compliance |


  # ==================== SSSMP1VUIO-796 ====================
  
  Scenario: SSSMP1VUIO-796 Prepare test message
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-796_pacs.008_testMessage_SOAP.xml |
    
  Scenario Outline: SSSMP1VUIO-796 Test Alert from Hit New to Released
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                      |
      | Date From       | <today>                                                    |
      | Active/Inactive | Active                                                     |
      | Status          | New                                                        |
      | Data Source     | SarieMX                                                    |
      | Type/Sub-Type   | Payment Operations                                         |
      | Detection Check | debtor_name against Worldcheck Sanctions SARIE List (Name) |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-796%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-796_fieldValues.txt"
    # Assignment action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    # Request Escalation action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Request Escalation"
    And I select value: "Require Compliance Investigation" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    # Escalate to Compliance action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    # Compliance Request Release action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    # Release action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Release"
    And I see following values in dropdown field
      | VALUE                                                   | DROPDOWN FIELD NAME |
      | No concern after reviewing the provided information     | REASON_CODE         |
      | No match between the watchperson and the party involved | REASON_CODE         |
      | No sanctions concern                                    | REASON_CODE         |
      | Others                                                  | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
    # Check second response after alert is Released
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/796secondResponse.xml.out"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/796secondResponse.xml.out"
    
    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain     |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | Compliance |

  # ==================== SSSMP1VUIO-938 ====================

  Scenario: SSSMP1VUIO-938 Prepare test message
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-938_camt.029_testMessage_SOAP.xml |

  Scenario Outline: SSSMP1VUIO-938 Test Alert from Hit New to Released
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                             |
      | Date From       | <today>                                                           |
      | Active/Inactive | Active                                                            |
      | Status          | New                                                               |
      | Data Source     | SarieMX                                                           |
      | Type/Sub-Type   | Payment Operations                                                |
      | Detection Check | other_field_values against Worldcheck Sanctions SARIE List (Name) |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-938%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-938_fieldValues.txt"
    # Assignment action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    # Request Escalation action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Request Escalation"
    And I select value: "Require Compliance Investigation" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    # Escalate to Compliance action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    # Compliance Request Release action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    # Release action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Release"
    And I see following values in dropdown field
      | VALUE                                                   | DROPDOWN FIELD NAME |
      | No concern after reviewing the provided information     | REASON_CODE         |
      | No match between the watchperson and the party involved | REASON_CODE         |
      | No sanctions concern                                    | REASON_CODE         |
      | Others                                                  | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
    # Check second response after alert is Released
    And I wait for end of the processing
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/938secondResponse.xml.out"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "testFiles/MxMessages/938secondResponse.xml.out"
    
    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain     |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | Compliance |

  # ==================== SSSMP1VUIO-940 ====================

  Scenario: SSSMP1VUIO-940 Prepare test message
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-940_pacs.004_testMessage_SOAP.xml |

  Scenario Outline: SSSMP1VUIO-940 Test Alert from Hit New to Released
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                                      |
      | Date From       | <today>                                                                    |
      | Active/Inactive | Active                                                                     |
      | Status          | New                                                                        |
      | Data Source     | SarieMX                                                                    |
      | Detection Check | 3rd_reimbursement_agent_account against SNB Internal list (Account Number) |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-940%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-940_fieldValues.txt"
    # Assignment action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    # Request Escalation action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Request Escalation"
    And I select value: "Require Compliance Investigation" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    # Escalate to Compliance action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    # Compliance Request Release action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    # Release action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Release"
    And I see following values in dropdown field
      | VALUE                                                   | DROPDOWN FIELD NAME |
      | No concern after reviewing the provided information     | REASON_CODE         |
      | No match between the watchperson and the party involved | REASON_CODE         |
      | No sanctions concern                                    | REASON_CODE         |
      | Others                                                  | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
    # Check second response after alert is Released
    And I wait for end of the processing
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/940secondResponse.xml.out"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "testFiles/MxMessages/940secondResponse.xml.out"

    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain     |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | Compliance |

