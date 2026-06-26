#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2108_2109_2766 -Dheadless=false



@SSSMP1VUIO-2108_2109_2766
@snb_apps_93
@snb_apps_93_2.03.0
#@snb_apps_93_005 - disabled as it will be covered by NewToRejected.feature

  #SNB 1: Workflow for AML/SSU/Compliance MoneyGram & QuickPay & NeoIndonesia (New > Under Investigation > Reject Requested > Rejected)
  #SNB 2: Workflow for AML/SSU/Compliance MoneyGram & QuickPay & NeoIndonesia (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
  #SNB 3: Workflow for AML/SSU/Compliance MoneyGram & QuickPay & NeoIndonesia (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)
  #SNB 4: Workflow for Payment Operations MoneyGram & QuickPay & NeoIndonesia (New > Under Investigation > Reject Requested > Rejected)
  #SNB 5: Workflow for Payment Operations MoneyGram & QuickPay & NeoIndonesia (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
  #SNB 6: Workflow for Payment Operations MoneyGram & QuickPay & NeoIndonesia (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)
  #SNB 7: Workflow for Payment Operations MoneyGram & QuickPay & NeoIndonesia (New > Under Investigation > Escalation Requested > Compliance Confirmation > Reject Requested > Rejected)
  #SNB 8: Workflow for Payment Operations MoneyGram & QuickPay & NeoIndonesia (New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance Information Received) > Reject Requested > Rejected)
  #SNB 9: Workflow for Payment Operations MoneyGram & QuickPay & NeoIndonesia (New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance No Response) > Reject Requested > Rejected)

@DomainSanity
Feature: SSSMP1VUIO-2108_2109_2766 Testing - Workflow - MoneyGram & QuickPay & NeoIndonesia New to Rejected status

  Background:
    Given I open NetReveal Environment
#     there are already alerts in the correct domains

  Scenario: 1-Prepare test message
    When I send messages via SOAP API from files and return with "HIT"
      | QUICKPAY_AML_TESTDATA_SOAP_1357_1358.xml  |
      | MONEYGRAM_AML_TESTDATA_SOAP_1357_1358.xml |
      | NUSUK_AML_TESTDATA_SOAP_2766.xml          |

  Scenario Outline: SNB 1: Workflow for AML/SSU/Compliance New > Under Investigation > Reject Requested > Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value          |
      | Alert ID                 | %W%            |
      | Unique Message Reference | QPMG#1357#1358 |
      | Data Source              | <dataSource>   |
      | Type/Sub-Type            | AML            |
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
   #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | AML Investigator Group        | GROUP_ID            |
    When I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
   #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "AML Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
   #Execute Reject
    And I select key action type: "Reject"
    And I enter value: "<comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
   #And I wait here for: "1" seconds
    And I click button with label: "Confirm"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Rejected"
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "<name>" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I go to audit log on WLM alert
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
    Then I clear the message queue "QPMG.OUT.2"
    Then I clear the message queue "NUSUK.OUT.2"
    Then I am logging out
    Examples:
      | users     | username | comment              | name            | dataSource     |
      | admin     | %System% | Test SSSMP1VUIO-2108 | System User     |  QuickPay      |
      | admin     | %System% | Test SSSMP1VUIO-2109 | System User     |  MoneyGram     |
      | admin     | %System% | Test SSSMP1VUIO-2766 | System User     |  NeoIndonesia  |

  Scenario: 2-Prepare test message
    When I send messages via SOAP API from files and return with "HIT"
      | QUICKPAY_AML_TESTDATA_SOAP_1357_1358.xml  |
      | MONEYGRAM_AML_TESTDATA_SOAP_1357_1358.xml |
      | NUSUK_AML_TESTDATA_SOAP_2766.xml          |

  Scenario Outline: SNB 2: Workflow for AML/SSU/Compliance New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value          |
      | Alert ID                 | %W%            |
      | Unique Message Reference | QPMG#1357#1358 |
      | Data Source              | <dataSource>   |
      | Type/Sub-Type            | AML            |
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
  #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | AML Investigator Group                | GROUP_ID            |
    When I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
  #Execute Request Information
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                                         | DROPDOWN FIELD NAME |
      | Query Team Group                              | GROUP_ID            |
      | Payment Operations, AML, SSU Query Team Group | GROUP_ID            |
    And I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
  #Execute Information Received
    And I select key action type: "Information Received"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | AML Investigator Group                | GROUP_ID            |
    And I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Information Received" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
  #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "AML Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
  #Execute Reject
    And I select key action type: "Reject"
    And I enter value: "<comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
  #And I wait here for: "1" seconds
    And I click button with label: "Confirm"
    Then I assert that Alert status is "Rejected"
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "<name>" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I go to audit log on WLM alert
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
    Then I clear the message queue "QPMG.OUT.2"
    Then I clear the message queue "NUSUK.OUT.2"
    Then I am logging out
    Examples:
      | users     | username | comment              | name            | dataSource    |
      | admin     | %System% | Test SSSMP1VUIO-2108 | System User     |  QuickPay     |
      | admin     | %System% | Test SSSMP1VUIO-2109 | System User     |  MoneyGram    |
      | admin     | %System% | Test SSSMP1VUIO-2766 | System User     |  NeoIndonesia |

  Scenario: 3-Prepare test message
    When I send messages via SOAP API from files and return with "HIT"
      | QUICKPAY_AML_TESTDATA_SOAP_1357_1358.xml  |
      | MONEYGRAM_AML_TESTDATA_SOAP_1357_1358.xml |
      | NUSUK_AML_TESTDATA_SOAP_2766.xml          |

  Scenario Outline: SNB 3: Workflow for AML/SSU/Compliance New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value          |
      | Alert ID                 | %W%            |
      | Unique Message Reference | QPMG#1357#1358 |
      | Data Source              | <dataSource>   |
      | Type/Sub-Type            | AML            |
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
  #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | AML Investigator Group                | GROUP_ID            |
    And I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
  #Execute Request Information
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see only following values in dropdown field
      | VALUE                                         | DROPDOWN FIELD NAME |
      | Query Team Group                              | GROUP_ID            |
      | Payment Operations, AML, SSU Query Team Group | GROUP_ID            |
    When I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
  #Execute No Response
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | AML Investigator Group                | GROUP_ID            |
    When I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    When I go to audit log on WLM alert
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "No Response" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
  #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "AML Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "No Response" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
  #Execute Reject
    And I select key action type: "Reject"
    And I enter value: "<comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
  #And I wait here for: "1" seconds
    And I click button with label: "Confirm"
    Then I assert that Alert status is "Rejected"
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "<name>" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I go to audit log on WLM alert
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
    Then I clear the message queue "QPMG.OUT.2"
    Then I clear the message queue "NUSUK.OUT.2"
    Then I am logging out
    Examples:
      | users     | username | comment              | name            | dataSource     |
      | admin     | %System% | Test SSSMP1VUIO-2108 | System User     |  QuickPay      |
      | admin     | %System% | Test SSSMP1VUIO-2109 | System User     |  MoneyGram     |
      | admin     | %System% | Test SSSMP1VUIO-2766 | System User     |  NeoIndonesia  |

  Scenario: 4-Prepare test message
    When I send messages via SOAP API from files and return with "HIT"
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml  |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2766.xml          |

  Scenario Outline: SNB 4: Workflow for Payment Operations New > Under Investigation > Reject Requested > Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value          |
      | Alert ID                 | %W%            |
      | Unique Message Reference | QPMG#1357#1358 |
      | Data Source              | <dataSource>   |
      | Type/Sub-Type            | Payment Operations |
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I assert that Alert status is "Reject Requested"
    And I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Reject
    And I select key action type: "Reject"
    And I enter value: "<comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    #And I wait here for: "1" seconds
    And I click button with label: "Confirm"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Rejected"
    And I navigate to "Alert Details" tab on TF Alert Details Page
    And I see value: "<name>" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I go to audit log on WLM alert
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    Then I clear the message queue "QPMG.OUT.2"
    Then I clear the message queue "NUSUK.OUT.2"
    Then I am logging out
    Examples:
      | users     | username | comment              | name            | dataSource     |
      | admin     | %System% | Test SSSMP1VUIO-2108 | System User     |  QuickPay      |
      | admin     | %System% | Test SSSMP1VUIO-2109 | System User     |  MoneyGram     |
      | admin     | %System% | Test SSSMP1VUIO-2766 | System User     |  NeoIndonesia  |

  Scenario: 5-Prepare test message
    When I send messages via SOAP API from files and return with "HIT"
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml  |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2766.xml          |

  Scenario Outline: SNB 5: Workflow for Payment Operations New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value          |
      | Alert ID                 | %W%            |
      | Unique Message Reference | QPMG#1357#1358 |
      | Data Source              | <dataSource>   |
      | Type/Sub-Type            | Payment Operations |
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Request Information
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see only following values in dropdown field
      | VALUE                                         | DROPDOWN FIELD NAME |
      | Query Team Group                              | GROUP_ID            |
      | Payment Operations, AML, SSU Query Team Group | GROUP_ID            |
    When I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Information Received
    And I select key action type: "Information Received"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Information Received" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Reject
    And I select key action type: "Reject"
    And I enter value: "<comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    #And I wait here for: "1" seconds
    And I click button with label: "Confirm"
    Then I assert that Alert status is "Rejected"
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "<name>" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I go to audit log on WLM alert
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    Then I clear the message queue "QPMG.OUT.2"
    Then I clear the message queue "NUSUK.OUT.2"
    Then I am logging out
    Examples:
      | users     | username | comment              | name            | dataSource     |
      | admin     | %System% | Test SSSMP1VUIO-2108 | System User     |  QuickPay      |
      | admin     | %System% | Test SSSMP1VUIO-2109 | System User     |  MoneyGram     |
      | admin     | %System% | Test SSSMP1VUIO-2766 | System User     |  NeoIndonesia  |

  Scenario: 6-Prepare test message
    When I send messages via SOAP API from files and return with "HIT"
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml  |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2766.xml          |

  Scenario Outline: SNB 6: Workflow for Payment Operations New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value          |
      | Alert ID                 | %W%            |
      | Unique Message Reference | QPMG#1357#1358 |
      | Data Source              | <dataSource>   |
      | Type/Sub-Type            | Payment Operations |
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Request Information
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see only following values in dropdown field
      | VALUE                                         | DROPDOWN FIELD NAME |
      | Query Team Group                              | GROUP_ID            |
      | Payment Operations, AML, SSU Query Team Group | GROUP_ID            |
    When I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute No Response
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    When I go to audit log on WLM alert
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "No Response" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Request Reject
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "No Response" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Reject
    And I select key action type: "Reject"
    And I enter value: "<comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    #And I wait here for: "1" seconds
    And I click button with label: "Confirm"
    Then I assert that Alert status is "Rejected"
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "<name>" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I go to audit log on WLM alert
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    Then I clear the message queue "QPMG.OUT.2"
    Then I clear the message queue "NUSUK.OUT.2"
    Then I am logging out
    Examples:
      | users     | username | comment              | name            | dataSource     |
      | admin     | %System% | Test SSSMP1VUIO-2108 | System User     |  QuickPay      |
      | admin     | %System% | Test SSSMP1VUIO-2109 | System User     |  MoneyGram     |
      | admin     | %System% | Test SSSMP1VUIO-2766 | System User     |  NeoIndonesia  |

  Scenario: 7-Prepare test message
    When I send messages via SOAP API from files and return with "HIT"
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml  |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2766.xml          |

  Scenario Outline: SNB 7: Workflow for Payment Operations New > Under Investigation > Escalation Requested > Compliance Confirmation > Compliance Reject Requested > Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value          |
      | Alert ID                 | %W%            |
      | Unique Message Reference | QPMG#1357#1358 |
      | Data Source              | <dataSource>   |
      | Type/Sub-Type            | Payment Operations |
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Request Escalation
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see only following values in dropdown field
      | VALUE                               | DROPDOWN FIELD NAME |
      | Payment Operations Supervisor Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Escalation Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Escalation" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Escalate to Compliance
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Compliance Investigator Group         | GROUP_ID            |
    When I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Escalate to Compliance" is present on Alert Audit Log page
    And I assert that following from status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Compliance Request Reject
    And I select key action type: "Compliance Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Compliance Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Reject
    And I select key action type: "Reject"
    And I enter value: "<comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    #And I wait here for: "1" seconds
    And I click button with label: "Confirm"
    Then I assert that Alert status is "Rejected"
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "<name>" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I go to audit log on WLM alert
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    Then I clear the message queue "QPMG.OUT.2"
    Then I clear the message queue "NUSUK.OUT.2"
    Then I am logging out
    Examples:
      | users     | username | comment              | name            | dataSource     |
      | admin     | %System% | Test SSSMP1VUIO-2108 | System User     |  QuickPay      |
      | admin     | %System% | Test SSSMP1VUIO-2109 | System User     |  MoneyGram     |
      | admin     | %System% | Test SSSMP1VUIO-2766 | System User     |  NeoIndonesia  |

  Scenario: 8-Prepare test message
    When I send messages via SOAP API from files and return with "HIT"
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml  |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2766.xml          |

  Scenario Outline: SNB 8: Workflow for Payment Operations New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance Information Received) > Reject Requested > Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value          |
      | Alert ID                 | %W%            |
      | Unique Message Reference | QPMG#1357#1358 |
      | Data Source              | <dataSource>   |
      | Type/Sub-Type            | Payment Operations |
    And I filter results by "Status" column with "New" value
    When I select the first not locked Wlm Alert on the All Alerts Page
    #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Request Escalation
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see only following values in dropdown field
      | VALUE                               | DROPDOWN FIELD NAME |
      | Payment Operations Supervisor Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Escalation Requested"
    Then I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Escalation" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Escalate to Compliance
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Compliance Investigator Group         | GROUP_ID            |
    When I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Escalate to Compliance" is present on Alert Audit Log page
    And I assert that following from status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Compliance Request Information
    And I select key action type: "Compliance Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see only following values in dropdown field
      | VALUE                                         | DROPDOWN FIELD NAME |
      | Query Team Group                              | GROUP_ID            |
      | Payment Operations, AML, SSU Query Team Group | GROUP_ID            |
    When I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
    Then I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Information Received
    And I select key action type: "Compliance Information Received"
    And I add and save comment on the Reason and Comment page
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Compliance Investigator Group         | GROUP_ID            |
    When I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Information Received" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Compliance Request Reject
    And I select key action type: "Compliance Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Compliance Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Reject
    And I select key action type: "Reject"
    And I enter value: "<comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    #And I wait here for: "1" seconds
    And I click button with label: "Confirm"
    Then I assert that Alert status is "Rejected"
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "<name>" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I go to audit log on WLM alert
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    Then I clear the message queue "QPMG.OUT.2"
    Then I clear the message queue "NUSUK.OUT.2"
    Then I am logging out
    Examples:
      | users     | username | comment              | name            | dataSource     |
      | admin     | %System% | Test SSSMP1VUIO-2108 | System User     |  QuickPay      |
      | admin     | %System% | Test SSSMP1VUIO-2109 | System User     |  MoneyGram     |
      | admin     | %System% | Test SSSMP1VUIO-2766 | System User     |  NeoIndonesia  |

  Scenario: 9-Prepare test message
    When I send messages via SOAP API from files and return with "HIT"
      | QUICKPAY_PAYOPS_TESTDATA_SOAP_1357_1358.xml  |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP_1357_1358.xml |
      | NUSUK_PAYOPS_TESTDATA_SOAP_2766.xml          |

  Scenario Outline: SNB 9: Workflow for Payment Operations New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested >  Compliance Confirmation (via Compliance No Response) > Reject Requested > Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value          |
      | Alert ID                 | %W%            |
      | Unique Message Reference | QPMG#1357#1358 |
      | Data Source              | <dataSource>   |
      | Type/Sub-Type            | Payment Operations |
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Assigning the alert New -> Under Investigation
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Request Escalation
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see only following values in dropdown field
      | VALUE                               | DROPDOWN FIELD NAME |
      | Payment Operations Supervisor Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Escalation Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Request Escalation" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Escalate to Compliance
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Compliance Investigator Group         | GROUP_ID            |
    When I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Escalate to Compliance" is present on Alert Audit Log page
    And I assert that following from status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Compliance Request Information
    And I select key action type: "Compliance Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I see only following values in dropdown field
      | VALUE                                         | DROPDOWN FIELD NAME |
      | Query Team Group                              | GROUP_ID            |
      | Payment Operations, AML, SSU Query Team Group | GROUP_ID            |
    When I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute No Response
    And I select key action type: "Compliance No Response"
    And I add and save comment on the Reason and Comment page
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Compliance Investigator Group         | GROUP_ID            |
    When I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
    When I go to audit log on WLM alert
    Then I assert that following action: "Compliance No Response" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Compliance Request Reject
    And I select key action type: "Compliance Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I go to audit log on WLM alert
    Then I assert that following action: "Compliance Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Reject
    And I select key action type: "Reject"
    And I enter value: "<comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    #And I wait here for: "1" seconds
    And I click button with label: "Confirm"
    Then I assert that Alert status is "Rejected"
    When I navigate to "Alert Details" tab on TF Alert Details Page
    Then I see value: "<name>" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
    When I go to audit log on WLM alert
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    Then I clear the message queue "QPMG.OUT.2"
    Then I clear the message queue "NUSUK.OUT.2"
    Then I am logging out
    Examples:
      | users     | username | comment              | name            | dataSource     |
      | admin     | %System% | Test SSSMP1VUIO-2108 | System User     |  QuickPay      |
      | admin     | %System% | Test SSSMP1VUIO-2109 | System User     |  MoneyGram     |
      | admin     | %System% | Test SSSMP1VUIO-2766 | System User     |  NeoIndonesia  |