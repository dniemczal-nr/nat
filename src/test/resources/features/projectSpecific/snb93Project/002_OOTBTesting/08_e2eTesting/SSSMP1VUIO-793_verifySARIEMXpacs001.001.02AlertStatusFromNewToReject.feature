#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_10 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@snb_apps_93
@snb_apps_93_1.8.0
@SSSMP1VUIO-793
@snb_apps_93_002

Feature: SSSMP1VUIO-793 SARIEMX pacs.001.001.02 Alert (status from New-to-Reject)

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-793_head.001_testMessage.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/sanity/messages/mxMessage.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/mxMessage.xml.out"

  Scenario Outline: Test Alert from Hit New to Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                      |
      | Date From       | <today>                                                    |
      | Active/Inactive | Active                                                     |
      | Status          | New                                                        |
      | Data Source     | SarieMX                                                    |
      | Type/Sub-Type   | Payment Operations                                         |
      | Detection Check | app_header_other_field_values against Internal Keyword list (SNB Keywords) |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-793%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT"
      | Expected Key                   | Expected Value                                                                               |
      | header_msg_id                  | SSSMP1VUIO-793-MSG001                                                                        |
      | debtor_name                    | null                                                                                        |
      | creditor_name                  | null                                                                                        |
      | app_header_other_field_values   | head.001.001.02                                                                             |
      | app_header_other_field_values   | 2025-05-12T15:46:00Z                                                                        |
      | app_header_other_field_values   | IKSrKeywordYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY |
      | message_creation_date_time      | 2025-05-12T15:46:00Z                                                                        |
      | number_of_transactions          | 1                                                                                           |
      | receiver_bic11                  | NCBKSAJEXXX                                                                                 |
      | receiver_bic6                   | NCBKSA                                                                                      |
      | receiver_bic8                   | NCBKSAJE                                                                                    |
      | receiver_iso2                   | SA                                                                                          |
      | sender_bic11                    | RJHISARIXXX                                                                                 |
      | sender_bic6                     | RJHISA                                                                                      |
      | sender_bic8                     | RJHISARI                                                                                    |
      | sender_iso2                     | SA                                                                                          |

    #Execute Assign action

    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"

     # Request Escalation action

    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Request Escalation"
    And I select value: "Require Compliance Investigation" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"

    # Compliance Confirmation action

    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"

    # Compliance Request Reject action

    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"

    # Reject action

    And I hove over Key Actions button
    And I wait here for: "2" seconds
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
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/793secondResponse.xml.out"
    And I read the checks from the response file and confirm APPROVED for second <value> tags "testFiles/MxMessages/793secondResponse.xml.out"

    Examples:
      | users | Action | Comment          | AuditFromStatus  | AuditToStatus | Reason | Domain     |
      | admin | Reject | Autotest Comment | Reject Requested | Rejected      | Others | Compliance |