#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_10 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@snb_apps_93
@snb_apps_93_1.8.0
@SSSMP1VUIO-794
@snb_apps_93_002
@snb_apps_93_mqe2e

Feature: SSSMP1VUIO-794 SARIEMX pacs.009.001.08 Alert (status from New-to-Release)

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-794_pacs.009_testMessage.xml"
    And I clear the message queue "SNB.FROM.NETREVEAL.1"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/sanity/messages/mxMessage794.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/mxMessage794.xml.out"


  Scenario Outline: Test Alert from Hit New to Released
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
    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO-794%" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT"
      | Expected Key       | Expected Value                             |
      | other_field_values | SNB20240625-0001                           |
      | other_field_values | 2024-06-25T08:30:00Z                       |
      | other_field_values | 1                                          |
      | other_field_values | ABCDAEADXXX                                |
      | other_field_values | AE                                         |
      | other_field_values | LIPA                                       |
      | other_field_values | AE900099123456789012345                    |
      | other_field_values | AED                                        |
      | other_field_values | Reimbursement Account Name                 |
      | other_field_values | XYZTUS33XXX                                |
      | other_field_values | US                                         |
      | other_field_values | XYZ Trust Company                          |
      | other_field_values | SNBASAJEXXX                                |
      | other_field_values | SA                                         |
      | other_field_values | SNB AlAhli Head Office                     |
      | other_field_values | SA8000000000000000001234                   |
      | other_field_values | SAR                                        |
      | other_field_values | SNB Nostro Account                         |
      | other_field_values | ABC20240625001                             |
      | other_field_values | ABCINSTR001                                |
      | other_field_values | TX20240625001                              |
      | other_field_values | PLN                                        |
      | other_field_values | 1500000.00                                 |
      | other_field_values | 2024-06-25                                 |
      | other_field_values | SCBLGB2LXXX                                |
      | other_field_values | GB                                         |
      | other_field_values | JELINCIC PLEMENITI                         |
      | other_field_values | DBTRIBAN1234567890                         |
      | other_field_values | debtor_account_1                           |
      | other_field_values | debtor_account_2                           |
      | other_field_values | DBTRCCY                                    |
      | other_field_values | Abdul Jalil Haqqani WALI MOHAMMAD          |
      | other_field_values | DEUTDEFFXXX                                |
      | other_field_values | DE                                         |
      | other_field_values | Deutsche Bank AG Frankfurt                 |
      | other_field_values | DE89370400440532013000                     |
      | other_field_values | EUR                                        |
      | other_field_values | Recipient GmbH                             |
      | other_field_values | Sensitive Name Ltd                         |
      | other_field_values | RU                                         |
      | other_field_values | Test Strasse 1                             |
      | other_field_values | RU12345678901234567890                     |
      | other_field_values | Reference to possible sanctions list entry |
      | other_field_values | Special regulatory message                 |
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