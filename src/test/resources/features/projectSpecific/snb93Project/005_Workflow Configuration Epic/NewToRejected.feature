#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1331 -Dheadless=false



@SSSMP1VUIO-NewToReject
@snb_apps_93
@snb_apps_93_2.04.0
@snb_apps_93_005
@SSSMP1VUIO-e2e

  #SNB 1: Workflow for AML/SSU/Compliance SWIFT MT, SARIE MT, MoneyGram & QuickPay,NeoIndonesia,Prescreening (New > Under Investigation > Reject Requested > Rejected)
  #SNB 2: Workflow for AML/SSU/Compliance SWIFT MT, SARIE MT, MoneyGram & QuickPay,NeoIndonesia,Prescreening (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
  #SNB 3: Workflow for AML/SSU/Compliance SWIFT MT, SARIE MT, MoneyGram & QuickPay,NeoIndonesia,Prescreening (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)
  #SNB 4: Workflow for Payment Operations/PreScreening SWIFT MT, SARIE MT, MoneyGram & QuickPay,NeoIndonesia,Prescreening (New > Under Investigation > Reject Requested > Rejected)
  #SNB 5: Workflow for Payment Operations/PreScreening SWIFT MT, SARIE MT, MoneyGram & QuickPay,NeoIndonesia,Prescreening (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
  #SNB 6: Workflow for Payment Operations/PreScreening SWIFT MT, SARIE MT, MoneyGram & QuickPay,NeoIndonesia,Prescreening (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)
  #SNB 7: Workflow for Payment Operations/PreScreening SWIFT MT, SARIE MT, MoneyGram & QuickPay,NeoIndonesia,Prescreening (New > Under Investigation > Escalation Requested > Compliance Confirmation > Reject Requested > Rejected)
  #SNB 8: Workflow for Payment Operations/PreScreening SWIFT MT, SARIE MT, MoneyGram & QuickPay,NeoIndonesia,Prescreening (New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance Information Received) > Reject Requested > Rejected)
  #SNB 9: Workflow for Payment Operations/PreScreening SWIFT MT, SARIE MT, MoneyGram & QuickPay,NeoIndonesia,Prescreening (New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance No Response) > Reject Requested > Rejected)
  #SNB 10: Workflow for Alerts created via MQ (New > Under Investigation > Reject Requested > Rejected)
  #SNB 11: Workflow for Alerts created via MQ (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
  #SNB 12: Workflow for Alerts created via MQ (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)

@DomainSanity
Feature: New To Reject Workflow Action TC

  Background:
    Given I open NetReveal Environment

    #SCENARIO 1
  Scenario Outline:  SNB 1: Workflow for AML/SSU/Compliance/PreScreening (New > Under Investigation > Reject Requested > Rejected)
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
    #Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                                  | Queue                | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | QUICKPAY_AML_TESTDATA_SOAP_1357_1358.xml       | QPMG.OUT.1           | AML          | AML Investigator Group          | AML Supervisor Group          | QuickPay     |
      | MONEYGRAM_AML_TESTDATA_SOAP_1357_1358.xml      | QPMG.OUT.1           | AML          | AML Investigator Group          | AML Supervisor Group          | MoneyGram    |
      | SSSMP1VUIO-1356-SARIEMTMessageForAMLDomain.xml | SNB.FROM.NETREVEAL.1 | AML          | AML Investigator Group          | AML Supervisor Group          | SARIE        |
      | SSSMP1VUIO-1332-SWIFTMTMessageForAMLDomain.xml | SNB.FROM.NETREVEAL.1 | AML          | AML Investigator Group          | AML Supervisor Group          | SWIFT        |
      | NUSUK_AML_TESTDATA_SOAP_2767.xml               | NUSUK.OUT.2          | AML          | AML Investigator Group          | AML Supervisor Group          | NeoIndonesia |

 #SCENARIO 2:
  Scenario Outline:  SNB 2: Workflow for AML/SSU/Compliance/PreScreening (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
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
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                                  | Queue                | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | QUICKPAY_SSU_TESTDATA_SOAP_1357_1358.xml       | QPMG.OUT.1           | SSU          | SSU Investigator Group          | SSU Supervisor Group          | QuickPay     |
      | MONEYGRAM_SSU_TESTDATA_SOAP_1357_1358.xml      | QPMG.OUT.1           | SSU          | SSU Investigator Group          | SSU Supervisor Group          | MoneyGram    |
      | SSSMP1VUIO-1356-SARIEMTMessageForAMLDomain.xml | SNB.FROM.NETREVEAL.1 | AML          | AML Investigator Group          | AML Supervisor Group          | SARIE        |
      | SSSMP1VUIO-1332-SWIFTMTMessageForAMLDomain.xml | SNB.FROM.NETREVEAL.1 | AML          | AML Investigator Group          | AML Supervisor Group          | SWIFT        |
      | NUSUK_AML_TESTDATA_SOAP_2767.xml               | NUSUK.OUT.2          | AML          | AML Investigator Group          | AML Supervisor Group          | NeoIndonesia |

 #SCENARIO 3:
  Scenario Outline:  SNB 3: Workflow for AML/SSU/Compliance/PreScreening (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)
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
  #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    And I see following values in dropdown field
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
     #Execute No Response (Information Requested > No Response)
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
     #Audit Log
    And I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following to status: "No Response" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
  #Execute Request Reject
#        When I hove over Key Actions button
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
  # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "No Response" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
  #Execute Reject
#        When I hove over Key Actions button
    And I select key action type: "Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "Rejected"
    #Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                                    | Queue                | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | QUICKPAY_COMPLIANCE_TESTDATA_SOAP_1357_1358.xml  | QPMG.OUT.1           | Compliance   | Compliance Investigator Group   | Compliance Supervisor Group   | QuickPay     |
      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP_1357_1358.xml | QPMG.OUT.1           | Compliance   | Compliance Investigator Group   | Compliance Supervisor Group   | MoneyGram    |
      | SSSMP1VUIO-1356-SARIEMTMessageForAMLDomain.xml   | SNB.FROM.NETREVEAL.1 | AML          | AML Investigator Group          | AML Supervisor Group          | SARIE        |
      | SSSMP1VUIO-1332-SWIFTMTMessageForAMLDomain.xml   | SNB.FROM.NETREVEAL.1 | AML          | AML Investigator Group          | AML Supervisor Group          | SWIFT        |
      | NUSUK_AML_TESTDATA_SOAP_2767.xml                 | NUSUK.OUT.2          | AML          | AML Investigator Group          | AML Supervisor Group          | NeoIndonesia |

   #SCENARIO 4:
  Scenario Outline: SNB 4: Workflow for Payment Operations New > Under Investigation > Reject Requested > Rejected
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
    #Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                                                | Queue                | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource   |
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml                  | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | QuickPay     |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml                 | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | MoneyGram    |
      | SSSMP1VUIO-1356-SARIEMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SARIE        |
      | SSSMP1VUIO-1332-SWIFTMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SWIFT        |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2767.xml                          | NUSUK.OUT.2          | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | NeoIndonesia |

  #SCENARIO 4b (merged from SSSMP1VUIO-1061): PO Reject -> Transaction Status Failed + APPROVED 2nd response
  @SSSMP1VUIO-1061
  @ConsolidatedSanity
  Scenario Outline: SNB 4b: Reject single alert and verify transaction status Failed and APPROVED second response (PaymentOperations)
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value          |
      | Alert ID        | W%             |
      | Active/Inactive | Active         |
      | Status          | New            |
      | Type/Sub-Type   | Payment Operations |
      | Message ID      | remembered         |
    And I select the first not locked Wlm Alert on the All Alerts Page
   #Assign -> Request Reject -> Reject
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action type: "Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    And I select key action type: "Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "Rejected test" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
   #Verify transaction status updated to Failed + APPROVED second response
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value    |
      | Alert ID        | W%       |
      | Active/Inactive | Inactive |
      | Status          | Rejected |
      | Message ID      | remembered         |
    And I see value: "Failed" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
    And I wait for end of the processing
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "<Output Path>"
    And I read the checks from the response file and confirm APPROVED for second <value> tags "<Output Path>"
    Then I am logging out

    Examples:
      | XML SOAP File             | Output Path                                     |
      | SSSMP1VUIO-1061_SOAP1.xml | testFiles/MxMessages/1061secondResponse.xml.out |

   #SCENARIO 5:
  Scenario Outline:  SNB 5: Workflow for Payment Operations (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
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
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    #Audit Log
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
    Then I assert that Alert status is "Rejected"
    #Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                                                | Queue                | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource   |
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml                  | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | QuickPay     |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml                 | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | MoneyGram    |
      | SSSMP1VUIO-1356-SARIEMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SARIE        |
      | SSSMP1VUIO-1332-SWIFTMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SWIFT        |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2767.xml                          | NUSUK.OUT.2          | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | NeoIndonesia |

#SCENARIO 6:
  Scenario Outline:  SNB 6: Workflow for Payment Operations (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)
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
     #Execute No Response (Information Requested > No Response)
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
     # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "No Response" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    #Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "No Response" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    #Execute Reject
#        When I hove over Key Actions button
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
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                                                | Queue                | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource   |
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml                  | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | QuickPay     |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml                 | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | MoneyGram    |
      | SSSMP1VUIO-1356-SARIEMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SARIE        |
      | SSSMP1VUIO-1332-SWIFTMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SWIFT        |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2767.xml                          | NUSUK.OUT.2          | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | NeoIndonesia |

#SCENARIO 7:
  Scenario Outline:  SNB 7: Workflow for Payment Operations (New > Under Investigation > Escalation Requested > Compliance Confirmation > Reject Requested > Rejected)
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
   #Execute COMPLIANCE REQUEST REJECT ACTION (Compliance Confirmation > Request Reject)
    And I select key action type: "Compliance Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
     # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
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
    Then I am logging out

    Examples:
      | XML SOAP File                                                | Queue                | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource   |
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml                  | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | QuickPay     |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml                 | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | MoneyGram    |
      | SSSMP1VUIO-1356-SARIEMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SARIE        |
      | SSSMP1VUIO-1332-SWIFTMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SWIFT        |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2767.xml                          | NUSUK.OUT.2          | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | NeoIndonesia |

     #SCENARIO 8
  Scenario Outline: SNB 8: Workflow for Payment Operations New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance Information Received) > Reject Requested > Rejected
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
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | <Alert Domain Investigator Group> | GROUP_ID            |
    And I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
     # Audit Log
    And I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    Then I assert that following from status: "New" is present on Alert Audit Log page
    Then I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
     #Execute REQUEST ESCALATION ACTION (Under Investigation > Escalation Requested)
    Then I select key action type: "Request Escalation"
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
    And I select key action type: "Compliance Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
     # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    And I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
   #Execute COMPLIANCE INFORMATION RECEIVED (Compliance Request Information > Compliance Confirmation (via Compliance Information Received))
    And I select key action type: "Compliance Information Received"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System User%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
     # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Information Received" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Compliance Request Reject
    And I select key action type: "Compliance Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    #Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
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
    Then I am logging out

    Examples:
      | XML SOAP File                                                | Queue                | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource   |
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml                  | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | QuickPay     |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml                 | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | MoneyGram    |
      | SSSMP1VUIO-1356-SARIEMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SARIE        |
      | SSSMP1VUIO-1332-SWIFTMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SWIFT        |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2767.xml                          | NUSUK.OUT.2          | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | NeoIndonesia |

    #SCENARIO 9:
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
    Then I assert that following action: "Compliance Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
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
    Then I am logging out

    Examples:
      | XML SOAP File                                                | Queue                | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource   |
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml                  | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | QuickPay     |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml                 | QPMG.OUT.1           | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | MoneyGram    |
      | SSSMP1VUIO-1356-SARIEMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SARIE        |
      | SSSMP1VUIO-1332-SWIFTMTMessageForPaymentOperationsDomain.xml | SNB.FROM.NETREVEAL.1 | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SWIFT        |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2767.xml                          | NUSUK.OUT.2          | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | NeoIndonesia |


  # =========================================================================
  # PS SCENARIOS — PreScreening only, messages sent via SOAP to RT2
  # =========================================================================

  #PS SCENARIO 1:
  Scenario Outline: PS SNB 1: Workflow for PreScreening via RT2 (New > Under Investigation > Reject Requested > Rejected)
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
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
    #Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                      | Queue    | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | PRESCREENING_AML_TESTDATA_SOAP.xml | PS.OUT.1 | AML          | AML Investigator Group          | AML Supervisor Group          | PreScreening |

  #PS SCENARIO 2:
  Scenario Outline: PS SNB 2: Workflow for PreScreening via RT2 (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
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
    And I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "Rejected"
#Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                      | Queue    | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | PRESCREENING_AML_TESTDATA_SOAP.xml | PS.OUT.1 | AML          | AML Investigator Group          | AML Supervisor Group          | PreScreening |

  #PS SCENARIO 3:
  Scenario Outline: PS SNB 3: Workflow for PreScreening via RT2 (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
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
  #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    And I see following values in dropdown field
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
     #Execute No Response (Information Requested > No Response)
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
     #Audit Log
    And I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following to status: "No Response" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
  #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
  # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "No Response" is present on Alert Audit Log page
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
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                      | Queue    | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | PRESCREENING_AML_TESTDATA_SOAP.xml | PS.OUT.1 | AML          | AML Investigator Group          | AML Supervisor Group          | PreScreening |

  #PS SCENARIO 4:
  Scenario Outline: PS SNB 4: Workflow for PreScreening via RT2 (New > Under Investigation > Reject Requested > Rejected)
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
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
    #Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                          | Queue    | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml | PS.OUT.1 | PreScreening | PreScreening Investigator Group | PreScreening Supervisor Group | PreScreening |

  #PS SCENARIO 5:
  Scenario Outline: PS SNB 5: Workflow for PreScreening via RT2 (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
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
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    #Audit Log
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
    Then I assert that Alert status is "Rejected"
    #Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                          | Queue    | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml | PS.OUT.1 | PreScreening | PreScreening Investigator Group | PreScreening Supervisor Group | PreScreening |

  #PS SCENARIO 6:
  Scenario Outline: PS SNB 6: Workflow for PreScreening via RT2 (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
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
     #Execute No Response (Information Requested > No Response)
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
     # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "No Response" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    #Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "No Response" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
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
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | XML SOAP File                          | Queue    | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml | PS.OUT.1 | PreScreening | PreScreening Investigator Group | PreScreening Supervisor Group | PreScreening |

  #PS SCENARIO 7:
  Scenario Outline: PS SNB 7: Workflow for PreScreening via RT2 (New > Under Investigation > Escalation Requested > Compliance Confirmation > Reject Requested > Rejected)
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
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
   #Execute COMPLIANCE REQUEST REJECT ACTION (Compliance Confirmation > Request Reject)
    And I select key action type: "Compliance Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
     # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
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
    Then I am logging out

    Examples:
      | XML SOAP File                          | Queue    | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml | PS.OUT.1 | PreScreening | PreScreening Investigator Group | PreScreening Supervisor Group | PreScreening |

  #PS SCENARIO 8:
  Scenario Outline: PS SNB 8: Workflow for PreScreening via RT2 (New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance Information Received) > Reject Requested > Rejected)
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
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
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | <Alert Domain Investigator Group> | GROUP_ID            |
    And I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
     # Audit Log
    And I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    Then I assert that following from status: "New" is present on Alert Audit Log page
    Then I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
     #Execute REQUEST ESCALATION ACTION (Under Investigation > Escalation Requested)
    Then I select key action type: "Request Escalation"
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
      #Execute COMPLIANCE REQUEST INFORMATION ACTION (Compliance Confirmation > Information Requested)
    And I select key action type: "Compliance Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
     # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    And I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
   #Execute COMPLIANCE INFORMATION RECEIVED (Information Requested > Compliance Confirmation)
    And I select key action type: "Compliance Information Received"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System User%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
     # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Information Received" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Compliance Request Reject
    And I select key action type: "Compliance Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    #Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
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
    Then I am logging out

    Examples:
      | XML SOAP File                          | Queue    | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml | PS.OUT.1 | PreScreening | PreScreening Investigator Group | PreScreening Supervisor Group | PreScreening |

  #PS SCENARIO 9:
  Scenario Outline: PS SNB 9: Workflow for PreScreening via RT2 (New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance No Response) > Reject Requested > Rejected)
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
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
       #Execute COMPLIANCE REQUEST INFORMATION ACTION (Compliance Confirmation > Information Requested)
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
    #Execute COMPLIANCE NO RESPONSE (Information Requested > Compliance Confirmation)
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
    Then I assert that following action: "Compliance Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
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
    Then I am logging out

    Examples:
      | XML SOAP File                          | Queue    | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group | dataSource   |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml | PS.OUT.1 | PreScreening | PreScreening Investigator Group | PreScreening Supervisor Group | PreScreening |

            #SCENARIO 10:
  Scenario Outline: SNB 10: Workflow for Alerts created via MQ (New > Under Investigation > Reject Requested > Rejected)
    When I prepare an unique WLM TF messages from SVN file "<SVN File>"
    And I send the prepared WLM TF messages for IMI CIB on queue "<MQ Send Queue>"
    And I save WLM TF responses for previously sent messages from queue "<MQ Response Queue>" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value                      |
      | Unique Message Reference | <Unique Message Reference> |
      | Data Source              | <dataSource>               |
      | Type/Sub-Type            | <Alert Domain>             |
    And I filter results by "Status" column with "New" value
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
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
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
    #Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | SVN File                                   | MQ Send Queue      | MQ Response Queue  | Unique Message Reference | dataSource | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group |
      | SSSMP1VUIO-1359-BankTradeNewToReleased.xml | BTS.TO.SSS.REQUEST | SSS.TO.BTS.INITIAL | BT#1359#1359%            | BankTrade  | AML          | AML Investigator Group          | AML Supervisor Group          |

    #SCENARIO 12:
  Scenario Outline:  SNB 11: Workflow for Alerts created via MQ (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
    When I prepare an unique WLM TF messages from SVN file "<SVN File>"
    And I send the prepared WLM TF messages for IMI CIB on queue "<MQ Send Queue>"
    And I save WLM TF responses for previously sent messages from queue "<MQ Response Queue>" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value                      |
      | Unique Message Reference | <Unique Message Reference> |
      | Data Source              | <dataSource>               |
      | Type/Sub-Type            | <Alert Domain>             |
    And I filter results by "Status" column with "New" value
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
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Information Received" is present on Alert Audit Log page
    Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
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
    #Audit Log
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | SVN File                                   | MQ Send Queue      | MQ Response Queue  | Unique Message Reference | dataSource | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group |
      | SSSMP1VUIO-1359-BankTradeNewToReleased.xml | BTS.TO.SSS.REQUEST | SSS.TO.BTS.INITIAL | BT#1359#1359%            | BankTrade  | SSU          | SSU Investigator Group          | SSU Supervisor Group          |

    #SCENARIO BT3:
  Scenario Outline:  SNB 12: Workflow for Alerts created via MQ (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)
    When I prepare an unique WLM TF messages from SVN file "<SVN File>"
    And I send the prepared WLM TF messages for IMI CIB on queue "<MQ Send Queue>"
    And I save WLM TF responses for previously sent messages from queue "<MQ Response Queue>" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value                      |
      | Unique Message Reference | <Unique Message Reference> |
      | Data Source              | <dataSource>               |
      | Type/Sub-Type            | <Alert Domain>             |
    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | <Alert Domain Investigator Group> | GROUP_ID            |
    When I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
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
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    #Execute No Response (Information Requested > No Response)
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    #Audit Log
    And I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following to status: "No Response" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "No Response" is present on Alert Audit Log page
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
    Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "<Alert Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | SVN File                                   | MQ Send Queue      | MQ Response Queue  | Unique Message Reference | dataSource | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group |
      | SSSMP1VUIO-1359-BankTradeNewToReleased.xml | BTS.TO.SSS.REQUEST | SSS.TO.BTS.INITIAL | BT#1359#1359%            | BankTrade  | Compliance   | Compliance Investigator Group   | Compliance Supervisor Group   |
