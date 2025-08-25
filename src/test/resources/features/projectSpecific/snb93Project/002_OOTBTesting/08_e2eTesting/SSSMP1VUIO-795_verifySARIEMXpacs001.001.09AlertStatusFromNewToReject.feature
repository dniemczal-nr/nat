#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_10 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@snb_apps_93
@snb_apps_93_1.8.0
@SSSMP1VUIO-795
@snb_apps_93_002
@snb_apps_93_mqe2e

Feature: SSSMP1VUIO-795 SARIEMX pacs.001.001.09 Alert (status from New-to-Reject)

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    And I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-795_head.001_testMessage.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/sanity/messages/mxMessage795.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/mxMessage795.xml.out"

  Scenario Outline: Test Alert from Hit New to Rejected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                                                          |
      | Date From       | <today>                                                        |
      | Active/Inactive | Active                                                         |
      | Status          | New                                                            |
      | Data Source     | SarieMX                                                        |
      | Type/Sub-Type   | Payment Operations                                             |
      | Detection Check | debtor_acc_name against Worldcheck Sanctions SARIE List (Name) |
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-795%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Check the Parsed Field section
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT"
      | Name                             | Value                                    |
      | endtoendid                       | E2EID123456                              |
      | intermediary_agent_acc_currency   | INTMAGT1CCY                              |
      | intermediary_agent_acc_currency   | INTMAGT2CCY                              |
      | intermediary_agent_acc_currency   | INTMAGT3CCY                              |
      | intermediary_agent_acc_name       | Intermediary Agent 1 Account Name        |
      | intermediary_agent_acc_name       | Intermediary Agent 2 Account Name        |
      | intermediary_agent_acc_name       | Intermediary Agent 3 Account Name        |
      | intermediary_agent_account        | intermediary_agent_account_1             |
      | intermediary_agent_account        | intermediary_agent_account_3             |
      | intermediary_agent_account        | intermediary_agent_account_5             |
      | intermediary_agent_address_ctry   | INTMAGT1CTRY2                            |
      | intermediary_agent_address_ctry   | INTMAGT1CTRY1                            |
      | intermediary_agent_address_ctry   | INTMAGT2CTRY2                            |
      | intermediary_agent_address_ctry   | INTMAGT2CTRY1                            |
      | intermediary_agent_address_ctry   | INTMAGT3CTRY2                            |
      | intermediary_agent_address_ctry   | INTMAGT3CTRY1                            |
      | intermediary_agent_bic11          | INTMAGT1BIC                              |
      | intermediary_agent_bic11          | INTMAGT2BIC                              |
      | intermediary_agent_bic11          | INTMAGT3BIC                              |
      | intermediary_agent_bic6           | INTMAG                                   |
      | intermediary_agent_bic8           | INTMAGT1                                 |
      | intermediary_agent_bic8           | INTMAGT2                                 |
      | intermediary_agent_bic8           | INTMAGT3                                 |
      | intermediary_agent_iban           | INTMAGT1IBAN                             |
      | intermediary_agent_iban           | INTMAGT2IBAN                             |
      | intermediary_agent_iban           | INTMAGT3IBAN                             |
      | intermediary_agent_iso2           | AG                                       |
      | intermediary_agent_name           | Intermediary Agent 1 Name 2              |
      | intermediary_agent_name           | Intermediary Agent 1 Name 1              |
      | intermediary_agent_name           | Intermediary Agent 2 Name 2              |
      | intermediary_agent_name           | Intermediary Agent 2 Name 1              |
      | intermediary_agent_name           | Intermediary Agent 3 Name 2              |
      | intermediary_agent_name           | Intermediary Agent 3 Name 1              |
      | ultimate_debtor_address_ctry      | ULTMDBTRCTRY1                            |
      | ultimate_debtor_address_ctry      | ULTMDBTRCTRY2                            |
      | ultimate_debtor_bic11             | ULTMDBTRBIC                              |
      | ultimate_debtor_bic6              | ULTMDB                                   |
      | ultimate_debtor_bic8              | ULTMDBTR                                 |
      | ultimate_debtor_ctryofres         | ULTMDBTRRES1                             |
      | ultimate_debtor_ctryofres         | ULTMDBTRRES2                             |
      | ultimate_debtor_iso2              | DB                                       |
      | ultimate_debtor_name              | Ultimate Debtor Name 1                   |
      | ultimate_debtor_name              | Ultimate Debtor Name 2                   |
      | ultimate_debtor_name              | Ultimate Debtor Name 3                   |
      | ultimate_debtor_name              | Ultimate Debtor Name 4                   |
      | initiating_party_address_ctry     | INP                                      |
      | initiating_party_bic6             | INPTBI                                   |
      | initiating_party_bic8             | INPTBICX                                 |
      | initiating_party_ctryofres        | INPRES                                   |
      | initiating_party_iso2             | BI                                       |
      | initiating_party_name             | Initiating Party Name                    |
      | initiating_party_name             | Initiating Party Contact Name            |
      | debtor_acc_currency               | DBTRCCY                                  |
      | debtor_acc_name                   | Abdul Jalil Haqqani WALI MOHAMMAD        |
      | debtor_account                    | debtor_account_1                         |
      | debtor_address_ctry               | DBTRCTRY                                 |
      | debtor_agent_acc_currency         | DBTRAGTCCY                               |
      | debtor_agent_acc_name             | Debtor Agent Account Name                |
      | debtor_agent_account              | debtor_agent_account_1                   |
      | debtor_agent_iban                 | DBTRAGTIBAN                              |
      | debtor_bic6                       | DBTRBI                                   |
      | debtor_bic8                       | DBTRBICX                                 |
      | debtor_ctryofres                  | DBTRRES                                  |
      | debtor_iban                       | DBTRIBAN1234567890                       |
      | debtor_iso2                       | BI                                       |
      | debtor_name                       | Debtor Name 1                            |
      | debtor_name                       | Debtor Name 2                            |
      | creditor_agent_acc_currency       | CDTRAGTCCY                               |
      | creditor_agent_acc_name           | Creditor Agent Account Name              |
      | creditor_agent_account            | creditor_agent_account_1                 |
      | creditor_agent_address_ctry       | CDTRAGTCTRY2                             |
      | creditor_agent_address_ctry       | CDTRAGTCTRY1                             |
      | creditor_agent_bic6               | CDTRAG                                   |
      | creditor_agent_bic8               | CDTRAGTB                                 |
      | creditor_agent_iban               | CDTRAGTIBAN                              |
      | creditor_agent_iso2               | AG                                       |
      | creditor_agent_name               | Creditor Agent Name 2                    |
      | creditor_agent_name               | Creditor Agent Name 1                    |
      | creditor_acc_currency             | CDTRCCY                                  |
      | creditor_acc_name                 | Creditor Account Name                    |
      | creditor_account                  | creditor_account_1                       |
      | creditor_address_ctry             | CDTRCTRY                                 |
      | creditor_bic6                     | CDTRBI                                   |
      | creditor_bic8                     | CDTRBICX                                 |
      | creditor_ctryofres                | CDTRRES                                  |
      | creditor_iban                     | CDTRIBAN123456                           |
      | creditor_iso2                     | BI                                       |
      | creditor_name                     | Creditor Name 1                          |
      | creditor_name                     | Creditor Name 2                          |
      | ultimate_creditor_address_ctry    | ULTMCDTRCTRY2                            |
      | ultimate_creditor_address_ctry    | ULTMCDTRCTRY1                            |
      | ultimate_creditor_bic11           | ULTMCDTRBIC                              |
      | ultimate_creditor_bic6            | ULTMCD                                   |
      | ultimate_creditor_bic8            | ULTMCDTR                                 |
      | ultimate_creditor_iso2            | CD                                       |
      | ultimate_creditor_name            | Ultimate Creditor Name 2                 |
      | ultimate_creditor_name            | Ultimate Creditor Name 1                 |
      | instrforcdtr_agent_info           | Instruction for Creditor Agent           |
      | charges_account_acc_currency      | CHRGCCY                                  |
      | charges_account_acc_name          | Charges Account Name                     |
      | charges_account_account           | charges_account_account_1                |
      | charges_account_address_ctry      | CHRGCTRY1                                |
      | charges_account_address_ctry      | CHRGCTRY2                                |
      | charges_account_bic6              | CHRGBI                                   |
      | charges_account_bic8              | CHRGBICX                                 |
      | charges_account_iban              | CHRGIBAN123456                           |
      | charges_account_iso2              | BI                                       |
      | forwarding_agent_address_ctry     | FWDCTRY1                                 |
      | forwarding_agent_address_ctry     | FWDCTRY2                                 |
      | forwarding_agent_bic6             | FORWBI                                   |
      | forwarding_agent_bic8             | FORWBICX                                 |
      | forwarding_agent_iso2             | BI                                       |
      | forwarding_agent_name             | Forwarding Agent Name 1                  |
      | forwarding_agent_name             | Forwarding Agent Name 2                  |
      | other_field_values                | MSGID123456789                           |
      | other_field_values                | debtor_account_2                         |
      | other_field_values                | DBTRAGTBIC                               |
      | other_field_values                | Debtor Agent Name 2                      |
      | other_field_values                | DBTRAGTCTRY2                             |
      | other_field_values                | Debtor Agent Name 1                      |
      | other_field_values                | DBTRAGTCTRY1                             |
      | other_field_values                | debtor_agent_account_2                   |
      | other_field_values                | charges_account_account_2                |
      | other_field_values                | INSTDCCY                                 |
      | other_field_values                | 12345.67                                 |
      | other_field_values                | creditor_agent_account_2                 |
      | other_field_values                | creditor_account_2                       |
      | other_field_values                | intermediary_agent_account_2             |
      | other_field_values                | intermediary_agent_account_4             |
      | other_field_values                | intermediary_agent_account_6             |
      | other_field_values                | Cheque From Name                         |
      | other_field_values                | CHQFRCTRY                                |
      | other_field_values                | Cheque To Name                           |
      | other_field_values                | CHQTOTCTRY                               |
      | other_field_values                | Cheque Info Memo                         |
      | other_field_values                | Cheque Info Signature                    |
      | remittance_info                   | REMINFO1                                 |
      | remittance_info                   | Remittance Info 2                        |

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