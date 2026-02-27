#@e2eTesting
#@snb93Project
#@SSSMP1VUIO-793
#@SSSMP1VUIO-795
#@SSSMP1VUIO-797
#@SSSMP1VUIO-939
#@SSSMP1VUIO-941
#@SSSMP1VUIO-945
#@RefactoredE2ETestsReject

Feature: Refactored E2E Testing - New to Reject Workflow for SARIE MX Messages
  This feature consolidates all New-to-Reject workflow test cases for various SARIE MX message types.
  Test cases verify alert processing from New status through the complete rejection workflow including:
  - Assign
  - Request Escalation
  - Escalate to Compliance
  - Compliance Request Reject
  - Reject (final status)

  Background:
    Given I open NetReveal Environment

  # ==================== SSSMP1VUIO-793 ====================
  
  @snb_apps_93_NewToReject_pacs001_head001
  Scenario: SSSMP1VUIO-793 - SARIEMX pacs.001.001.02 Alert (status from New-to-Reject)
    # Prepare test message
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-793_head.001_testMessage_SOAP.xml |

    # Test Alert from Hit New to Rejected
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                                      |
      | Date From       | <today>                                                                    |
      | Active/Inactive | Active                                                                     |
      | Status          | New                                                                        |
      | Data Source     | SarieMX                                                                    |
      | Type/Sub-Type   | Payment Operations                                                         |
      | Detection Check | app_header_other_field_values against Internal Keyword list (SNB Keywords) |
      | Message ID      | remembered                                                                 |
    Then I select the first not locked Wlm Alert on the All Alerts Page

    # Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT_listTable" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-793_fieldValues.txt"

    # Execute Assign action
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

    # Compliance Confirmation action
    And I hove over Key Actions button
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"

    # Compliance Request Reject action
    And I hove over Key Actions button
    And I select key action type: "Compliance Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"

    # Reject action
    And I hove over Key Actions button
    And I select key action type: "Reject"
    And I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME |
      | No Response                            | REASON_CODE         |
      | Incomplete beneficiary information     | REASON_CODE         |
      | Incorrect beneficiary information      | REASON_CODE         |
      | Incorrect remitter information         | REASON_CODE         |
      | Incomplete remitter information        | REASON_CODE         |
      | Due to internal policy                 | REASON_CODE         |
      | Incomplete inquiry answers received    | REASON_CODE         |
      | As per remitter request                | REASON_CODE         |
      | As per beneficiary request             | REASON_CODE         |
      | Incomplete documents received          | REASON_CODE         |
      | Incorrect documents received           | REASON_CODE         |
      | As per RM request                      | REASON_CODE         |
      | Regulatory Requirements Non Compliance | REASON_CODE         |
      | Others                                 | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "Autotest Comment" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"

    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following comment: "Autotest Comment" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    Then I assert that following reason: "Others" is present on Alert Audit Log page
    Then I assert that following domain: "Compliance" is present on Alert Audit Log page

    # Check second response after alert is Rejected
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/793secondResponse.xml.out"
    Then I read the checks from the response file and confirm APPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/793secondResponse.xml.out"

  # ==================== SSSMP1VUIO-795 ====================

  Scenario: SSSMP1VUIO-795 - SARIEMX pacs.001.001.09 Alert (status from New-to-Reject)
    # Prepare test message
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-795_head.001_testMessage_SOAP.xml |

    # Test Alert from Hit New to Rejected
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                |
      | Date From       | <today>                                              |
      | Active/Inactive | Active                                               |
      | Status          | New                                                  |
      | Data Source     | SarieMX                                              |
      | Type/Sub-Type   | Payment Operations                                   |
      | Detection Check | debtor_name against PEP Watch list (SNB Watchlists)  |
      | Message ID      | remembered                                           |
    Then I select the first not locked Wlm Alert on the All Alerts Page

    # Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-795_fieldValues.txt"

    # Execute Assign action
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

    # Compliance Confirmation action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"

    # Compliance Request Reject action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"

    # Reject action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Reject"
    And I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME |
      | No Response                            | REASON_CODE         |
      | Incomplete beneficiary information     | REASON_CODE         |
      | Incorrect beneficiary information      | REASON_CODE         |
      | Incorrect remitter information         | REASON_CODE         |
      | Incomplete remitter information        | REASON_CODE         |
      | Due to internal policy                 | REASON_CODE         |
      | Incomplete inquiry answers received    | REASON_CODE         |
      | As per remitter request                | REASON_CODE         |
      | As per beneficiary request             | REASON_CODE         |
      | Incomplete documents received          | REASON_CODE         |
      | Incorrect documents received           | REASON_CODE         |
      | As per RM request                      | REASON_CODE         |
      | Regulatory Requirements Non Compliance | REASON_CODE         |
      | Others                                 | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "Autotest Comment" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"

    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following comment: "Autotest Comment" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    Then I assert that following reason: "Others" is present on Alert Audit Log page
    Then I assert that following domain: "Compliance" is present on Alert Audit Log page

    # Check second response after alert is Rejected
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/795secondResponse.xml.out"
    Then I read the checks from the response file and confirm APPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/795secondResponse.xml.out"

  # ==================== SSSMP1VUIO-797 ====================

  Scenario: SSSMP1VUIO-797 - SARIEMX pacs.008.001.09 Alert (status from New-to-Reject)
    # Prepare test message
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-797_pacs.008_testMessage_SOAP.xml |

    # Test Alert from Hit New to Rejected
    When I log into NetReveal as "admin"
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
    Then I select the first not locked Wlm Alert on the All Alerts Page

    # Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-797_fieldValues.txt"

    # Execute Assign action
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

    # Compliance Confirmation action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"

    # Compliance Request Reject action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"

    # Reject action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Reject"
    And I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME |
      | No Response                            | REASON_CODE         |
      | Incomplete beneficiary information     | REASON_CODE         |
      | Incorrect beneficiary information      | REASON_CODE         |
      | Incorrect remitter information         | REASON_CODE         |
      | Incomplete remitter information        | REASON_CODE         |
      | Due to internal policy                 | REASON_CODE         |
      | Incomplete inquiry answers received    | REASON_CODE         |
      | As per remitter request                | REASON_CODE         |
      | As per beneficiary request             | REASON_CODE         |
      | Incomplete documents received          | REASON_CODE         |
      | Incorrect documents received           | REASON_CODE         |
      | As per RM request                      | REASON_CODE         |
      | Regulatory Requirements Non Compliance | REASON_CODE         |
      | Others                                 | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "Autotest Comment" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"

    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following comment: "Autotest Comment" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    Then I assert that following reason: "Others" is present on Alert Audit Log page
    Then I assert that following domain: "Compliance" is present on Alert Audit Log page

    # Check second response after alert is Rejected
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/797secondResponse.xml.out"
    Then I read the checks from the response file and confirm APPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/797secondResponse.xml.out"

  # ==================== SSSMP1VUIO-939 ====================

  Scenario: SSSMP1VUIO-939 - SARIEMX pacs.001.001.02 Alert (status from New-to-Reject)
    # Prepare test message
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-939_head.001_testMessage_SOAP.xml |
      

    # Test Alert from Hit New to Rejected
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                |
      | Date From       | <today>                                              |
      | Active/Inactive | Active                                               |
      | Status          | New                                                  |
      | Data Source     | SarieMX                                              |
      | Type/Sub-Type   | Payment Operations                                   |
      | Detection Check | debtor_name against PEP Watch list (SNB Watchlists)  |
      | Message ID      | remembered                                           |
    Then I select the first not locked Wlm Alert on the All Alerts Page

    # Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-939_fieldValues.txt"

    # Execute Assign action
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

    # Compliance Confirmation action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"

    # Compliance Request Reject action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"

    # Reject action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Reject"
    And I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME |
      | No Response                            | REASON_CODE         |
      | Incomplete beneficiary information     | REASON_CODE         |
      | Incorrect beneficiary information      | REASON_CODE         |
      | Incorrect remitter information         | REASON_CODE         |
      | Incomplete remitter information        | REASON_CODE         |
      | Due to internal policy                 | REASON_CODE         |
      | Incomplete inquiry answers received    | REASON_CODE         |
      | As per remitter request                | REASON_CODE         |
      | As per beneficiary request             | REASON_CODE         |
      | Incomplete documents received          | REASON_CODE         |
      | Incorrect documents received           | REASON_CODE         |
      | As per RM request                      | REASON_CODE         |
      | Regulatory Requirements Non Compliance | REASON_CODE         |
      | Others                                 | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "Autotest Comment" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"

    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following comment: "Autotest Comment" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    Then I assert that following reason: "Others" is present on Alert Audit Log page
    Then I assert that following domain: "Compliance" is present on Alert Audit Log page

    # Check second response after alert is Rejected
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/939secondResponse.xml.out"
    Then I read the checks from the response file and confirm APPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/939secondResponse.xml.out"

  # ==================== SSSMP1VUIO-941 ====================
  
  Scenario: SSSMP1VUIO-941 - SARIEMX camt.029.001.06 Alert (status from New-to-Reject)
    # Prepare test message
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-941_camt.029_testMessage_SOAP.xml |

    # Test Alert from Hit New to Rejected
    When I log into NetReveal as "admin"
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
    Then I select the first not locked Wlm Alert on the All Alerts Page

    # Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-941_fieldValues.txt"

    # Execute Assign action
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

    # Compliance Confirmation action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"

    # Compliance Request Reject action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"

    # Reject action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Reject"
    And I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME |
      | No Response                            | REASON_CODE         |
      | Incomplete beneficiary information     | REASON_CODE         |
      | Incorrect beneficiary information      | REASON_CODE         |
      | Incorrect remitter information         | REASON_CODE         |
      | Incomplete remitter information        | REASON_CODE         |
      | Due to internal policy                 | REASON_CODE         |
      | Incomplete inquiry answers received    | REASON_CODE         |
      | As per remitter request                | REASON_CODE         |
      | As per beneficiary request             | REASON_CODE         |
      | Incomplete documents received          | REASON_CODE         |
      | Incorrect documents received           | REASON_CODE         |
      | As per RM request                      | REASON_CODE         |
      | Regulatory Requirements Non Compliance | REASON_CODE         |
      | Others                                 | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "Autotest Comment" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"

    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following comment: "Autotest Comment" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    Then I assert that following reason: "Others" is present on Alert Audit Log page
    Then I assert that following domain: "Compliance" is present on Alert Audit Log page

    # Check second response after alert is Rejected
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/941secondResponse.xml.out"
    Then I read the checks from the response file and confirm APPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/941secondResponse.xml.out"

  # ==================== SSSMP1VUIO-945 ====================
  
  Scenario: SSSMP1VUIO-945 - SARIEMX pacs.008.001.06 Alert (status from New-to-Reject)
    # Prepare test message
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-945_pacs.008_testMessage_SOAP.xml |

    # Test Alert from Hit New to Rejected
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                                                |
      | Date From       | <today>                                                                              |
      | Active/Inactive | Active                                                                               |
      | Status          | New                                                                                  |
      | Data Source     | SarieMX                                                                              |
      | Type/Sub-Type   | AML                                                                                  |
      | Detection Check | 3rd_reimbursement_agent_account against AML Monitoring List - SARIE (Account Number) |
    Then I select the first not locked Wlm Alert on the All Alerts Page

    # Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT" from file "testFiles/MxMessages/fieldValues/SSSMP1VUIO-945_fieldValues.txt"

    # Execute Assign action
    And I select key action type: "Assign"
    And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"

    # Execute Request Reject action
    And I select key action type: "Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"

    # Reject action
    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Reject"
    And I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME |
      | No Response                            | REASON_CODE         |
      | Incomplete beneficiary information     | REASON_CODE         |
      | Incorrect beneficiary information      | REASON_CODE         |
      | Incorrect remitter information         | REASON_CODE         |
      | Incomplete remitter information        | REASON_CODE         |
      | Due to internal policy                 | REASON_CODE         |
      | Incomplete inquiry answers received    | REASON_CODE         |
      | As per remitter request                | REASON_CODE         |
      | As per beneficiary request             | REASON_CODE         |
      | Incomplete documents received          | REASON_CODE         |
      | Incorrect documents received           | REASON_CODE         |
      | As per RM request                      | REASON_CODE         |
      | Regulatory Requirements Non Compliance | REASON_CODE         |
      | Others                                 | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "Autotest Comment" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"

    # Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following comment: "Autotest Comment" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    Then I assert that following reason: "Others" is present on Alert Audit Log page
    Then I assert that following domain: "AML" is present on Alert Audit Log page

    # Check second response after alert is Rejected
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/945secondResponse.xml.out"
    Then I read the checks from the response file and confirm APPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/945secondResponse.xml.out"

