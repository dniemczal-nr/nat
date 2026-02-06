
#mvn clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1561 -Dheadless=false

@Background

#  TEST DISABLED TILL TICKET WILL BE DONE

#@snb_apps_93
#@snb_apps_93_2.01.0
#@SSSMP1VUIO-1567
#@snb_apps_93_002
#@snb_apps_93_mqe2e


Feature: SSSMP1VUIO-1567 MessageType_799 Alert (status from New-to-Release)

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-1567_MessageType_799_SOAP.xml|

  Scenario Outline: Test Alert from Hit New to Released
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                             |
      | Date From       | <today>                                                           |
      | Active/Inactive | Active                                                            |
      | Status          | New                                                               |
      | Data Source     | SWIFT                                                             |
      | Type/Sub-Type   | Payment Operations                                                |

    #Dummy field changes ->

    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-1567_799%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_v46tab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_v46"
      | Expected Key      | Expected Value                                           |
      | 20                | Test799                                                  |
      | 21                | Test799                                                  |
      | 23                | DUMMY_01                                                 |
      | 25                | /DUMMY_02                                                |
      | 25_acc            | DUMMY_03                                                 |
      | 31                | 240617                                                   |
      | 32_amount         | 12345.67                                                 |
      | 32_currency       | USD                                                      |
      | 33_amount         | 9500.50                                                  |
      | 33_currency       | EUR                                                      |
      | 34_amount         | 9500.50                                                  |
      | 34_currency       | EUR                                                      |
      | 41_bic            | IBCBSAHH                                                 |
      | 41_bic11          | IBCBSAHHHHH                                              |
      | 41_iso2           | SA                                                       |
      | 41_na             | DUMMY_04                                                 |
      | 42_bic            | IBCBSAXX                                                 |
      | 42_bic11          | IBCBSAXXXXX                                              |
      | 42_iso2           | SA                                                       |
      | 42_na             | DUMMY_05                                                 |
      | 44_iso2           | IB                                                       |
      | 44_text           | DUMMY_06                                                 |
      | 45_text           | DUMMY_07                                                 |
      | 46_text           | DUMMY_08                                                 |
      | 47_text           | DUMMY_09                                                 |
      | 50_acc            | DUMMY_10                                                 |
      | 50_bic            | IBCBSAXX                                                 |
      | 50_bic11          | IBCBSAXXXXX                                              |
      | 50_iso2           | SA                                                       |
      | 50_na             | DUMMY_11                                                 |
      | 51_bic            | IBCBSAXX                                                 |
      | 51_bic11          | IBCBSAXXXXX                                              |
      | 51_iso2           | SA                                                       |
      | 51_na             | DUMMY_12                                                 |
      | 52_bic            | IBCBSAHH                                                 |
      | 52_bic11          | IBCBSAHHHHH                                              |
      | 52_iso2           | SA                                                       |
      | 52_na             | DUMMY_13                                                 |
      | 54_bic            | IBCBSAXX                                                 |
      | 54_bic11          | IBCBSAXXXXX                                              |
      | 54_iso2           | SA                                                       |
      | 54_na             | DUMMY_14                                                 |
      | 55_na             | DUMMY_15                                                 |
      | 56_bic            | IBCBSAXX                                                 |
      | 56_bic11          | IBCBSAXXXXX                                              |
      | 56_iso2           | SA                                                       |
      | 56_na             | DUMMY_16                                                 |
      | 57_acc            | DUMMY_17                                                 |
      | 57_bic            | IBCBSAXX                                                 |
      | 57_bic11          | IBCBSAXXXXX                                              |
      | 57_iso2           | SA                                                       |
      | 57_na             | noise DUMMY_18                                           |
      | 58_bic            | IBCBSAXX                                                 |
      | 58_bic11          | IBCBSAXXXXX                                              |
      | 58_iso2           | SA                                                       |
      | 58_na             | noise DUMMY_19                                           |
      | 59_acc            | DUMMY_20                                                 |
      | 59_bic            | IBCBSAXX                                                 |
      | 59_bic11          | IBCBSAXXXXX                                              |
      | 59_iso2           | SA                                                       |
      | 59_na             | noise DUMMY_21                                           |
      | 59_na_l1          | noise DUMMY_22                                           |
      | 70                | DUMMY_23                                                 |
      | 70                | DUMMY_24                                                 |
      | 70_text           | DUMMY_25                                                 |
      | 70_text           | DUMMY_26                                                 |
      | 72                | DUMMY_27                                                 |
      | 72_text           | DUMMY_28                                                 |
      | 73                | DUMMY_29                                                 |
      | 73_text           | DUMMY_30                                                 |
      | 74_text           | DUMMY_31                                                 |
      | 75_text           | DUMMY_32                                                 |
      | 76_text           | DUMMY_33                                                 |
      | 77_text           | DUMMY_34                                                 |
      | 78_text           | DUMMY_35                                                 |
      | 79_text           | DUMMY_36                                                 |
      | 82_na             | DUMMY_37                                                 |
      | 83_text           | DUMMY_38                                                 |
      | 86_na             | DUMMY_39                                                 |
      | 87_bic            | IBCBSAXX                                                 |
      | 87_bic11          | IBCBSAXXXXX                                              |
      | 87_iso2           | SA                                                       |
      | 95_iso2           | CH                                                       |
      | 95_qualifier      | OWND                                                     |
      | 95_qualifier      | DEAG                                                     |
      | 95_text           | CUST/JOHNDOE                                             |
      | agent_bic         | BNLIITR1                                                 |
      | banking_priority  | NYNN                                                     |
      | direction         | I                                                        |
      | message_priority  | N                                                        |
      | mti               | 799                                                      |
      | organisation      | Default                                                  |
      | receiverbic       | BNLIITR1                                                 |
      | receiverbic_iso2  | IT                                                       |
      | senderbic         | AIBKIT20                                                 |
      | senderbic_iso2    | IT                                                       |
      | sla_id            | 011                                                      |
      | uetr              | abcdefghijabcdefghijabcdefghij123456                     |
      | value_date	      | 2024/06/15                                               |
    # Assignment action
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

    # Escalate to Compliance action

    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"

    # Compliance Request Release action

    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"

    # Release action

    And I hove over Key Actions button
    And I wait here for: "2" seconds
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
    And I wait for end of the processing
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"

    # Audit log verification

    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page

    # Check second response after alert is Released

    And I wait for end of the processing
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/794secondResponse.xml.out"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "testFiles/MxMessages/794secondResponse.xml.out"

    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain     |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | Compliance |