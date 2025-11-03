#mvn clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1561 -Dheadless=false

@Background
@snb_apps_93
@snb_apps_93_2.01.0
@SSSMP1VUIO-1561
@snb_apps_93_002


Feature: SSSMP1VUIO-1561 verify SWIFT MT for MT1 series

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message for MessageType_103 Alert
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-1561_MessageType_103_SOAP.xml |

  Scenario Outline: SSSMP1VUIO-1561 MessageType_103 Alert (status from New-to-Reject)
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | <today>            |
      | Active/Inactive | Active             |
      | Status          | New                |
      | Data Source     | SWIFT              |
      | Type/Sub-Type   | Payment Operations |
      | Message ID      | remembered         |

#    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-1561_103%" value

    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_v46tab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_v46"
      | Expected Key     | Expected Value                       |
      | 20               | Val_20                               |
      | 21               | Val_21                               |
      | 23               | Val_23                               |
      | 25               | /Val_25                              |
      | 25_acc           | Val_25                               |
      | 31               | 240617                               |
      | 32_amount        | 12345.67                             |
      | 32_currency      | USD                                  |
      | 33_amount        | 9500.50                              |
      | 33_currency      | EUR                                  |
      | 34_amount        | 9500.50                              |
      | 34_currency      | GBP                                  |
      | 41_bic           | IBCBSASS                             |
      | 41_bic11         | IBCBSASSSSS                          |
      | 41_iso2          | SA                                   |
      | 41_na            | Val_41_na                            |
      | 42_bic           | IBCBGBAA                             |
      | 42_bic11         | IBCBGBAAAAA                          |
      | 42_iso2          | GB                                   |
      | 42_na            | Val_42_na                            |
      | 44_iso2          | IB                                   |
      | 44_text          | Val_44_text                          |
      | 45_text          | Val_45_text                          |
      | 46_text          | Val_45_text                          |
      | 47_text          | Val_47_text                          |
      | 50_acc           | Val_50_acc                           |
      | 50_bic           | IBCBUSBB                             |
      | 50_bic11         | IBCBUSBBBBB                          |
      | 50_iso2          | US                                   |
      | 50_na            | Val_50_na                            |
      | 51_bic           | IBCBECCC                             |
      | 51_bic11         | IBCBECCCCCC                          |
      | 51_iso2          | EC                                   |
      | 51_na            | Val_51_na                            |
      | 52_bic           | IBCBAGTT                             |
      | 52_bic11         | IBCBAGTTTTT                          |
      | 52_iso2          | AG                                   |
      | 52_na            | Val_52_na                            |
      | 54_bic           | IBCBCADD                             |
      | 54_bic11         | IBCBCADDDDD                          |
      | 54_iso2          | CA                                   |
      | 54_na            | Val_54_na                            |
      | 55_na            | Val_55_na                            |
      | 56_bic           | IBCBKYEE                             |
      | 56_bic11         | IBCBKYEEEEE                          |
      | 56_iso2          | KY                                   |
      | 56_na            | Val_56_na                            |
      | 57_acc           | Val_57_acc                           |
      | 57_bic           | IBCBHNFF                             |
      | 57_bic11         | IBCBHNFFFFF                          |
      | 57_iso2          | HN                                   |
      | 57_na            | noise Val_57_na                      |
      | 58_bic           | IBCBIDGG                             |
      | 58_bic11         | IBCBIDGGGGG                          |
      | 58_iso2          | ID                                   |
      | 58_na            | noise Val_58_na                      |
      | 59_acc           | Val_59_acc                           |
      | 59_bic           | IBCBAQUU                             |
      | 59_bic11         | IBCBAQUUUUU                          |
      | 59_iso2          | AQ                                   |
      | 59_na            | noise Val_59_na                       |
      | 59_na_l1         | noise Val_59_na                      |
      | 70               | Val_70                               |
      | 70               | Val_70                               |
      | 70_text          | Val_70                               |
      | 70_text          | Val_70                               |
      | 72               | Val_72                               |
      | 72_text          | Val_72                               |
      | 73               | Val_73                               |
      | 73_text          | Val_73                               |
      | 74_text          | Val_74_text                          |
      | 75_text          | Val_75_text                          |
      | 76_text          | Val_76_text                          |
      | 77_text          | Val_77_text                          |
      | 78_text          | Val_78_text                          |
      | 79_text          | Val_79_text                          |
      | 82_na            | Val_82_na                            |
      | 83_text          | Val_83_text                          |
      | 86_na            | Val_86_na                            |
      | 87_bic           | IBCBIEII                             |
      | 87_bic11         | IBCBIEIIIII                          |
      | 87_iso2          | IE                                   |
      | 95_iso2          | CH                                   |
      | 95_qualifier     | OWND                                 |
      | 95_qualifier     | DEAG                                 |
      | 95_text          | CUST/JOHNDOE                         |
      | agent_bic        | BNLIITR1                             |
      | banking_priority | NYNN                                 |
      | direction        | I                                    |
      | message_priority | N                                    |
      | mti              | 103                                  |
      | organisation     | Default                              |
      | receiverbic      | BNLIITR1                             |
      | receiverbic_iso2 | IT                                   |
      | senderbic        | AIBKIT20                             |
      | senderbic_iso2   | IT                                   |
      | sla_id           | 011                                  |
      | uetr             | abcdefghijabcdefghijabcdefghij123456 |
      | value_date       | 2024/06/15                           |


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

    And I clear the message queue "SNB.FROM.NETREVEAL.1"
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


  Scenario: Prepare test message for MessageType_199 Alert
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-1561_MessageType_199_SOAP.xml |

  Scenario Outline: SSSMP1VUIO-1561 MessageType_199 Alert (status from New-to-Release)
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | <today>            |
      | Active/Inactive | Active             |
      | Status          | New                |
      | Data Source     | SWIFT              |
      | Type/Sub-Type   | Payment Operations |
      | Message ID      | remembered         |

#    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-1561_199%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_v46tab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_v46"
      | Expected Key     | Expected Value                       |
      | 20               | Val_20                               |
      | 21               | Val_21                               |
      | 23               | Val_23                               |
      | 25               | /Val_25                              |
      | 25_acc           | Val_25                               |
      | 31               | 240617                               |
      | 32_amount        | 12345.67                             |
      | 32_currency      | USD                                  |
      | 33_amount        | 9500.50                              |
      | 33_currency      | EUR                                  |
      | 34_amount        | 9500.50                              |
      | 34_currency      | GBP                                  |
      | 41_bic           | IBCBSAVV                             |
      | 41_bic11         | IBCBSAVVVVV                          |
      | 41_iso2          | SA                                   |
      | 41_na            | Val_41_na                            |
      | 42_bic           | IBCBGBJJ                             |
      | 42_bic11         | IBCBGBJJJJJ                          |
      | 42_iso2          | GB                                   |
      | 42_na            | Val_42_na                            |
      | 44_iso2          | IB                                   |
      | 44_text          | Val_44_text                          |
      | 45_text          | Val_45_text                          |
      | 46_text          | Val_45_text                          |
      | 47_text          | Val_47_text                          |
      | 50_acc           | Val_50_acc                           |
      | 50_bic           | IBCBUSKK                             |
      | 50_bic11         | IBCBUSKKKKK                          |
      | 50_iso2          | US                                   |
      | 50_na            | Val_50_na                            |
      | 51_bic           | IBCBECLL                             |
      | 51_bic11         | IBCBECLLLLL                          |
      | 51_iso2          | EC                                   |
      | 51_na            | Val_51_na                            |
      | 52_bic           | IBCBAGWW                             |
      | 52_bic11         | IBCBAGWWWWW                          |
      | 52_iso2          | AG                                   |
      | 52_na            | Val_52_na                            |
      | 54_bic           | IBCBCAMM                             |
      | 54_bic11         | IBCBCAMMMMM                          |
      | 54_iso2          | CA                                   |
      | 54_na            | Val_54_na                            |
      | 55_na            | Val_55_na                            |
      | 56_bic           | IBCBKYNN                             |
      | 56_bic11         | IBCBKYNNNNN                          |
      | 56_iso2          | KY                                   |
      | 56_na            | Val_56_na                            |
      | 57_acc           | Val_57_acc                           |
      | 57_bic           | IBCBHNOO                             |
      | 57_bic11         | IBCBHNOOOOO                          |
      | 57_iso2          | HN                                   |
      | 57_na            | noise Val_57_na                      |
      | 58_bic           | IBCBIDPP                             |
      | 58_bic11         | IBCBIDPPPPP                          |
      | 58_iso2          | ID                                   |
      | 58_na            | noise Val_58_na                      |
      | 59_acc           | Val_59_acc                           |
      | 59_bic           | IBCBAQQQ                             |
      | 59_bic11         | IBCBAQQQQQQ                          |
      | 59_iso2          | AQ                                   |
      | 59_na            | noise Val_59_na                      |
      | 59_na_l1         | noise Val_59_na                      |
      | 70               | Val_70                               |
      | 70               | Val_70                               |
      | 70_text          | Val_70                               |
      | 70_text          | Val_70                               |
      | 72               | Val_72                               |
      | 72_text          | Val_72                               |
      | 73               | Val_73                               |
      | 73_text          | Val_73                               |
      | 74_text          | Val_74_text                          |
      | 75_text          | Val_75_text                          |
      | 76_text          | Val_76_text                          |
      | 77_text          | Val_77_text                          |
      | 78_text          | Val_78_text                          |
      | 79_text          | Val_79_text                          |
      | 82_na            | Val_82_na                            |
      | 83_text          | Val_83_text                          |
      | 86_na            | Val_86_na                            |
      | 87_bic           | IBCBIERR                             |
      | 87_bic11         | IBCBIERRRRR                          |
      | 87_iso2          | IE                                   |
      | 95_iso2          | CH                                   |
      | 95_qualifier     | OWND                                 |
      | 95_qualifier     | DEAG                                 |
      | 95_text          | CUST/JOHNDOE                         |
      | agent_bic        | BNLIITR1                             |
      | banking_priority | NYNN                                 |
      | direction        | I                                    |
      | message_priority | N                                    |
      | mti              | 199                                  |
      | organisation     | Default                              |
      | receiverbic      | BNLIITR1                             |
      | receiverbic_iso2 | IT                                   |
      | senderbic        | AIBKIT20                             |
      | senderbic_iso2   | IT                                   |
      | sla_id           | 011                                  |
      | uetr             | abcdefghijabcdefghijabcdefghij123456 |
      | value_date       | 2024/06/15                           |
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
    And I wait here for: "5" seconds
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

    And I wait here for: "5" seconds
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/794secondResponse.xml.out"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "testFiles/MxMessages/794secondResponse.xml.out"

    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain     |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | Compliance |