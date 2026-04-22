#@e2eTesting
#@snb93Project
#@SSSMP1VUIO-793
#@SSSMP1VUIO-795
#@SSSMP1VUIO-797
#@SSSMP1VUIO-939
#@SSSMP1VUIO-941
#@SSSMP1VUIO-945
@RefactoredE2ETestsReject

Feature: SSSMP1VUIO-2108_2109 Testing - Workflow - MoneyGram & QuickPay New to Rejected status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: SNB 9: Workflow for Payment Operations New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested >  Compliance Confirmation (via Compliance No Response) > Reject Requested > Rejected
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    Then I clear the message queue "<Queue>"
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value          |
      | Active/Inactive | Active         |
      | Status          | New            |
      | Date From       | 01/05/2009     |
      | Message ID      | remembered     |
      | Data Source     | <dataSource>   |
      | Type/Sub-Type   | <Alert Domain> |
    Then I select the first not locked Wlm Alert on the All Alerts Page
        #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | <Alert Domain Investigator Group> | GROUP_ID            |
    When I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
      #Execute REQUEST ESCALATION ACTION (Under Investigation > Escalation Requested)
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Escalation Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Escalation" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
      #Execute ESCALATE TO COMPLIANCE ACTION (Escalation Requested > Compliance Confirmation)
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Escalate to Compliance" is present on Alert Audit Log page
    And I assert that following from status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
       #Execute COMPLIANCE REQUEST INFORMATION ACTION (Compliance Confirmation > Compliance Request Information)
    Then I select key action type: "Compliance Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute COMPLIANCE NO RESPONSE (Compliance Request Information > Compliance Confirmation (via Compliance No Response))
    And I select key action type: "Compliance No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System User%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance No Response" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Compliance Request Reject
    And I select key action type: "Compliance Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System User%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
        #Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Release" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Release Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Reject
    And I select key action type: "Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "Rejected"
        #Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    Examples:
      | XML SOAP File                                                | Queue                | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource |
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml                  | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | QuickPay   |