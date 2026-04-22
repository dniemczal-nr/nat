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
    And I filter results by "Type/Sub-Type" column with "<Alert Domain>" value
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
    And I filter results by "Type/Sub-Type" column with "<Alert Domain>" value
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
    And I filter results by "Type/Sub-Type" column with "<Alert Domain>" value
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
    Examples:
      | SVN File                                   | MQ Send Queue      | MQ Response Queue  | Unique Message Reference | dataSource | Alert Domain | Alert Domain Investigator Group | Alert Domain Supervisor Group |
      | SSSMP1VUIO-1359-BankTradeNewToReleased.xml | BTS.TO.SSS.REQUEST | SSS.TO.BTS.INITIAL | BT#1359#1359%            | BankTrade  | Compliance   | Compliance Investigator Group   | Compliance Supervisor Group   |
