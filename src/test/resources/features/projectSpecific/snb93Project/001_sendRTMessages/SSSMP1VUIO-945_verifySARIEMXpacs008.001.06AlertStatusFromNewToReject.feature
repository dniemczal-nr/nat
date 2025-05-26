 #clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-945 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

 @Background
 @snb_apps_93
 @snb_apps_93_1.2.0
 @SSSMP1VUIO-945

 Feature: SSSMP1VUIO-945 SARIEMX pacs.008.001.06 Alert (status from New-to-Reject)

   Background:
     Given I open NetReveal Environment

   Scenario: A test to check if RT messages sent from file are properly processed to generate alerts
     When I prepare a raw WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-945_pacs.008_testMessage.xml"
     And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
     And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
     And I save the response to file "testFiles/MxMessages/sanity/messages/mxMessage.xml.out"
     And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/mxMessage.xml.out"



   Scenario Outline: Test Alert from Hit New to Rejected
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field           | value      |
       | Date From       | <today>    |
       | Active/Inactive | Active     |
       | Status          | New        |
       | Data Source     | SarieMX    |
       | Detection Check | 3rd_reimbursement_agent_account against AML Monitoring List - SARIE (Account Number) |
     Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
     And I select key action type: "Assign"
     And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
     And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
     And I add and save comment on the Reason and Comment page
     And I assert that Alert status is "Under Investigation"
  #Execute Request Reject action
     And I select key action type: "Request Reject"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I add and save comment on the Reason and Comment page staying on the current Alert
     And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
     And I click button with label: "Search"
     And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
     And I assert that Alert status is "Reject Requested"
     #Execute Reject action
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
     And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
     And I click radio button with label: "Stay on this alert"
     And I click button with label: "Save"
     And I wait here for: "5" seconds
     And I click button with label: "Confirm"
     And I assert that Alert status is "Rejected"
       #Audit log verification
     And I navigate to "Audit Log" tab on TF Alert Details Page
     Then I assert that following action: "<Action>" is present on Alert Audit Log page
     Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
     Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
     Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
     Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
     Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
      #Check second response after alert is Rejected
     And I wait here for: "5" seconds
     And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.2"
     And I save the response to file "testFiles/MxMessages/sanity/messages/secondResponse.xml.out"
     And I read the checks from the response file and confirm APPROVED for second <value> tags "testFiles/MxMessages/secondResponse.xml.out"
     Examples:
       | users | Action | Comment          | AuditFromStatus     | AuditToStatus    | Reason | Domain  |
       | admin | Reject | Autotest Comment | Reject Requested    | Rejected         | Others | AML     |

