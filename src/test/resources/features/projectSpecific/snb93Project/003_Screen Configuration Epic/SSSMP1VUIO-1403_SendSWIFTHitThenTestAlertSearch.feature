#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1403 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa.ui.1.fs.caws.local -Dapplication.port=9080 -Dapplication.environment=snb_qa93

@Background
@SSSMP1VUIO-1403

@snb_apps_93
@snb_apps_93_1.9.0
@snb_apps_93_003

Feature: SSSMP1VUIO-1403 SWIFT Message then make a search first on All Alerts, then on My Alerts


  Background:
    Given I open NetReveal Environment


  Scenario Outline: Verify I can login and access to all alerts page, make a search, assign an alert, then search for it on My Alerts. SSSMP1VUIO-1844 Test SWIFT-IN AGS and that alert screen populates as expected

    When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1575_SWIFTMessage.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                      |
      | Alert ID                        | %W%                        |
      | Unique Message Reference        | #12#2#3#4#1575             |
      | Transaction Reference 20        | SSSMP1VUIO-1575-20         |
      | Transaction Reference 21        | SSSMP1VUIO-1575-21         |
      | Value Date                      | 01/05/2009                 |
      | Message Direction               | I                          |
      | Amount Between                  | 10                         |
      | Currency                        | USD – United States Dollar |
      | Requester Account Number - IBAN | IR%                        |
      | Receiver Account Number - IBAN  | GB%                        |
      | Requester Name                  | %Sadd%                     |
      | Receiver Name                   | Os%                        |
    And I filter results by "Type/Sub-Type" column with "Compliance" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I assert that the following fields are present with their values in Message Details Panel on Alert Details Page:
      | field                         | value              |
      | Transaction Reference         | SSSMP1VUIO-1575-20 |
      | Related Transaction Reference | SSSMP1VUIO-1575-21 |
      | Receiver BIC                  | BNLIITR1           |
      | Sender BIC                    | AIBKIT20           |
      | Message Type                  | 103                |
      | Value Date                    | 16/07/2015         |
      | Amount                        | 3,823,647.52       |
      | Currency                      | USD                |
      | I/O                           | I                  |
        #Assigning an alert to be able to find it in My Active Alerts
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I wait here for: "1" seconds
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximise SEARCH MY ALERTS section
    And I am providing and submitting a search criteria on My Alerts:
      | field                           | value                      |
      | Alert ID                        | %W%                        |
      | Unique Message Reference        | #12#2#3#4#1575             |
      | Transaction Reference 20        | SSSMP1VUIO-1575-20         |
      | Transaction Reference 21        | SSSMP1VUIO-1575-21         |
      | Value Date                      | 01/05/2009                 |
      | Message Direction               | I                          |
      | Amount Between                  | 10                         |
      | Currency                        | USD – United States Dollar |
      | Requester Account Number - IBAN | IR%                        |
      | Receiver Account Number - IBAN  | GB%                        |
      | Requester Name                  | %Sadd%                     |
      | Receiver Name                   | Os%                        |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "2" seconds
#
#
    Examples:
      | users  |
      | admin  |

  Scenario: SSSMP1VUIO-1844 Test SWIFT-PE-IN AGS and that alert screen populates as expected. Prepare SWIFT-PE-IN test message Alert
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-1844_testMessage_SOAP.xml |

  Scenario Outline: SSSMP1VUIO-1844 Test SWIFT-PE-IN AGS and that alert screen populates as expected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                      |
      | Alert ID                        | %W%                        |
      | Unique Message Reference        | SSSMP1VUIO-1844_#1#2#3#    |
      | Transaction Reference 20        | SSSMP1VUIO-1844-20         |
      | Transaction Reference 21        | SSSMP1VUIO-1844-21         |
      | Value Date                      | 01/05/2009                 |
      | Message Direction               | I                          |
      | Amount Between                  | 10                         |
      | Currency                        | USD – United States Dollar |
      | Requester Account Number - IBAN | IR%                        |
      | Receiver Account Number - IBAN  | GB%                        |
      | Requester Name                  | %Sadd%                     |
      | Receiver Name                   | Os%                        |
    And I filter results by "Type/Sub-Type" column with "Compliance" value
    And I select the first not locked Wlm Alert on the All Alerts Page
#     Then I should be navigated to the "SNB_WLM_SwiftMTAlertDetailsScreen"
#     And I should see in the "WLM_AlertDetailsMessageDetails_EimInt_v46" section

    Then I assert that the following fields are present with their values in Message Details Panel on Alert Details Page:
      | field                         | value              |
      | Transaction Reference         | SSSMP1VUIO-1844-20 |
      | Related Transaction Reference | SSSMP1VUIO-1844-21 |
      | Receiver BIC                  | BNLIITR1           |
      | Sender BIC                    | AIBKIT20           |
      | Message Type                  | 103                |
      | Value Date                    | 16/07/2015         |
      | Amount                        | 3,823,647.52       |
      | Currency                      | USD                |
      | I/O                           | I                  |


    Examples:
      | users |
      | admin |