#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-940 -Dheadless=false


@snb_apps_93
@snb_apps_93_2.0.0
@snb_apps_93_2.04.0
@SSSMP1VUIO-940
@SSSMP1VUIO-2366
@snb_apps_93_002
@snb_apps_93_mqe2e

Feature: SSSMP1VUIO-940 SARIEMX pacs.004.001.06 Alert (status from New-to-Release) / SSSMP1VUIO-2366 Add three MX fields to Alerts Search screen

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-940_pacs.004_testMessage_SOAP.xml |

  Scenario Outline: 1-Test Alert from Hit New to Released
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                                      |
      | Date From       | <today>                                                                    |
      | Active/Inactive | Active                                                                     |
      | Status          | New                                                                        |
      | Data Source     | SarieMX                                                                    |
      | Detection Check | 3rd_reimbursement_agent_account against SNB Internal list (Account Number) |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-940%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT"
      | Expected Key                                 | Expected Value                     |
      | header_msg_id                                | SSSMP1VUIO-940-UNIQUE              |
      | instructing_reimbursement_agent_acc_currency | SAR                                |
      | instructing_reimbursement_agent_account      | SAINSTG1234                        |
      | instructing_reimbursement_agent_account      | INSTG-PRXY-001                     |
      | instructing_reimbursement_agent_address_ctry | SA                                 |
      | instructing_reimbursement_agent_bic11        | SARBINSTGXX                        |
      | instructing_reimbursement_agent_bic6         | SARBIN                             |
      | instructing_reimbursement_agent_bic8         | SARBINST                           |
      | instructing_reimbursement_agent_iso2         | IN                                 |
      | instructing_reimbursement_agent_name         | Saudi Instg Agent                  |
      | instructing_reimbursement_agent_name         | InstgRmbrsmntAgt Branch            |
      | instructing_reimbursement_agent_name         | Instg Rmb Account                  |
      | instructed_reimbursement_agent_acc_currency  | SAR                                |
      | instructed_reimbursement_agent_account       | SAINSTD1234                        |
      | instructed_reimbursement_agent_account       | INSTD-PRXY-001                     |
      | instructed_reimbursement_agent_address_ctry  | SA                                 |
      | instructed_reimbursement_agent_bic11         | SARBINSTDXX                        |
      | instructed_reimbursement_agent_bic6          | SARBIN                             |
      | instructed_reimbursement_agent_bic8          | SARBINST                           |
      | instructed_reimbursement_agent_iso2          | IN                                 |
      | instructed_reimbursement_agent_name          | Saudi Instd Agent                  |
      | instructed_reimbursement_agent_name          | InstdRmbrsmntAgt Branch            |
      | instructed_reimbursement_agent_name          | Instd Rmb Account                  |
      | transaction_reference                        | SSSMP1VUIO-940-INSTRID             |
      | endtoendid                                   | SSSMP1VUIO-940-E2E                 |
      | interbank_settlement_amount                  | 1500.00                            |
      | interbank_settlement_currency                | SAR                                |
      | interbank_settlement_date                    | 2026-05-18                         |
      | instructing_agent_address_ctry               | SA                                 |
      | instructing_agent_bic11                      | SARBAINSTGX                        |
      | instructing_agent_bic6                       | SARBAI                             |
      | instructing_agent_bic8                       | SARBAINS                           |
      | instructing_agent_iso2                       | AI                                 |
      | instructing_agent_name                       | Saudi Instg Agent                  |
      | instructing_agent_name                       | Instg Branch                       |
      | instructing_agent_name                       | TxInf Instg Branch                 |
      | instructed_agent_address_ctry                | SA                                 |
      | instructed_agent_bic11                       | SARBAINSTDX                        |
      | instructed_agent_bic6                        | SARBAI                             |
      | instructed_agent_bic8                        | SARBAINS                           |
      | instructed_agent_iso2                        | AI                                 |
      | instructed_agent_name                        | Saudi Instd Agent                  |
      | instructed_agent_name                        | Instd Branch                       |
      | instructed_agent_name                        | TxInf Instd Branch                 |
      | debtor_acc_currency                          | SAR                                |
      | debtor_acc_name                              | Debtor Account                     |
      | debtor_acc_name                              | DbtrAgt Account                    |
      | debtor_account                               | SADEBTACC123                       |
      | debtor_account                               | SADEBTPROXY                        |
      | debtor_account                               | DBTRAGT-ACCTID                     |
      | debtor_account                               | DBTRAGT-PRXY                       |
      | debtor_address_ctry                          | AG                                 |
      | debtor_bic11                                 | DBTRAGT-BIC                        |
      | debtor_bic6                                  | DBTRAG                             |
      | debtor_bic8                                  | DBTRAGT-                           |
      | debtor_iso2                                  | AG                                 |
      | debtor_name                                  | DbtrAgt FinInst                    |
      | debtor_name                                  | DbtrAgt Branch                     |
      | creditor_acc_currency                        | SAR                                |
      | creditor_acc_currency                        | GBP                                |
      | creditor_acc_name                            | Creditor Account                   |
      | creditor_acc_name                            | CdtrAgt Account                    |
      | creditor_account                             | SACREDACC123                       |
      | creditor_account                             | SACREDPROXY                        |
      | creditor_account                             | CDTRAGT-ACCTID                     |
      | creditor_account                             | CDTRAGT-PRXY                       |
      | creditor_account                             | GBCRDTACCT123                      |
      | creditor_account                             | GBCRDTPROXY                        |
      | creditor_address_ctry                        | AG                                 |
      | creditor_address_ctry                        | GB                                 |
      | creditor_bic11                               | CDTRAGT-BIC                        |
      | creditor_bic11                               | GBCRDTBICXX                        |
      | creditor_bic11                               | GBCRDTAGT-B                        |
      | creditor_bic6                                | CDTRAG                             |
      | creditor_bic6                                | GBCRDT                             |
      | creditor_bic8                                | CDTRAGT-                           |
      | creditor_bic8                                | GBCRDTBI                           |
      | creditor_bic8                                | GBCRDTAG                           |
      | creditor_ctryofres                           | GB                                 |
      | creditor_iso2                                | AG                                 |
      | creditor_iso2                                | DT                                 |
      | creditor_name                                | CdtrAgt FinInst                    |
      | creditor_name                                | CdtrAgt Branch                     |
      | creditor_name                                | Creditor Company                   |
      | creditor_name                                | Creditor Agent FinInst             |
      | creditor_name                                | Creditor Agent Branch              |
      | 3rd_reimbursement_agent_acc_currency         | SAR                                |
      | 3rd_reimbursement_agent_acc_name             | Third Reimbursement Account        |
      | 3rd_reimbursement_agent_account              | SNBIAcc333333333333333333333333333 |
      | 3rd_reimbursement_agent_account              | SA-PROXY-001                       |
      | 3rd_reimbursement_agent_address_ctry         | SA                                 |
      | 3rd_reimbursement_agent_bic11                | SARBSARIXXX                        |
      | 3rd_reimbursement_agent_bic6                 | SARBSA                             |
      | 3rd_reimbursement_agent_bic8                 | SARBSARI                           |
      | 3rd_reimbursement_agent_iso2                 | SA                                 |
      | 3rd_reimbursement_agent_name                 | Saudi Reimbursement Agent          |
      | 3rd_reimbursement_agent_name                 | Riyadh Branch                      |
      | other_field_values                           | 2025-06-25T06:59:00                |
      | other_field_values                           | 1                                  |
      | other_field_values                           | CLRG                               |
      | other_field_values                           | SSSMP1VUIO-940-RETURN              |
      | other_field_values                           | SSSMP1VUIO-940-TXID                |
      | other_field_values                           | SAR                                |
      | other_field_values                           | 10000.00                           |
      | other_field_values                           | 0.00                               |
      | other_field_values                           | DEBT                               |
      | other_field_values                           | Debtor Name                        |
      | other_field_values                           | SA                                 |
      | other_field_values                           | SARBDEBTXXX                        |
      | other_field_values                           | Debtor Contact                     |
      | other_field_values                           | Creditor Name                      |
      | other_field_values                           | SARBCREDXXX                        |
      | other_field_values                           | Creditor Contact                   |
      | other_field_values                           | Saudi Parent Holdings              |
      | other_field_values                           | German Parent AG                   |
      | other_field_values                           | DE                                 |
      | remittance_info                              | Payment Return for SSSMP1VUIO-940  |
      | settlement_account_acc_name                  | Settlement Account                 |
    # Assignment action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"

    # Request Escalation action
    And I wait here for: "2" seconds
    And I select key action type: "Request Escalation"
    And I select value: "Require Compliance Investigation" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"

    # Escalate to Compliance action
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"

    # Compliance Request Release action
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"

    # Release action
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
    And I wait here for: "2" seconds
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
    And I save the response to file "testFiles/MxMessages/673secondResponse.xml.out"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "testFiles/MxMessages/673secondResponse.xml.out"

    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain     |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | Compliance |

  Scenario Outline: 2-SNB Attributes in Matching Alerts test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                      | value                  |
      | Alert ID                   | W%                     |
      | Transaction Message ID     | SSSMP1VUIO-940-UNIQUE  |
      | Transaction End to End ID  | SSSMP1VUIO-940-E2E     |
      | Transaction Instruction ID | SSSMP1VUIO-940-INSTRID |

    #SNB Attributes in Matching Alerts section CHECK
    And I see value: "SSSMP1VUIO-940-UNIQUE" in column: "Transaction Message ID" in row: "1" in section name: "Matching Alerts"
    And I see value: "SSSMP1VUIO-940-E2E" in column: "Transaction End to End ID" in row: "1" in section name: "Matching Alerts"
    And I see value: "SSSMP1VUIO-940-INSTRID" in column: "Transaction Instruction ID" in row: "1" in section name: "Matching Alerts"
    And I wait for end of the processing

    Examples:
      | users |
      | admin |