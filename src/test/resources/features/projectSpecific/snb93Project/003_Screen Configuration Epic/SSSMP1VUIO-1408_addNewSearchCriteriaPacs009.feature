#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1408 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-1408
@snb_apps_93_1.7.0
@snb_apps_93_003

Feature: SSSMP1VUIO-1408-Ensure Pacs009 search criteria are added and mapped correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-1408_Pacs009MessageSearchCriteria.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
    And I wait here for: "2" seconds
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                  |
      | Transaction Reference 20        | PACS00900108           |
      | Active/Inactive                 | Active                 |
      | Status                          | New                    |
      | Date From                       | 02/10/2023             |
      | Amount Between                  | 1000                   |
      | Requester Account Number - IBAN | DE89370400440532013000 |
      | Receiver Account Number - IBAN  | GB29NWBK60161331926819 |
      | Requester Name                  | Debtor Bank Name       |
      | Receiver Name                   | Creditor Bank Name     |
      | Sender BIC                      | DEBTBICX               |
      | Receiver BIC                    | CREDTICX               |
      | Alert ID                        | W%                     |
    And I select value: "EUR – Euro Currency" from dropdown list with name: "AT_TXN_CURRENCY"
    And I click button with label: "Search"
    And I filter results by "Realtime Message ID" column with "PACS009_MAP_00108" value
    And I filter results by "Status" column with "New" value
    #SNB Attributes CHECK
    And I assert that I can see any element with text "SNB Attributes"
    And I assert that I can see any element with the following texts
      | Transaction Reference 20          |
      | Value Date                        |
      | Amount Between                    |
      | Currency                          |
      | Requester Account Number - IBAN   |
      | Receiver Account Number - IBAN    |
      | Requester Name                    |
      | Receiver Name                     |
      | Requester BIC                     |
      | Receiver BIC                      |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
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
    #SNB Attributes CHECK
    And I am providing and submitting a search criteria on My Alerts:
      | field                           | value                  |
      | Transaction Reference 20        | PACS00900108           |
      | Active/Inactive                 | Active                 |
      | Status                          | New                    |
      | Date From                       | 02/10/2023             |
      | Amount Between                  | 1000                   |
      | Requester Account Number - IBAN | DE89370400440532013000 |
      | Receiver Account Number - IBAN  | GB29NWBK60161331926819 |
      | Requester Name                  | Debtor Bank Name       |
      | Receiver Name                   | Creditor Bank Name     |
      | Sender BIC                      | DEBTBICX               |
      | Receiver BIC                    | CREDTICX               |
      | Alert ID                        | W%                     |
#    And I click button with label: "Search"
    And I filter results by "Realtime Message ID" column with "PACS009_MAP_00108" value
    And I assert that I can see any element with text "SNB Attributes"
    And I assert that I can see any element with the following texts
      | Transaction Reference 20          |
      | Value Date                        |
      | Amount Between                    |
      | Currency                          |
      | Requester Account Number - IBAN   |
      | Receiver Account Number - IBAN    |
      | Requester Name                    |
      | Receiver Name                     |
      | Requester BIC                     |
      | Receiver BIC                      |

    Examples:
      | users |
      | admin |