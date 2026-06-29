#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1406 -Dheadless=false
 #clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1406 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080


@snb_apps_93
@snb_apps_93_2.02.0
@SSSMP1VUIO-1406
#@snb_apps_93_005 - disabled as it has been refactored to e2eRejectReleaseWorkflowAction.feature
@afterfixtest

Feature: SSSMP1VUIO-1406 Test final actions Reject + Release for transactions with multiple alerts

    Background:
        Given I open NetReveal Environment

    Scenario: A test to check if RT messages sent from file are properly processed to generate alerts
        When I prepare an unique WLM TF message from SVN file "SSSMP1VUIO-1406_testMessage.xml"
        And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
        And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
        And I save all responses to file "testFiles/MxMessages/sanity/messages/1406mxMessage.xml.out"
        And I read the checks from the response file and confirm HIT for unique message Id in file "testFiles/MxMessages/sanity/messages/1406mxMessage.xml.out"
        And I remember the transaction ID associated with unique message ID from the response file "testFiles/MxMessages/sanity/messages/1406mxMessage.xml.out"

    Scenario Outline: Move First Alert To Rejected And Check No Second Response Is Sent
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->Transaction Worklist"
    #Check Transaction is present in Active Transactions and open it
        And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactionstab"
        And I search for the remembered transaction ID in the Message Id field
        And I open first Active Transaction on Transaction Worklist Page
        And I open Alert number "1" on Transaction Worklist Page
    #Execute Assign action
        And I select key action type: "Assign"
        And I select value: "SSU Investigator Group" from dropdown list with name: "GROUP_ID"
        And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
     #Execute Request Reject action
        And I select key action type: "Request Reject"
        And I select value: "Others" from dropdown list with name: "REASON_CODE"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I select value: "SSU Supervisor Group" from dropdown list with name: "GROUP_ID"
        And I click button with label: "Search"
        And I search and select for "%System%" user in "SSU Supervisor Group" group on the Search EIM User Page
        And I assert that Alert status is "Reject Requested"
    #Execute Reject action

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
     #Check Transaction status did not change
        And I am on Main Menu
        And I open menu item: "Group Work->Transaction Worklist"
        And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
        And I search for the remembered transaction ID in the Message Id field
        And I should see "Open" in the "Response" column
     #Check no second response after alert is Released
        And I save the WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
        And I save all responses to file "testFiles/MxMessages/1406noSecondResponse.xml.out"
        Then I confirm there is no second response for remembered unique message id in file "testFiles/MxMessages/1406noSecondResponse.xml.out"
        Then I am logging out
        Examples:
            | users | Action | Comment          | AuditFromStatus  | AuditToStatus | Reason | Domain |
            | admin | Reject | Autotest Comment | Reject Requested | Rejected      | Others | SSU    |


    Scenario Outline: Move Second Alert To Released Status, Check Transaction Updated And Check Second Response Sent
        When I log into NetReveal as "<users>"
        And I clear the message queue "SNB.FROM.NETREVEAL.1"
        And I am on Main Menu
        And I open menu item: "Group Work->Transaction Worklist"
        And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
        And I search for the remembered transaction ID in the Message Id field
        And I open first Active Transaction on Transaction Worklist Page
        And I open Alert number "2" on Transaction Worklist Page
    #Execute Assign action
        And I select key action type: "Assign"
        And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
        And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
    #Execute Request Release action
        And I select key action type: "Request Release"
        And I select value: "Others" from dropdown list with name: "REASON_CODE"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
        And I click button with label: "Search"
        And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
        And I assert that Alert status is "Release Requested"
      #Execute Release action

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
     #Audit log verification
        And I navigate to "Audit Log" tab on TF Alert Details Page
        Then I assert that following action: "<Action>" is present on Alert Audit Log page
        Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
        Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
        Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
        Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
        Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
     #Check Transaction status updated to Failed
        And I am on Main Menu
        And I open menu item: "Group Work->Transaction Worklist"
        And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
        And I search for the remembered transaction ID in the Message Id field
        And I should see "Failed" in the "Response" column
     #Check transaction deleted from Active Transactions
        And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactionstab"
        And I search for the remembered transaction ID in the Message Id field
        And I wait here for: "3" seconds
        And I assert that I can see any element with the following texts
            | No records found |
#Check second response after alert is Rejected
        And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
        And I save all responses to file "testFiles/MxMessages/1406secondResponse.xml.out"
        Then I read the checks from the response file and confirm APPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/1406secondResponse.xml.out"
        Then I am logging out


        Examples:
            | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain |
            | admin | Release | Autotest Comment | Release Requested | Released      | Others | AML    |

