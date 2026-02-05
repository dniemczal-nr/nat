#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_10 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@snb_apps_93
@snb_apps_93_1.8.0
@SSSMP1VUIO-673
@snb_apps_93_002
@snb_apps_93_mqe2e

Feature: SSSMP1VUIO-673 SWIFTMX pacs.004.001.11 Alert (status from New-to-Release)

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    And I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-673_pacs.004_testMessage.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save the responses to file "testFiles/MxMessages/sanity/messages/mxMessage673.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/mxMessage673.xml.out"
    Then I remember the transactions IDs from the response file "testFiles/MxMessages/sanity/messages/mxMessage673.xml.out"

  Scenario Outline: Test Alert from Hit New to Released
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                                              |
      | Date From       | <today>                                                                            |
      | Active/Inactive | Active                                                                             |
      | Status          | New                                                                                |
      | Data Source     | GenericTransaction                                                                 |
#      | Type/Sub-Type   | Payment Operations                                                                 |
      | Detection Check | 3rd_reimbursement_agent_acc_currency against Internal Currency List (Currency ISO) |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-673%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT"
      | Expected Key                                 | Expected Value                           |
      | instructing_reimbursement_agent_acc_currency | SAR                                      |
      | instructing_reimbursement_agent_account      | SAINSTG12345                             |
      | instructing_reimbursement_agent_account      | INSTG-PRXY-001                           |
      | instructing_reimbursement_agent_account      | INSTGAGT-ACCTID                          |
      | instructing_reimbursement_agent_account      | INSTGAGT-PRXY                            |
      | instructing_reimbursement_agent_address_ctry | SA                                       |
      | instructing_reimbursement_agent_bic11        | SARBINSTGXX                              |
      | instructing_reimbursement_agent_bic11        | INSTGAGT-BI                              |
      | instructing_reimbursement_agent_bic6         | SARBIN                                   |
      | instructing_reimbursement_agent_bic6         | INSTGA                                   |
      | instructing_reimbursement_agent_bic8         | SARBINST                                 |
      | instructing_reimbursement_agent_bic8         | INSTGAGT                                 |
      | instructing_reimbursement_agent_iso2         | IN                                       |
      | instructing_reimbursement_agent_iso2         | GA                                       |
      | instructing_reimbursement_agent_name         | Saudi Instg Agent                        |
      | instructing_reimbursement_agent_name         | InstgRmbrsmntAgt Branch                  |
      | instructing_reimbursement_agent_name         | Instg Rmb Account                        |
      | instructing_reimbursement_agent_name         | InstgRmbrsmntAgt FinInst                 |
      | instructing_reimbursement_agent_name         | InstgRmbrsmntAgt Account                 |
      | instructed_reimbursement_agent_acc_currency  | SAR                                      |
      | instructed_reimbursement_agent_account       | SAINSTD1234                              |
      | instructed_reimbursement_agent_account       | INSTD-PRXY-001                           |
      | instructed_reimbursement_agent_account       | INSTDAGT-ACCTID                          |
      | instructed_reimbursement_agent_account       | INSTDAGT-PRXY                            |
      | instructed_reimbursement_agent_address_ctry  | SA                                       |
      | instructed_reimbursement_agent_bic11         | SARBINSTDXX                              |
      | instructed_reimbursement_agent_bic11         | INSTDAGT-BI                              |
      | instructed_reimbursement_agent_bic6          | SARBIN                                   |
      | instructed_reimbursement_agent_bic6          | INSTDA                                   |
      | instructed_reimbursement_agent_bic8          | SARBINST                                 |
      | instructed_reimbursement_agent_bic8          | INSTDAGT                                 |
      | instructed_reimbursement_agent_iso2          | IN                                       |
      | instructed_reimbursement_agent_iso2          | DA                                       |
      | instructed_reimbursement_agent_name          | Saudi Instd Agent                        |
      | instructed_reimbursement_agent_name          | InstdRmbrsmntAgt Branch                  |
      | instructed_reimbursement_agent_name          | Instd Rmb Account                        |
      | instructed_reimbursement_agent_name          | InstdRmbrsmntAgt FinInst                 |
      | instructed_reimbursement_agent_name          | InstdRmbrsmntAgt Account                 |
      | endtoendid                                   | SSSMP1VUIO-673-E2E                       |
      | instructing_agent_address_ctry               | SA                                       |
      | instructing_agent_bic11                      | SARBAINSTGX                              |
      | instructing_agent_bic6                       | SARBAI                                   |
      | instructing_agent_bic8                       | SARBAINS                                 |
      | instructing_agent_iso2                       | AI                                       |
      | instructing_agent_name                       | Saudi Instg Agent                        |
      | instructing_agent_name                       | Instg Branch                             |
      | instructing_agent_name                       | TxInf Instg Branch                       |
      | instructed_agent_address_ctry                | SA                                       |
      | instructed_agent_bic11                       | SARBAINSTDX                              |
      | instructed_agent_bic6                        | SARBAI                                   |
      | instructed_agent_bic8                        | SARBAINS                                 |
      | instructed_agent_iso2                        | AI                                       |
      | instructed_agent_name                        | Saudi Instd Agent                        |
      | instructed_agent_name                        | Instd Branch                             |
      | instructed_agent_name                        | TxInf Instd Branch                       |
      | ultimate_debtor_address_ctry                 | SA                                       |
      | ultimate_debtor_bic11                        | ULTDBTRAGT-                              |
      | ultimate_debtor_bic11                        | ULTDBTRPART                              |
      | ultimate_debtor_bic6                         | ULTDBT                                   |
      | ultimate_debtor_bic8                         | ULTDBTRA                                 |
      | ultimate_debtor_bic8                         | ULTDBTRP                                 |
      | ultimate_debtor_ctryofres                    | SA                                       |
      | ultimate_debtor_iso2                         | BT                                       |
      | ultimate_debtor_name                         | UltmtDbtr Agent FinInst                  |
      | ultimate_debtor_name                         | UltmtDbtr Agent Branch                   |
      | ultimate_debtor_name                         | UltmtDbtr Party Name                     |
      | ultimate_debtor_name                         | UltmtDbtr Contact                        |
      | ultimate_debtor_name                         | UltmtDbtr Authstn Name                   |
      | initiating_party_address_ctry                | SA                                       |
      | initiating_party_bic11                       | SARIINITXXX                              |
      | initiating_party_bic6                        | SARIIN                                   |
      | initiating_party_bic8                        | SARIINIT                                 |
      | initiating_party_ctryofres                   | SA                                       |
      | initiating_party_iso2                        | IN                                       |
      | initiating_party_name                        | Initiator Legal Name                     |
      | initiating_party_name                        | Initiator Contact                        |
      | debtor_acc_currency                          | SAR                                      |
      | debtor_acc_name                              | Debtor Account                           |
      | debtor_acc_name                              | DbtrAgt Account                          |
      | debtor_account                               | SADEBTACC123                             |
      | debtor_account                               | SADEBTPROXY                              |
      | debtor_account                               | DBTRAGT-ACCTID                           |
      | debtor_account                               | DBTRAGT-PRXY                             |
      | debtor_address_ctry                          | SA                                       |
      | debtor_bic11                                 | SARBDEBTXXX                              |
      | debtor_bic11                                 | DBTRAGT-BIC                              |
      | debtor_bic6                                  | SARBDE                                   |
      | debtor_bic6                                  | DBTRAG                                   |
      | debtor_bic8                                  | SARBDEBT                                 |
      | debtor_bic8                                  | DBTRAGT-                                 |
      | debtor_ctryofres                             | SA                                       |
      | debtor_iso2                                  | DE                                       |
      | debtor_iso2                                  | AG                                       |
      | debtor_name                                  | Saudi Debtor Agent                       |
      | debtor_name                                  | Debtor Branch                            |
      | debtor_name                                  | Debtor Name                              |
      | debtor_name                                  | Debtor Contact                           |
      | debtor_name                                  | DbtrAgt FinInst                          |
      | debtor_name                                  | DbtrAgt Branch                           |
      | debtor_name                                  | Dbtr Authstn Name                        |
      | creditor_acc_currency                        | SAR                                      |
      | creditor_acc_currency                        | GBP                                      |
      | creditor_acc_name                            | Creditor Account                         |
      | creditor_acc_name                            | CdtrAgt Account                          |
      | creditor_account                             | SACREDACC123                             |
      | creditor_account                             | SACREDPROXY                              |
      | creditor_account                             | GBCRDTACCT123                            |
      | creditor_account                             | GBCRDTPROXY                              |
      | creditor_account                             | CDTRAGT-ACCTID                           |
      | creditor_account                             | CDTRAGT-PRXY                             |
      | creditor_address_ctry                        | SA                                       |
      | creditor_address_ctry                        | GB                                       |
      | creditor_bic11                               | SARBCREDXXX                              |
      | creditor_bic11                               | GBCRDTBICXX                              |
      | creditor_bic11                               | GBCRDTAGT-B                              |
      | creditor_bic11                               | CDTRAGT-BIC                              |
      | creditor_bic6                                | SARBCR                                   |
      | creditor_bic6                                | GBCRDT                                   |
      | creditor_bic6                                | CDTRAG                                   |
      | creditor_bic8                                | SARBCRED                                 |
      | creditor_bic8                                | GBCRDTBI                                 |
      | creditor_bic8                                | GBCRDTAG                                 |
      | creditor_bic8                                | CDTRAGT-                                 |
      | creditor_ctryofres                           | SA                                       |
      | creditor_ctryofres                           | GB                                       |
      | creditor_iso2                                | CR                                       |
      | creditor_iso2                                | DT                                       |
      | creditor_iso2                                | AG                                       |
      | creditor_name                                | Saudi Creditor Agent                     |
      | creditor_name                                | Creditor Branch                          |
      | creditor_name                                | Creditor Name                            |
      | creditor_name                                | Creditor Contact                         |
      | creditor_name                                | Creditor Company                         |
      | creditor_name                                | Creditor Agent FinInst                   |
      | creditor_name                                | Creditor Agent Branch                    |
      | creditor_name                                | CdtrAgt FinInst                          |
      | creditor_name                                | CdtrAgt Branch                           |
      | ultimate_creditor_address_ctry               | DE                                       |
      | ultimate_creditor_bic11                      | ULTCDTRAGT-                              |
      | ultimate_creditor_bic11                      | ULTCDTRPART                              |
      | ultimate_creditor_bic6                       | ULTCDT                                   |
      | ultimate_creditor_bic8                       | ULTCDTRA                                 |
      | ultimate_creditor_bic8                       | ULTCDTRP                                 |
      | ultimate_creditor_ctryofres                  | DE                                       |
      | ultimate_creditor_iso2                       | DT                                       |
      | ultimate_creditor_name                       | UltmtCdtr Agent FinInst                  |
      | ultimate_creditor_name                       | UltmtCdtr Agent Branch                   |
      | ultimate_creditor_name                       | UltmtCdtr Party Name                     |
      | ultimate_creditor_name                       | UltmtCdtr Contact                        |
      | 3rd_reimbursement_agent_acc_currency         | USD                                      |
      | 3rd_reimbursement_agent_acc_currency         | SAR                                      |
      | 3rd_reimbursement_agent_acc_name             | Third Reimbursement Account              |
      | 3rd_reimbursement_agent_account              | SA1234567890                             |
      | 3rd_reimbursement_agent_account              | SA-PROXY-001                             |
      | 3rd_reimbursement_agent_account              | TXINFSTLM-ACCTID                         |
      | 3rd_reimbursement_agent_account              | TXINFSTLM-PRXY                           |
      | 3rd_reimbursement_agent_address_ctry         | SA                                       |
      | 3rd_reimbursement_agent_bic11                | SARBSARIXXX                              |
      | 3rd_reimbursement_agent_bic11                | TXINFSTLM-B                              |
      | 3rd_reimbursement_agent_bic6                 | SARBSA                                   |
      | 3rd_reimbursement_agent_bic6                 | TXINFS                                   |
      | 3rd_reimbursement_agent_bic8                 | SARBSARI                                 |
      | 3rd_reimbursement_agent_bic8                 | TXINFSTL                                 |
      | 3rd_reimbursement_agent_iso2                 | SA                                       |
      | 3rd_reimbursement_agent_iso2                 | FS                                       |
      | 3rd_reimbursement_agent_name                 | Saudi Reimbursement Agent                |
      | 3rd_reimbursement_agent_name                 | Riyadh Branch                            |
      | 3rd_reimbursement_agent_name                 | TxInf Sttlm FinInst                      |
      | 3rd_reimbursement_agent_name                 | TxInf Sttlm Branch                       |
      | 3rd_reimbursement_agent_name                 | TxInf Sttlm Account                      |
      | mti                                          | PmtRtr                                   |
      | original_debtor_acc_name                     | OrgnlDbtrAcct Name                       |
      | original_debtor_bic11                        | ORGNDBTR-BI                              |
      | original_debtor_bic11                        | ORGNDBTRAGT                              |
      | original_debtor_bic6                         | ORGNDB                                   |
      | original_debtor_bic8                         | ORGNDBTR                                 |
      | original_debtor_ctryofres                    | SA                                       |
      | original_debtor_iso2                         | DB                                       |
      | original_debtor_name                         | OrgnlDbtr Name                           |
      | original_debtor_name                         | OrgnlDbtr Contact                        |
      | original_debtor_name                         | OrgnlDbtrAgt FinInst                     |
      | original_debtor_name                         | OrgnlDbtrAgt Branch                      |
      | original_debtor_name                         | OrgnlDbtrAgtAcct Name                    |
      | other_field_values                           | SSSMP1VUIO-673-UNIQUE                    |
      | other_field_values                           | 2025-06-25T06:59:00                      |
      | other_field_values                           | 1                                        |
      | other_field_values                           | CLRG                                     |
      | other_field_values                           | SSSMP1VUIO-673-RETURN                    |
      | other_field_values                           | SSSMP1VUIO-673-TXID                      |
      | other_field_values                           | SAR                                      |
      | other_field_values                           | 10000.00                                 |
      | other_field_values                           | 0.00                                     |
      | other_field_values                           | DEBT                                     |
      | other_field_values                           | DBTRAGT2-BICFI                           |
      | other_field_values                           | DbtrAgt2 FinInst                         |
      | other_field_values                           | SA                                       |
      | other_field_values                           | DbtrAgt2 Branch                          |
      | other_field_values                           | German Parent AG                         |
      | other_field_values                           | DE                                       |
      | other_field_values                           | Saudi Parent Holdings                    |
      | other_field_values                           | CDTRAGT2-BICFI                           |
      | other_field_values                           | CdtrAgt2 FinInst                         |
      | other_field_values                           | CdtrAgt2 Branch                          |
      | other_field_values                           | ExtraUnmappedData                        |
      | other_field_values                           | Should be mapped to 'other_field_values' |
      | remittance_info                              | Payment Return for SSSMP1VUIO-673        |
      | settlement_account_acc_name                  | Settlement Account                       |
      | settlement_account_acc_name                  | Sttlm Account                            |
    # Assignment action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID" Faster
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"

    # Request Escalation action

    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Request Escalation"
    And I select value: "Require Compliance Investigation" from dropdown list with name: "REASON_CODE" Faster
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID" Faster
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"

    # Escalate to Compliance action

    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Escalate to Compliance"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE" Faster
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID" Faster
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"

    # Compliance Request Release action

    And I hove over Key Actions button
    And I wait here for: "2" seconds
    And I select key action type: "Compliance Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE" Faster
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID" Faster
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
    And I select value: "Others" from dropdown list with name: "REASON_CODE" Faster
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
    And I save the response to file "testFiles/MxMessages/673secondResponse.xml.out"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "testFiles/MxMessages/673secondResponse.xml.out"

    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain     |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | Compliance |