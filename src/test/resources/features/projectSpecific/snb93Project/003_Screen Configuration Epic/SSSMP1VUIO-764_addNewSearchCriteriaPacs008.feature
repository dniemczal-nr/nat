#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-764 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-764
@snb_apps_93_1.7.0
@snb_apps_93_003
@myalertsanity
@myalertsanity_dk


Feature: SSSMP1VUIO-764/SSSMP1VUIO-2697-Ensure Pacs008 search criteria are added and mapped correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-764_Pacs008MessageSearchCriteria.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                  |
      | Transaction Reference 20        | PACS00800109           |
      | Active/Inactive                 | Active                 |
      | Status                          | New                    |
      | Date From                       | 02/10/2023             |
      | Amount Between                  | 1000                   |
      | Requester Account Number - IBAN | DE21500105170123456789 |
      | Receiver Account Number - IBAN  | CR89370400440532013000 |
      | Requester Name                  | Debtor Name            |
      | Receiver Name                   | Creditor Name          |
      | Sender BIC                      | DEBTORBI               |
      | Receiver BIC                    | CREDITOR               |
      | Third Party BIC                 | EFGHUS44               |
      | Alert ID                        | W%                     |
    And I select value: "EUR – Euro Currency" from dropdown list with name: "AT_TXN_CURRENCY"
    And I filter results by "Realtime Message ID" column with "PACS008_MAPv2_00109" value
    #SNB Attributes CHECK
    And I assert that I can see any element with text "SNB Attributes"
    And I assert that I can see any element with the following texts
      | Transaction Reference 20        |
      | Value Date                      |
      | Amount Between                  |
      | Currency                        |
      | Requester Account Number - IBAN |
      | Receiver Account Number - IBAN  |
      | Requester Name                  |
      | Receiver Name                   |
      | Requester BIC                   |
      | Receiver BIC                    |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I am logging out

    Examples:
      | users |
      | admin |

  Scenario Outline: 2-SNB Attributes test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    #Check search criteria fields
    #SNB Attributes CHECK
    And I am providing and submitting a search criteria on My Alerts:
      | field                           | value                  |
      | Transaction Reference 20        | PACS00800109           |
      | Date From                       | 02/10/2023             |
      | Amount Between                  | 1000                   |
      | Requester Account Number - IBAN | DE21500105170123456789 |
      | Receiver Account Number - IBAN  | CR89370400440532013000 |
      | Requester Name                  | Debtor Name            |
      | Receiver Name                   | Creditor Name          |
      | Sender BIC                      | DEBTORBI               |
      | Receiver BIC                    | CREDITOR               |
      | Third Party BIC                 | EFGHUS44               |
      | Alert ID                        | W%                     |
    And I select value: "EUR – Euro Currency" from dropdown list with name: "AT_TXN_CURRENCY"
    And I filter results by "Realtime Message ID" column with "PACS008_MAPv2_00109" value
    And I assert that I can see any element with text "SNB Attributes"
    And I assert that I can see any element with the following texts
      | Transaction Reference 20        |
      | Value Date                      |
      | Amount Between                  |
      | Currency                        |
      | Requester Account Number - IBAN |
      | Receiver Account Number - IBAN  |
      | Requester Name                  |
      | Receiver Name                   |
      | Requester BIC                   |
      | Receiver BIC                    |
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I am logging out

    Examples:
      | users |
      | admin |

  Scenario: 3-Prepare test message

    When I send messages via SOAP API from files and return with "HIT"
      | NUSUK_AML_TESTDATA_SOAP_2697.xml |

  Scenario Outline: 3-SNB Attributes test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                            |
      | Date From                       | 04/03/2026                       |
      | Requester Name                  | <Requester Name>                 |
      | Receiver Name                   | <Receiver Name>                  |
      | Requester Account Number - IBAN | <Requester Account Number - IBAN>|
      | Receiver Account Number - IBAN  | <Receiver Account Number - IBAN> |
      | Amount Between                  | <Amount Between>                 |
      | Unique Message Reference        | NoeInd#2697                      |
    And I select value: "PLN – Zloty" from dropdown list with name: "AT_TXN_CURRENCY"
    Then I select the first not locked Wlm Alert on the All Alerts Page
     And I wait for end of the processing
#    MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I am logging out

    Examples:
      | users | Requester Name                                                                                                                               | Requester Account Number - IBAN    | Receiver Name                                                                                                                                | Receiver Account Number - IBAN     | Amount Between     |
      | admin | ABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJ | 1234567890123456789012345678901234 | ABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJ | AMLMSWIFTAcc9999999999999999999999 | 1234567890123456.56|

  Scenario Outline: 4-SNB Attributes test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I am providing and submitting a search criteria on My Alerts:
      | field                           | value                            |
      | Date From                       | 04/03/2026                       |
      | Requester Name                  | <Requester Name>                 |
      | Receiver Name                   | <Receiver Name>                  |
      | Requester Account Number - IBAN | <Requester Account Number - IBAN>|
      | Receiver Account Number - IBAN  | <Receiver Account Number - IBAN> |
      | Amount Between                  | <Amount Between>                 |
      | Unique Message Reference        | NoeInd#2697                      |
    And I select value: "PLN – Zloty" from dropdown list with name: "AT_TXN_CURRENCY"
    Then I select the first not locked Wlm Alert on the All Alerts Page
    Then I am logging out

    Examples:
      | users | Requester Name                                                                                                                               | Requester Account Number - IBAN    | Receiver Name                                                                                                                                | Receiver Account Number - IBAN     | Amount Between     |
      | admin | ABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJ | 1234567890123456789012345678901234 | ABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJ | AMLMSWIFTAcc9999999999999999999999 | 1234567890123456.56|