#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2907 -Dheadless=false


@snb_apps_93
@snb_apps_93_2.05.0
@SSSMP1VUIO-2907
@snb_apps_93_005

Feature: SSSMP1VUIO-2907 Test final actions Reject + Release for PS message (PRE_SCREENING_SEQ sequence)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test to check if RT messages sent from file are properly processed to generate alerts
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |

    When I clear the message queue "<2nd Response Queue>"
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Active/Inactive | Active             |
      | Status          | New                |
      | Date From       | 01/05/2009         |
      | Message ID      | remembered         |
      | Type/Sub-Type   | <1st Alert Domain> |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I clear the message queue "<2nd Response Queue>"
   #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "<1st Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Alert Details Page
   #MAKING Request Reject ON ALERT
    And I select key action type: "Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "<1st Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "<1st Alert Domain Supervisor Group>" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    #Execute Reject action
    And I clear the message queue "<2nd Response Queue>"
    And I select key action type: "<1st Action>"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    And I confirm there is no second response on queue "<2nd Response Queue>"
    And I save all WLM TF responses on queue "<2nd Response Queue>"
    And I save all responses to file "<Output Path No Response>"
    And I confirm there is no second response for remembered unique message id in file "<Output Path No Response>"
     #Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<1st Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Rejected" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<1st Alert Domain>" is present on Alert Audit Log page
     #Check Transaction status did not change
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Open" in the "Response" column
    Then I am logging out


    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Active/Inactive | Active             |
      | Status          | New                |
      | Date From       | 01/05/2009         |
      | Message ID      | remembered         |
      | Type/Sub-Type   | <2nd Alert Domain> |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I clear the message queue "<2nd Response Queue>"
   #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "<2nd Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      #Execute Request Release action
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "<2nd Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "<2nd Alert Domain Supervisor Group>" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
      #Execute Release action
    And I select key action type: "<2nd Action>"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
     #Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<2nd Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "Release Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Released" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<2nd Alert Domain>" is present on Alert Audit Log page
     #Check Transaction status updated to Failed
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Failed" in the "Response" column
      #Check second response after alert is Released
    And I save all WLM TF responses on queue "<2nd Response Queue>"
    And I save all responses to file "testFiles/MxMessages/PRESCREEENINGINMessage.xml.out"
    And I confirm there is no second response on queue "<2nd Response Queue>"
    #Then I read the checks from the response file and confirm APPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/2907secondResponse.xml.out"
    Then I am logging out

    Examples:
      | 1st Action | 2nd Action | Comment          | Reason | 1st Alert Domain | 1st Alert Domain Investigator Group | 1st Alert Domain Supervisor Group | 2nd Alert Domain | 2nd Alert Domain Investigator Group | 2nd Alert Domain Supervisor Group | XML SOAP File                     | 2nd Response Queue | Output Path No Response                             |
      | Reject     | Release    | Autotest Comment | Others | AML              | AML Investigator Group              | AML Supervisor Group              | SSU              | SSU Investigator Group              | SSU Supervisor Group              | 2907_PRESCREENING_2Alerts_RT2.xml | PS.OUT.1           | testFiles/MxMessages/PRESCREEENINGINMessage.xml.out |

