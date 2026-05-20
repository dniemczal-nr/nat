#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-941 -Dheadless=false


@snb_apps_93
@snb_apps_93_1.8.0
@snb_apps_93_2.04.0
@SSSMP1VUIO-941
@SSSMP1VUIO-2366
@snb_apps_93_002
@snb_apps_93_mqe2e

Feature: SSSMP1VUIO-941 SARIEMX pacs.001.001.02 Alert (status from New-to-Reject) / SSSMP1VUIO-2366 Add three MX fields to Alerts Search screen

    Background:
        Given I open NetReveal Environment

    Scenario: Prepare test message
        When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
            | SSSMP1VUIO-941_camt.029_testMessage_SOAP.xml |

    Scenario Outline: 1-Test Alert from Hit New to Rejected
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value                                                             |
            | Date From       | <today>                                                           |
            | Active/Inactive | Active                                                            |
            | Status          | New                                                               |
            | Data Source     | SarieMX                                                           |
            | Type/Sub-Type   | Payment Operations                                                |
            | Detection Check | other_field_values against Worldcheck Sanctions SARIE List (Name) |
        And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-941%" value
        Then I select the first not locked Wlm Alert on the All Alerts Page

    #Check the Parsed Field section
        And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
        Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT"
            | Expected Key                                 | Expected Value                   |
            | header_msg_id                                | SSSMP1VUIO-941-UNIQUE            |
            | instructing_reimbursement_agent_address_ctry | DE                               |
            | instructing_reimbursement_agent_bic11        | INSTGREIMB3                      |
            | instructing_reimbursement_agent_bic6         | INSTGR                           |
            | instructing_reimbursement_agent_bic8         | INSTGREI                         |
            | instructing_reimbursement_agent_iso2         | GR                               |
            | instructing_reimbursement_agent_name         | InstgReimb FININST               |
            | instructing_reimbursement_agent_name         | InstgReimb Branch                |
            | instructed_reimbursement_agent_address_ctry  | FR                               |
            | instructed_reimbursement_agent_bic11         | INSTDREIMB2                      |
            | instructed_reimbursement_agent_bic6          | INSTDR                           |
            | instructed_reimbursement_agent_bic8          | INSTDREI                         |
            | instructed_reimbursement_agent_iso2          | DR                               |
            | instructed_reimbursement_agent_name          | InstReimb FININST                |
            | instructed_reimbursement_agent_name          | InstReimb Branch                 |
            | transaction_reference                        | SSSMP1VUIO-941-INSTRID           |
            | endtoendid                                   | SSSMP1VUIO-941-E2E               |
            | ultimate_debtor_address_ctry                 | OM                               |
            | ultimate_debtor_bic11                        | ULTMDEBTAGT                      |
            | ultimate_debtor_bic6                         | ULTMDE                           |
            | ultimate_debtor_bic8                         | ULTMDEBT                         |
            | ultimate_debtor_iso2                         | DE                               |
            | ultimate_debtor_name                         | Ultimate Debtor Agent            |
            | ultimate_debtor_name                         | Ultimate Debtor Agent Branch     |
            | debtor_acc_name                              | Debtor Account Name              |
            | debtor_address_ctry                          | AE                               |
            | debtor_agent_acc_name                        | Debtor Agent Account Name        |
            | debtor_bic11                                 | DEBTAGT1XXX                      |
            | debtor_bic6                                  | DEBTAG                           |
            | debtor_bic8                                  | DEBTAGT1                         |
            | debtor_iso2                                  | AG                               |
            | debtor_name                                  | DebtAgt1 FININST                 |
            | debtor_name                                  | DebtAgt1 Branch                  |
            | creditor_acc_name                            | Creditor Account Name            |
            | creditor_address_ctry                        | SA                               |
            | creditor_bic11                               | CREDAGT1XXX                      |
            | creditor_bic6                                | CREDAG                           |
            | creditor_bic8                                | CREDAGT1                         |
            | creditor_iso2                                | AG                               |
            | creditor_name                                | CredAgt1 FININST                 |
            | creditor_name                                | CredAgt1 Branch                  |
            | creditor_name                                | Creditor Agent Account Name      |
            | ultimate_creditor_address_ctry               | QA                               |
            | ultimate_creditor_bic11                      | ULTMCREDAGT                      |
            | ultimate_creditor_bic6                       | ULTMCR                           |
            | ultimate_creditor_bic8                       | ULTMCRED                         |
            | ultimate_creditor_iso2                       | CR                               |
            | ultimate_creditor_name                       | Ultimate Creditor Agent          |
            | ultimate_creditor_name                       | Ultimate Creditor Agent Branch   |
            | 3rd_reimbursement_agent_address_ctry         | GB                               |
            | 3rd_reimbursement_agent_bic11                | BICREIMB1XX                      |
            | 3rd_reimbursement_agent_bic6                 | BICREI                           |
            | 3rd_reimbursement_agent_bic8                 | BICREIMB                         |
            | 3rd_reimbursement_agent_iso2                 | EI                               |
            | original_creditor_name                       | Orig Creditor Agent FinInst      |
            | original_creditor_name                       | Orig Creditor Agent Branch       |
            | original_creditor_name                       | Orig Creditor Agent Account Name |
            | original_debtor_acc_name                     | Orig Debtor Account Name         |
            | original_debtor_name                         | Orig Debtor Name                 |
            | original_debtor_name                         | Orig Debtor Contact Name         |
            | original_debtor_name                         | Orig Debtor Agent FinInst        |
            | original_debtor_name                         | Orig Debtor Agent Branch         |
            | interbank_settlement_amount                  | 1500.00                          |
            | interbank_settlement_date                    | 2026-05-18                       |
            | other_field_values                           | ORIGINAL-GRP-ID-123              |
            | other_field_values                           | SAR                              |
            | other_field_values                           | INSTRID123                       |
            | other_field_values                           | E2EID123                         |
            | other_field_values                           | UETR-456789                      |
            | other_field_values                           | ThrdRmbrAg1 FININST              |
            | other_field_values                           | NATIONAL LIBERATION ARMY         |
            | other_field_values                           | OTHERCREDAGT123                  |
            | other_field_values                           | Creditor Main Name               |
            | other_field_values                           | Creditor Contact Name            |
            | other_field_values                           | SA                               |
            | other_field_values                           | CREDANYBIC123                    |
            | other_field_values                           | CREDITORACC456                   |
            | other_field_values                           | OTHERDEBTAGT456                  |
            | other_field_values                           | Debtor Main Name                 |
            | other_field_values                           | Debtor Contact Name              |
            | other_field_values                           | AE                               |
            | other_field_values                           | DEBTANYBIC456                    |
            | other_field_values                           | DEBTORACC789                     |
            | other_field_values                           | Orig Debtor Agent Account Name   |
            | other_field_values                           | QA                               |
            | other_field_values                           | ULTCREDITORBIC001                |
            | other_field_values                           | UltimateCreditorName             |
            | other_field_values                           | UltCreditorContact               |
            | other_field_values                           | OM                               |
            | other_field_values                           | ULTDEBTORBIC005                  |
            | other_field_values                           | UltimateDebtorName               |
            | other_field_values                           | UltDebtorContact                 |
            | other_field_values                           | EUR                              |
            | other_field_values                           | 1000.00                          |
            | other_field_values                           | 2025-06-15                       |
            | other_field_values                           | Settle Account Name              |

    #Execute Assign action
        And I select key action type: "Assign"
        And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"

    #Request Escalation action
        And I select key action type: "Request Escalation"
        And I select value: "Require Compliance Investigation" from dropdown list with name: "REASON_CODE"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
        And I click button with label: "Search"
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        And I assert that Alert status is "Escalation Requested"

    #Compliance Confirmation action
        And I wait here for: "2" seconds
        And I select key action type: "Escalate to Compliance"
        And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
        And I click button with label: "Search"
        And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
        And I assert that Alert status is "Compliance Confirmation"

    #Compliance Request Reject action
        And I wait here for: "2" seconds
        And I select key action type: "Compliance Request Reject"
        And I select value: "Others" from dropdown list with name: "REASON_CODE"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
        And I click button with label: "Search"
        And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
        And I assert that Alert status is "Reject Requested"

    #Reject action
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
        And I wait for end of the processing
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
        And I wait for end of the processing
        And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
        And I save the response to file "testFiles/MxMessages/941secondResponse.xml.out"
        And I read the checks from the response file and confirm APPROVED for second <value> tags "testFiles/MxMessages/941secondResponse.xml.out"

        Examples:
            | users | Action | Comment          | AuditFromStatus  | AuditToStatus | Reason | Domain     |
            | admin | Reject | Autotest Comment | Reject Requested | Rejected      | Others | Compliance |

    Scenario Outline: 2-SNB Attributes in Matching Alerts test on Group Work All Alerts
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field                      | value                  |
            | Alert ID                   | W%                     |
            | Transaction Message ID     | SSSMP1VUIO-941-UNIQUE  |
            | Transaction End to End ID  | SSSMP1VUIO-941-E2E     |
            | Transaction Instruction ID | SSSMP1VUIO-941-INSTRID |

    #SNB Attributes in Matching Alerts section CHECK
        And I see value: "SSSMP1VUIO-941-UNIQUE" in column: "Transaction Message ID" in row: "1" in section name: "Matching Alerts"
        And I see value: "SSSMP1VUIO-941-E2E" in column: "Transaction End to End ID" in row: "1" in section name: "Matching Alerts"
        And I see value: "SSSMP1VUIO-941-INSTRID" in column: "Transaction Instruction ID" in row: "1" in section name: "Matching Alerts"
        And I wait for end of the processing

        Examples:
            | users |
            | admin |