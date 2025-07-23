#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_10 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@snb_apps_93
@snb_apps_93_1.2.0
@SSSMP1VUIO-797
@snb_apps_93_002

Feature: SSSMP1VUIO-797 SARIEMX pacs.008.001.09 Alert (status from New-to-Reject)

  Background:
    Given I open NetReveal Environment

  Scenario: A test to check if RT messages sent from file are properly processed to generate alerts
    When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-797_pacs.008_testMessage.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "5" seconds
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/mxMessage797.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/mxMessage797.xml.out"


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
      | Detection Check | debtor_name against Worldcheck Sanctions SARIE List (Name) |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-797%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT"
      | Expected Key                                 | Expected Value                                      |
      | header_msg_id                                | SSSMP1VUIO-797-MSG001                               |
      | instructing_reimbursement_agent_acc_currency | SAR                                                 |
      | instructing_reimbursement_agent_acc_name     | SSSMP1VUIO-797 Instructing Reimb Account            |
      | instructing_reimbursement_agent_account      | SSSMP1VUIO-797-INSRM-ACCT                           |
      | instructing_reimbursement_agent_account      | SSSMP1VUIO-797-INSRM-PRXY                           |
      | instructing_reimbursement_agent_address_ctry | SA                                                  |
      | instructing_reimbursement_agent_bic11        | RJHISARIXXX                                         |
      | instructing_reimbursement_agent_bic6         | RJHISA                                              |
      | instructing_reimbursement_agent_bic8         | RJHISARI                                            |
      | instructing_reimbursement_agent_iban         | SA0380000000608010945002                            |
      | instructing_reimbursement_agent_iso2         | SA                                                  |
      | instructing_reimbursement_agent_name         | SSSMP1VUIO-797 Instructing Reimb Agent FI           |
      | instructing_reimbursement_agent_name         | SSSMP1VUIO-797 Instructing Reimb Agent BR           |
      | instructed_reimbursement_agent_acc_currency  | SAR                                                 |
      | instructed_reimbursement_agent_acc_name      | SSSMP1VUIO-797 Instructed Reimb Account             |
      | instructed_reimbursement_agent_account       | SSSMP1VUIO-797-INSDM-ACCT                           |
      | instructed_reimbursement_agent_account       | SSSMP1VUIO-797-INSDM-PRXY                           |
      | instructed_reimbursement_agent_address_ctry  | SA                                                  |
      | instructed_reimbursement_agent_bic11         | NCBKSAJEXXX                                         |
      | instructed_reimbursement_agent_bic6          | NCBKSA                                              |
      | instructed_reimbursement_agent_bic8          | NCBKSAJE                                            |
      | instructed_reimbursement_agent_iban          | SA0380000000608010945003                            |
      | instructed_reimbursement_agent_iso2          | SA                                                  |
      | instructed_reimbursement_agent_name          | SSSMP1VUIO-797 Instructed Reimb Agent FI            |
      | instructed_reimbursement_agent_name          | SSSMP1VUIO-797 Instructed Reimb Agent BR            |
      | transaction_reference                        | SSSMP1VUIO-797-INSTR001                             |
      | txid                                         | SSSMP1VUIO-797-TXN001                               |
      | endtoendid                                   | SSSMP1VUIO-797-E2E001                               |
      | interbank_settlement_amount                  | 945000.00                                           |
      | interbank_settlement_currency                | SAR                                                 |
      | interbank_settlement_date                    | 2025-05-12                                          |
      | previous_instructing_agent_acc_currency      | SAR                                                 |
      | previous_instructing_agent_acc_name          | SSSMP1VUIO-797 Previous Instructing Agent 1 Account |
      | previous_instructing_agent_acc_name          | SSSMP1VUIO-797 Previous Instructing Agent 2 Account |
      | previous_instructing_agent_acc_name          | SSSMP1VUIO-797 Previous Instructing Agent 3 Account |
      | previous_instructing_agent_account           | SSSMP1VUIO-797-PRV1-ACCT                            |
      | previous_instructing_agent_account           | SSSMP1VUIO-797-PRV1-PRXY                            |
      | previous_instructing_agent_account           | SSSMP1VUIO-797-PRV2-ACCT                            |
      | previous_instructing_agent_account           | SSSMP1VUIO-797-PRV2-PRXY                            |
      | previous_instructing_agent_account           | SSSMP1VUIO-797-PRV3-ACCT                            |
      | previous_instructing_agent_account           | SSSMP1VUIO-797-PRV3-PRXY                            |
      | previous_instructing_agent_address_ctry      | SA                                                  |
      | previous_instructing_agent_bic11             | PRV1945XXXX                                         |
      | previous_instructing_agent_bic11             | PRV2945XXXX                                         |
      | previous_instructing_agent_bic11             | PRV3945XXXX                                         |
      | previous_instructing_agent_bic6              | PRV194                                              |
      | previous_instructing_agent_bic6              | PRV294                                              |
      | previous_instructing_agent_bic6              | PRV394                                              |
      | previous_instructing_agent_bic8              | PRV1945X                                            |
      | previous_instructing_agent_bic8              | PRV2945X                                            |
      | previous_instructing_agent_bic8              | PRV3945X                                            |
      | previous_instructing_agent_iban              | SA0380000000608010945012                            |
      | previous_instructing_agent_iban              | SA0380000000608010945013                            |
      | previous_instructing_agent_iban              | SA0380000000608010945014                            |
      | previous_instructing_agent_iso2              | 94                                                  |
      | previous_instructing_agent_name              | SSSMP1VUIO-797 Previous Instructing Agent 1 FI      |
      | previous_instructing_agent_name              | SSSMP1VUIO-797 Previous Instructing Agent 1 BR      |
      | previous_instructing_agent_name              | SSSMP1VUIO-797 Previous Instructing Agent 2 FI      |
      | previous_instructing_agent_name              | SSSMP1VUIO-797 Previous Instructing Agent 2 BR      |
      | previous_instructing_agent_name              | SSSMP1VUIO-797 Previous Instructing Agent 3 FI      |
      | previous_instructing_agent_name              | SSSMP1VUIO-797 Previous Instructing Agent 3 BR      |
      | instructing_agent_address_ctry               | SA                                                  |
      | instructing_agent_bic11                      | RJHISARIXXX                                         |
      | instructing_agent_bic6                       | RJHISA                                              |
      | instructing_agent_bic8                       | RJHISARI                                            |
      | instructing_agent_iso2                       | SA                                                  |
      | instructing_agent_name                       | SSSMP1VUIO-797 Instructing Agent FI                 |
      | instructing_agent_name                       | SSSMP1VUIO-797 Instructing Agent BR                 |
      | instructed_agent_address_ctry                | SA                                                  |
      | instructed_agent_bic11                       | NCBKSAJEXXX                                         |
      | instructed_agent_bic6                        | NCBKSA                                              |
      | instructed_agent_bic8                        | NCBKSAJE                                            |
      | instructed_agent_iso2                        | SA                                                  |
      | instructed_agent_name                        | SSSMP1VUIO-797 Instructed Agent FI                  |
      | instructed_agent_name                        | SSSMP1VUIO-797 Instructed Agent BR                  |
      | intermediary_agent_acc_currency              | SAR                                                 |
      | intermediary_agent_acc_name                  | SSSMP1VUIO-797 Intermediary Agent 1 Account         |
      | intermediary_agent_acc_name                  | SSSMP1VUIO-797 Intermediary Agent 2 Account         |
      | intermediary_agent_acc_name                  | SSSMP1VUIO-797 Intermediary Agent 3 Account         |
      | intermediary_agent_account                   | SSSMP1VUIO-797-INT1-ACCT                            |
      | intermediary_agent_account                   | SSSMP1VUIO-797-INT1-PRXY                            |
      | intermediary_agent_account                   | SSSMP1VUIO-797-INT2-ACCT                            |
      | intermediary_agent_account                   | SSSMP1VUIO-797-INT2-PRXY                            |
      | intermediary_agent_account                   | SSSMP1VUIO-797-INT3-ACCT                            |
      | intermediary_agent_account                   | SSSMP1VUIO-797-INT3-PRXY                            |
      | intermediary_agent_address_ctry              | SA                                                  |
      | intermediary_agent_bic11                     | INTM945XXXX                                         |
      | intermediary_agent_bic11                     | INT2945XXXX                                         |
      | intermediary_agent_bic11                     | INT3945XXXX                                         |
      | intermediary_agent_bic6                      | INTM94                                              |
      | intermediary_agent_bic6                      | INT294                                              |
      | intermediary_agent_bic6                      | INT394                                              |
      | intermediary_agent_bic8                      | INTM945X                                            |
      | intermediary_agent_bic8                      | INT2945X                                            |
      | intermediary_agent_bic8                      | INT3945X                                            |
      | intermediary_agent_iban                      | SA0380000000608010945009                            |
      | intermediary_agent_iban                      | SA0380000000608010945010                            |
      | intermediary_agent_iban                      | SA0380000000608010945011                            |
      | intermediary_agent_iso2                      | 94                                                  |
      | intermediary_agent_name                      | SSSMP1VUIO-797 Intermediary Agent 1 FI              |
      | intermediary_agent_name                      | SSSMP1VUIO-797 Intermediary Agent 1 BR              |
      | intermediary_agent_name                      | SSSMP1VUIO-797 Intermediary Agent 2 FI              |
      | intermediary_agent_name                      | SSSMP1VUIO-797 Intermediary Agent 2 BR              |
      | intermediary_agent_name                      | SSSMP1VUIO-797 Intermediary Agent 3 FI              |
      | intermediary_agent_name                      | SSSMP1VUIO-797 Intermediary Agent 3 BR              |
      | initiating_party_address_ctry                | SA                                                  |
      | initiating_party_bic11                       | INIT945XXXX                                         |
      | initiating_party_bic6                        | INIT94                                              |
      | initiating_party_bic8                        | INIT945X                                            |
      | initiating_party_ctryofres                   | SA                                                  |
      | initiating_party_iso2                        | 94                                                  |
      | initiating_party_name                        | SSSMP1VUIO-797 Initiating Party                     |
      | initiating_party_name                        | SSSMP1VUIO-797 Initiating Party Contact             |
      | debtor_acc_currency                          | SAR                                                 |
      | debtor_acc_name                              | SSSMP1VUIO-797 Debtor Account                       |
      | debtor_account                               | SSSMP1VUIO-797-DBTR-ACCT                            |
      | debtor_account                               | SSSMP1VUIO-797-DBTR-PRXY                            |
      | debtor_address_ctry                          | SA                                                  |
      | debtor_agent_acc_currency                    | SAR                                                 |
      | debtor_agent_acc_name                        | SSSMP1VUIO-797 Debtor Agent Account                 |
      | debtor_agent_account                         | SSSMP1VUIO-797-DBAGT-ACCT                           |
      | debtor_agent_account                         | SSSMP1VUIO-797-DBAGT-PRXY                           |
      | debtor_agent_address_ctry                    | SA                                                  |
      | debtor_agent_bic11                           | RJHISARIXXX                                         |
      | debtor_agent_bic6                            | RJHISA                                              |
      | debtor_agent_bic8                            | RJHISARI                                            |
      | debtor_agent_iban                            | SA0380000000608010945006                            |
      | debtor_agent_iso2                            | SA                                                  |
      | debtor_agent_name                            | SSSMP1VUIO-797 Debtor Agent FI                      |
      | debtor_agent_name                            | SSSMP1VUIO-797 Debtor Agent BR                      |
      | debtor_bic11                                 | DBTR945XXXX                                         |
      | debtor_bic6                                  | DBTR94                                              |
      | debtor_bic8                                  | DBTR945X                                            |
      | debtor_ctryofres                             | SA                                                  |
      | debtor_iban                                  | SA0380000000608010945005                            |
      | debtor_iso2                                  | 94                                                  |
      | debtor_name                                  | REVOLUTIONARY ORGANIZATION 17 NOVEMBER              |
      | debtor_name                                  | SSSMP1VUIO-797 Debtor Contact                       |
      | creditor_agent_acc_currency                  | SAR                                                 |
      | creditor_agent_acc_name                      | SSSMP1VUIO-797 Creditor Agent Account               |
      | creditor_agent_account                       | SSSMP1VUIO-797-CDAGT-ACCT                           |
      | creditor_agent_account                       | SSSMP1VUIO-797-CDAGT-PRXY                           |
      | creditor_agent_address_ctry                  | SA                                                  |
      | creditor_agent_bic11                         | NCBKSAJEXXX                                         |
      | creditor_agent_bic6                          | NCBKSA                                              |
      | creditor_agent_bic8                          | NCBKSAJE                                            |
      | creditor_agent_iban                          | SA0380000000608010945007                            |
      | creditor_agent_iso2                          | SA                                                  |
      | creditor_agent_name                          | SSSMP1VUIO-797 Creditor Agent FI                    |
      | creditor_agent_name                          | SSSMP1VUIO-797 Creditor Agent BR                    |
      | creditor_acc_currency                        | SAR                                                 |
      | creditor_acc_name                            | SSSMP1VUIO-797 Creditor Account                     |
      | creditor_account                             | SSSMP1VUIO-797-CDTR-ACCT                            |
      | creditor_account                             | SSSMP1VUIO-797-CDTR-PRXY                            |
      | creditor_address_ctry                        | SA                                                  |
      | creditor_bic11                               | CDTR945XXXX                                         |
      | creditor_bic6                                | CDTR94                                              |
      | creditor_bic8                                | CDTR945X                                            |
      | creditor_ctryofres                           | SA                                                  |
      | creditor_iban                                | SA0380000000608010945008                            |
      | creditor_iso2                                | 94                                                  |
      | creditor_name                                | SSSMP1VUIO-797 Creditor                             |
      | creditor_name                                | SSSMP1VUIO-797 Creditor Contact                     |
      | ultimate_creditor_address_ctry               | SA                                                  |
      | ultimate_creditor_bic11                      | ULTC945XXXX                                         |
      | ultimate_creditor_bic6                       | ULTC94                                              |
      | ultimate_creditor_bic8                       | ULTC945X                                            |
      | ultimate_creditor_ctryofres                  | SA                                                  |
      | ultimate_creditor_iso2                       | 94                                                  |
      | ultimate_creditor_name                       | SSSMP1VUIO-797 Ultimate Creditor                    |
      | ultimate_creditor_name                       | SSSMP1VUIO-797 Ultimate Creditor Contact            |
      | instrforcdtr_agent_info                      | SSSMP1VUIO-797 Test Case Payment                    |
      | 3rd_reimbursement_agent_acc_currency         | SAR                                                 |
      | 3rd_reimbursement_agent_acc_name             | SSSMP1VUIO-797 Third Reimb Account                  |
      | 3rd_reimbursement_agent_account              | AmlSrAcc55555555555555555555555552                  |
      | 3rd_reimbursement_agent_account              | SSSMP1VUIO-797-3RDAGT-PRXY                          |
      | 3rd_reimbursement_agent_address_ctry         | SA                                                  |
      | 3rd_reimbursement_agent_bic11                | SABBSARIXXX                                         |
      | 3rd_reimbursement_agent_bic6                 | SABBSA                                              |
      | 3rd_reimbursement_agent_bic8                 | SABBSARI                                            |
      | 3rd_reimbursement_agent_iban                 | SA0380000000608010945004                            |
      | 3rd_reimbursement_agent_iso2                 | SA                                                  |
      | 3rd_reimbursement_agent_name                 | SSSMP1VUIO-797 Third Reimb Agent FI                 |
      | 3rd_reimbursement_agent_name                 | SSSMP1VUIO-797 Third Reimb Agent BR                 |
      | instrfornxt_agent_info                       | SSSMP1VUIO-797 Process with normal priority         |
      | instructed_amount                            | 945000.00                                           |
      | instructed_currency                          | SAR                                                 |
      | message_creation_date_time                   | 2025-05-12T15:46:00Z                                |
      | number_of_transactions                       | 1                                                   |
      | other_field_values                           | CLRG                                                |
      | other_field_values                           | RTGS                                                |
      | other_field_values                           | SHAR                                                |
      | reg_reporting_info                           | SSSMP1VUIO-797 Regulatory reporting info            |
      | remittance_info                              | SSSMP1VUIO-797 Test payment reference               |
      | settlement_account_acc_currency              | SAR                                                 |
      | settlement_account_acc_name                  | SSSMP1VUIO-797 Settlement Account                   |
      | settlement_account_account                   | SSSMP1VUIO-797-STTL-ACCT                            |
      | settlement_account_account                   | SSSMP1VUIO-797-STTL-PRXY                            |
      | settlement_account_iban                      | SA0380000000608010945001                            |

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

     #Execute Reject action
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
    And I save the response to file "testFiles/MxMessages/797secondResponse.xml.out"
    And I read the checks from the response file and confirm APPROVED for second <value> tags "testFiles/MxMessages/797secondResponse.xml.out"
    Examples:
      | users | Action | Comment          | AuditFromStatus  | AuditToStatus | Reason | Domain             |
      | admin | Reject | Autotest Comment | Reject Requested | Rejected      | Others | Payment Operations |