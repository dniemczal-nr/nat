#mvn clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1561 -Dheadless=false

@Background
@snb_apps_93
@snb_apps_93_2.01.0
@SSSMP1VUIO-1561
@snb_apps_93_002
@snb_apps_93_mqe2e



Feature: SSSMP1VUIO-1561 MessageType_103 Alert (status from New-to-Reject)

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-1561_MessageType_103_SOAP.xml|

  Scenario Outline: Test Alert from Hit New to Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                          |
      | Date From       | <today>                                                        |
      | Active/Inactive | Active                                                         |
      | Status          | New                                                            |
      | Data Source     | SWIFT                                                          |
      | Type/Sub-Type   | Payment Operations                                             |

    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-1561_103%" value

    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_v46tab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_v46"
      | Name              | Value                                                    |
      | 20                | Test103                                                  |
      | 21                | Test103                                                  |
      | 23                | DUMMY                                                    |
      | 25                | /DUMMY                                                   |
      | 25_acc            | DUMMY                                                    |
      | 31                | 240617                                                   |
      | 32_amount         | 12345.67                                                 |
      | 32_currency       | USD                                                      |
      | 33_amount         | 9500.50                                                  |
      | 33_currency	      | EUR                                                      |
      | 34_amount         | 9500.50                                                  |
      | 34_currency       |	EUR                                                      |
      | 41_bic            | IBCBSAHH                                                 |
      | 41_bic11          | IBCBSAHHHHH                                              |
      | 41_iso2           | SA                                                       |
      | 41_na             | DUMMY                                                    |
      | 42_bic            | IBCBSAXX                                                 |
      | 42_bic11          | IBCBSAXXXXX                                              |
      | 42_iso2           | SA                                                       |
      | 42_na             | DUMMY                                                    |
      | 44_iso2           | IB                                                       |
      | 44_text           | DUMMY                                                    |
      | 45_text           | DUMMY                                                    |
      | 46_text           | DUMMY                                                    |
      | 47_text           | DUMMY                                                    |
      | 50_acc            | DUMMY                                                    |
      | 50_bic            | IBCBSAXX                                                 |
      | 50_bic11          | IBCBSAXXXXX                                              |
      | 50_iso2           | SA                                                       |
      | 50_na             | DUMMY                                                    |
      | 51_bic            | IBCBSAXX                                                 |
      | 51_bic11          | IBCBSAXXXXX                                              |
      | 51_iso2           | SA                                                       |
      | 51_na             | DUMMY                                                    |
      | 52_bic            | IBCBSAHH                                                 |
      | 52_bic11          | IBCBSAHHHHH                                              |
      | 52_iso2           | SA                                                       |
      | 52_na             | DUMMY                                                    |
      | 54_bic            | IBCBSAXX                                                 |
      | 54_bic11          | IBCBSAXXXXX                                              |
      | 54_iso2           | SA                                                       |
      | 54_na             | DUMMY                                                    |
      | 55_na             |	DUMMY                                                    |
      | 56_bic            | IBCBSAXX                                                 |
      | 56_bic11          | IBCBSAXXXXX                                              |
      | 56_iso2           | SA                                                       |
      | 56_na             | DUMMY                                                    |
      | 57_acc            | DUMMY                                                    |
      | 57_bic            | IBCBSAXX                                                 |
      | 57_bic11          | IBCBSAXXXXX                                              |
      | 57_iso2           | SA                                                       |
      | 57_na             | noise DUMMY                                              |
      | 58_bic            | IBCBSAXX                                                 |
      | 58_bic11          | IBCBSAXXXXX                                              |
      | 58_iso2           | SA                                                       |
      | 58_na             | noise DUMMY                                              |
      | 59_acc            | DUMMY                                                    |
      | 59_bic            | IBCBSAXX                                                 |
      | 59_bic11          | IBCBSAXXXXX                                              |
      | 59_iso2           | SA                                                       |
      | 59_na             | noise DUMMY                                              |
      | 59_na_l1          | noise DUMMY                                              |
      | 70                | DUMMY                                                    |
      | 70                | DUMMY                                                    |
      | 70_text           | DUMMY                                                    |
      | 70_text           | DUMMY                                                    |
      | 72                | DUMMY                                                    |
      | 72_text           | DUMMY                                                    |
      | 73                | DUMMY                                                    |
      | 73_text           | DUMMY                                                    |
      | 74_text           | DUMMY                                                    |
      | 75_text           | DUMMY                                                    |
      | 76_text           | DUMMY                                                    |
      | 77_text           | DUMMY                                                    |
      | 78_text           | DUMMY                                                    |
      | 79_text           | DUMMY                                                    |
      | 82_na             |	DUMMY                                                    |
      | 83_text           |	DUMMY                                                    |
      | 86_na             |	DUMMY                                                    |
      | 87_bic            | IBCBSAXX                                                 |
      | 87_bic11          | IBCBSAXXXXX                                              |
      | 87_iso2           | SA                                                       |
      | 95_iso2           | CH                                                       |
      | 95_qualifier      | OWND                                                     |
      | 95_qualifier      | DEAG                                                     |
      | 95_text           | CUST/JOHNDOE                                             |
      | account           | DUMMY                                                    |
      | agent_bic         | BNLIITR1                                                 |
      | banking_priority  | NYNN                                                     |
      | client_bic        | IBCBSAXX                                                 |
      | direction         | I                                                        |
      | fp_account        | DUMMY                                                    |
      | fp_bic            | AIBKIT20                                                 |
      | message_priority  | N                                                        |
      | mti               | 103                                                      |
      | organisation      | Default                                                  |
      | receiverbic       | BNLIITR1                                                 |
      | receiverbic_iso2  | IT                                                       |
      | senderbic         | AIBKIT20                                                 |
      | senderbic_iso2    | IT                                                       |
      | service_id        | TGT                                                      |
      | sla_id            | 011                                                      |
      | sp_account        | DUMMY                                                    |
      | sp_bic            | BNLIITR1                                                 |
      | uetr              | abcdefghijabcdefghijabcdefghij123456                     |
      | value_date	      | 2024/06/15                                               |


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
    And I save the response to file "testFiles/MxMessages/795secondResponse.xml.out"
    And I read the checks from the response file and confirm APPROVED for second <value> tags "testFiles/MxMessages/795secondResponse.xml.out"

    Examples:
      | users | Action | Comment          | AuditFromStatus  | AuditToStatus | Reason | Domain     |
      | admin | Reject | Autotest Comment | Reject Requested | Rejected      | Others | Compliance |