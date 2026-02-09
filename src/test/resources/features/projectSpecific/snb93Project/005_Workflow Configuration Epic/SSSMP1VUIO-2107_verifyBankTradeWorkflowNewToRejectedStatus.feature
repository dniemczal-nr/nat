#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-2107 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080 -Dapplication.environment=snb_dev93


@Background
@SSSMP1VUIO-2107
@snb_apps_93
@snb_apps_93_2.02.0
@snb_apps_93_005

   #SNB 1: Workflow for AML BankTrade(New > Under Investigation > Reject Requested > Rejected)
  #SNB 2: Workflow for SSU BankTrade (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
  #SNB 3: Workflow for Compliance BankTrade (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)

Feature: SSSMP1VUIO-2107 - Testing - Workflow - BankTrade New to Rejected status

  Background:
    Given I open NetReveal Environment

  Scenario: Sending a data message using MQ, and checking the WLM response for SSSMP1VUIO-1359-BankTradeNewToReleased.xml (Reused)
    When I prepare an unique WLM TF messages from SVN file "SSSMP1VUIO-1359-BankTradeNewToReleased.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BTS.TO.SSS.REQUEST"
    And I wait here for: "1" seconds
    And I save WLM TF responses for previously sent messages from queue "SSS.TO.BTS.INITIAL" to file "testFiles/MxMessages/sanity/messages/SSSMP1VUIO-1359-BankTradeNewToReleased.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/SSSMP1VUIO-1359-BankTradeNewToReleased.xml.out"

      #SCENARIO 1
  Scenario Outline:  SNB 1: Workflow for AML BankTrade (New > Under Investigation > Reject Requested > Rejected)
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Alert ID                 | %W%           |
      | Unique Message Reference | BT#1359#1359% |
      | Data Source              | <dataSource>  |
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
    #Execute Request Reject
    When I hove over Key Actions button
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "AML Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
    #Execute Reject
    And I hove over Key Actions button
    And I select key action type: "Reject"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
    And I assert that Alert is Assigned by the "System User"
    And I assert that Alert is Rejected by the "System User"
    #Audit
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
    Examples:
      | users | username | dataSource |
      | admin | %System% | BankTrade  |

      #SCENARIO 2:
  Scenario Outline:  SNB 2: Workflow for SSU BankTrade (New > Under Investigation > Information Requested > Under Investigation > Reject Requested > Rejected)
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Alert ID                 | %W%           |
      | Unique Message Reference | BT#1359#1359% |
      | Data Source              | <dataSource>  |
    And I filter results by "Type/Sub-Type" column with "SSU" value
    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | SSU Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "SSU Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "SSU" is present on Alert Audit Log page
      #Execute REQUEST INFORMATION ACTION (Under Investigation > Information Requested)
    When I hove over Key Actions button
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "SSU" is present on Alert Audit Log page
      #Execute INFORMATION RECEIVED (Information Requested > Under Investigation)
    When I hove over Key Actions button
    And I select key action type: "Information Received"
    And I search and select for "<username>" user in "SSU Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Information Received" is present on Alert Audit Log page
    Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "SSU" is present on Alert Audit Log page
    #Execute REQUEST Reject ACTION (Under Investigation > Request Reject)
    When I hove over Key Actions button
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "SSU Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "SSU" is present on Alert Audit Log page
      #Execute Reject ACTION (Reject Requested > Reject)
    And I hove over Key Actions button
    And I select key action type: "Reject"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
    And I assert that Alert is Assigned by the "System User"
    And I assert that Alert is Rejected by the "System User"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Rejected" is present on Alert Audit Log page
    And I assert that following domain: "SSU" is present on Alert Audit Log page
    Examples:
      | users | username | dataSource |
      | admin | %System% | BankTrade  |

    #SCENARIO 3:
  Scenario Outline:  SNB 3: Workflow for Compliance BankTrade (New > Under Investigation > Information Requested > No Response > Reject Requested > Rejected)
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Alert ID                 | %W%           |
      | Unique Message Reference | BT#1359#1359% |
      | Data Source              | <dataSource>  |
    And I filter results by "Type/Sub-Type" column with "Compliance" value
    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | Compliance Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
      #Execute REQUEST INFORMATION ACTION (Under Investigation > Information Requested)
    When I hove over Key Actions button
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
      #Execute No Response (Information Requested > No Response)
    When I hove over Key Actions button
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
      #Audit Log
    And I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following to status: "No Response" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute REQUEST Reject ACTION (No Response > Request Reject)
    When I hove over Key Actions button
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    And I assert that following from status: "No Response" is present on Alert Audit Log page
    And I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
      #Execute Reject ACTION (Reject Requested > Reject)
    And I hove over Key Actions button
    And I select key action type: "Reject"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
    And I assert that Alert is Assigned by the "System User"
    And I assert that Alert is Rejected by the "System User"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Reject" is present on Alert Audit Log page
    And I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    And I assert that following to status: "Reject" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    Examples:
      | users | username | dataSource |
      | admin | %System% | BankTrade  |