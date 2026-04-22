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
#     there are already alerts in the correct domains

 #SCENARIO 2:
  Scenario Outline:  SNB 2: Workflow for AML/SSU/Compliance (New > Under Investigation > Information Requested > Under Investigation > Release Requested > Released)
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
    And I select the first not locked Wlm Alert on the All Alerts Page
  #Assigning the alert New -> Under Investigation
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
   #Execute REQUEST INFORMATION ACTION (Under Investigation > Information Requested)
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
      #Execute INFORMATION RECEIVED (Information Requested > Under Investigation)
    And I select key action type: "Information Received"
    And I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Information Received" is present on Alert Audit Log page
    Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
  #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
              # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
  #Execute Reject
    And I select key action type: "Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "Rejected"
#Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "<name>" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
    Examples:
      | XML SOAP File                                  | Queue                | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource |
      | QUICKPAY_SSU_TESTDATA_SOAP_1357_1358.xml       | QPMG.OUT.1           | SSU          | SSU Investigator Group          | SSU Supervisor Group          | QuickPay   |

