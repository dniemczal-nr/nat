#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-924 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-924
@snb_apps_93_1.3.0
#@snb_apps_93_005 - disabled as transition is covered by NewToRejected.feature (SNB 6) and email wizard by EmailWizard.feature

Feature: SSSMP1VUIO-924-Test Customized Workflow Action Request Reject from No Response

  Background:
    Given I open NetReveal Environment

  Scenario Outline:  Test Customized Workflow Action Request Reject from No Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #Execute ASSIGN ACTION
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    #Execute REQUEST INFORMATION ACTION
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    #Execute No Response action
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    #Execute Request Reject action
    And I select key action type: "Request Reject"
    And I see following values in dropdown field
    | VALUE                                    | DROPDOWN FIELD NAME |
    | As per RM request                        | REASON_CODE         |
    | As per beneficiary request               | REASON_CODE         |
    | As per remitter request                  | REASON_CODE         |
    | Due to internal policy                   | REASON_CODE         |
    | Incomplete beneficiary information       | REASON_CODE         |
    | Incomplete documents received            | REASON_CODE         |
    | Incomplete inquiry answers received      | REASON_CODE         |
    | Incomplete remitter information          | REASON_CODE         |
    | Incorrect beneficiary information        | REASON_CODE         |
    | Incorrect documents received             | REASON_CODE         |
    | Incorrect remitter information           | REASON_CODE         |
    | No Response                              | REASON_CODE         |
    | Others                                   | REASON_CODE         |
    | Regulatory Requirements Non Compliance   | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
    #Check audit log
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    Then I assert that following reason: "Others" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain>" is present on Alert Audit Log page
    Then I am logging out



    Examples:
      | users | Action | AuditFromStatus      | AuditToStatus         | Domain             | TypeSubType        |
      | admin | Assign | No Response          | Reject Requested      | Payment Operations | Payment Operations |

