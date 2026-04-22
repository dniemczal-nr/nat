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

    #SCENARIO 1
  Scenario Outline:  SNB 1: Workflow for AML/SSU/Compliance (New > Under Investigation > Reject Requested > Rejected)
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
    Then I assert that Alert status is "Under Investigation"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
   #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "<Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
   #Execute Reject
    And I select key action type: "Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Rejected"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Examples:
      | XML SOAP File                                  | Queue                | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource |
      | QUICKPAY_AML_TESTDATA_SOAP_1357_1358.xml       | QPMG.OUT.1           | AML          | AML Investigator Group          | AML Supervisor Group          | QuickPay   |
      | MONEYGRAM_AML_TESTDATA_SOAP_1357_1358.xml      | QPMG.OUT.1           | AML          | AML Investigator Group          | AML Supervisor Group          | MoneyGram  |
      | SSSMP1VUIO-1356-SARIEMTMessageForAMLDomain.xml | SNB.FROM.NETREVEAL.1 | AML          | AML Investigator Group          | AML Supervisor Group          | SARIE      |
      | SSSMP1VUIO-1332-SWIFTMTMessageForAMLDomain.xml | SNB.FROM.NETREVEAL.1 | AML          | AML Investigator Group          | AML Supervisor Group          | SWIFT      |
      | NUSUK_AML_TESTDATA_SOAP_2767.xml               | NUSUK.OUT.2          | AML          | AML Investigator Group          | AML Supervisor Group          | NeoIndonesia|

