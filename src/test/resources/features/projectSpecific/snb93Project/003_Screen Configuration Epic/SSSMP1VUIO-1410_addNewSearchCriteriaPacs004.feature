#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1410 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-1410
@snb_apps_93_1.7.0
@snb_apps_93_003
@falseNegative

Feature: SSSMP1VUIO-1410-Ensure Pacs004 search criteria are added and mapped correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare an unique WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-1410_Pacs004MessageSearchCriteria.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/1410mxMessage.xml.out"
    And I read the checks from the response file and confirm HIT for unique message Id in file "testFiles/MxMessages/sanity/messages/1410mxMessage.xml.out"
    And I remember the transaction ID associated with unique message ID from the response file "testFiles/MxMessages/sanity/messages/1410mxMessage.xml.out"

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                |
      | Transaction Reference 20        | PACS00400111%         |
      | Requester Account Number - IBAN | DEBTOR-ACCOUNT-001   |
      | Receiver Account Number - IBAN  | CREDITOR-ACCOUNT-001 |
      | Requester Name                  | Debtor Bank Name     |
      | Receiver Name                   | Creditor Bank Name   |
      | Sender BIC                      | DEBTBICX             |
      | Receiver BIC                    | CREDTICX             |
      | Active/Inactive                 | Active               |
      | Status                          | New                  |
      | Alert ID                        | W%                   |
      | Message ID                      | remembered           |
    And I filter results by "Realtime Message ID" column with "PACS004_MAP_00111%" value
#    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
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
    And I wait here for: "5" seconds
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | users |
      | admin |

  Scenario Outline: 2-SNB Attributes test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I click element by id: "SNB_WLM_MyAlertsSearchtab"
    #Check search criteria fields
    And I maximise SEARCH MY ALERTS section
    And I am providing and submitting a search criteria on My Alerts:
    #SNB Attributes CHECK
      | field                           | value                |
      | Transaction Reference 20        | PACS00400111         |
      | Requester Account Number - IBAN | DEBTOR-ACCOUNT-001   |
      | Receiver Account Number - IBAN  | CREDITOR-ACCOUNT-001 |
      | Requester Name                  | Debtor Bank Name     |
      | Receiver Name                   | Creditor Bank Name   |
      | Sender BIC                      | DEBTBICX             |
      | Receiver BIC                    | CREDTICX             |
      | Alert ID                        | W%                   |
#    And I click button with label: "Search"
    And I filter results by "Realtime Message ID" column with "PACS004_MAP_00111%" value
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

    Examples:
      | users |
      | admin |