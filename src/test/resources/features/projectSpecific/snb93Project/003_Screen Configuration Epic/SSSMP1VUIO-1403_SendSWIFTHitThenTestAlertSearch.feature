#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1403 -Dheadless=false


@SSSMP1VUIO-1403

@snb_apps_93
@snb_apps_93_1.9.0
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-1403/1762 SWIFT/SARIE Message verify if required field are getting populate on All Alerts, then on My Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify I can login and access to all alerts page, make a search, assign an alert, then search for it on My Alerts. SSSMP1VUIO-1844 Test SWIFT-IN AGS.

    When I prepare a raw WLM TF message from SVN file "<XML Message>"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                             |
      | Alert ID                        | %W%                               |
      | Unique Message Reference        | <Message ID>                      |
      | Transaction Reference 20        | <Transaction Reference 20>        |
      | Transaction Reference 21        | <Transaction Reference 21>        |
      | Value Date                      | <Value Date>                      |
      | Message Direction               | <Direction>                       |
      | Amount Between                  | <Amount>                          |
      | Currency                        | <Currency> – United States Dollar |
      | Requester Account Number - IBAN | <Requester Account Number>        |
      | Receiver Account Number - IBAN  | <Receiver Account Number>         |
      | Requester Name                  | <Requester Name>                  |
      | Receiver Name                   | <Receiver Name>                   |
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I assert that the following fields are present with their values in Message Details Panel on Alert Details Page:
      | field                         | value                      |
      | Transaction Reference         | <Transaction Reference 20> |
      | Related Transaction Reference | <Transaction Reference 21> |
      | Receiver BIC                  | <Receiver BIC>             |
      | Sender BIC                    | <Sender BIC>               |
      | Message Type                  | 103                        |
      | Value Date                    | <Value Date>               |
      | Amount                        | <Amount>                   |
      | Currency                      | <Currency>                 |
      | I/O                           | <Direction>                |
        #Assigning an alert to be able to find it in My Active Alerts
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "<Domain Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I am providing and submitting a search criteria on My Alerts:
      | field                           | value                             |
      | Alert ID                        | %W%                               |
      | Unique Message Reference        | <Message ID>                      |
      | Transaction Reference 20        | <Transaction Reference 20>        |
      | Transaction Reference 21        | <Transaction Reference 21>        |
      | Value Date                      | <Value Date>                      |
      | Message Direction               | <Direction>                       |
      | Amount Between                  | <Amount>                          |
      | Currency                        | <Currency> – United States Dollar |
      | Requester Account Number - IBAN | <Requester Account Number>        |
      | Receiver Account Number - IBAN  | <Receiver Account Number>         |
      | Requester Name                  | <Requester Name>                  |
      | Receiver Name                   | <Receiver Name>                   |
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I am logging out
#
#
    Examples:
      | XML Message                      | Domain Group                  | Message ID     | Transaction Reference 20 | Transaction Reference 21 | Value Date | Direction | Receiver BIC | Sender BIC | Amount       | Currency | Requester Name | Receiver Name | Requester Account Number      | Receiver Account Number      |
      | SSSMP1VUIO-1575_SWIFTMessage.xml | Compliance Investigator Group | #12#2#3#4#1575 | SSSMP1VUIO-1575-20       | SSSMP1VUIO-1575-21       | 16/07/2015 | I         | BNLIITR1     | AIBKIT20   | 3,823,647.52 | USD      | %Sadd%         | Os%           | IR%                           | GB%                          |
      | SSSMP1VUIO-1762_SARIEMessage.xml | AML Investigator Group        | SARIEMT#AML    | Transaction Reference 20 | Transaction Reference 21 | 19/05/2026 | I         | RECEIVBI     | SENDERBI   | 150,000      | USD      | Requester Name | Receiver Name | Requester Account Number IBAN | Receiver Account Number IBAN |


  Scenario Outline: SSSMP1VUIO-1844 Test SWIFT-PE-IN AGS and that alert screen populates as expected. Prepare SWIFT-PE-IN test message Alert
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML Message> |

  # SSSMP1VUIO-1844 Test SWIFT-PE-IN AGS and that alert screen populates as expected
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                             |
      | Alert ID                        | %W%                               |
      | Unique Message Reference        | <Message ID>                      |
      | Transaction Reference 20        | <Transaction Reference 20>        |
      | Transaction Reference 21        | <Transaction Reference 21>        |
      | Value Date                      | <Value Date>                      |
      | Message Direction               | <Direction>                       |
      | Amount Between                  | <Amount>                          |
      | Currency                        | <Currency> – United States Dollar |
      | Requester Account Number - IBAN | <Requester Account Number>        |
      | Receiver Account Number - IBAN  | <Receiver Account Number>         |
      | Requester Name                  | <Requester Name>                  |
      | Receiver Name                   | <Receiver Name>                   |
    And I select the first not locked Wlm Alert on the All Alerts Page

    Then I assert that the following fields are present with their values in Message Details Panel on Alert Details Page:
      | field                         | value                      |
      | Transaction Reference         | <Transaction Reference 20> |
      | Related Transaction Reference | <Transaction Reference 21> |
      | Receiver BIC                  | <Receiver BIC>             |
      | Sender BIC                    | <Sender BIC>               |
      | Message Type                  | 103                        |
      | Value Date                    | <Value Date>               |
      | Amount                        | <Amount>                   |
      | Currency                      | <Currency>                 |
      | I/O                           | <Direction>                |
    Then I am logging out

    Examples:
      | XML Message                           | Message ID              | Transaction Reference 20 | Transaction Reference 21 | Value Date | Direction | Receiver BIC | Sender BIC | Amount       | Currency | Requester Name | Receiver Name | Requester Account Number      | Receiver Account Number      |
      | SSSMP1VUIO-1844_testMessage_SOAP.xml  | SSSMP1VUIO-1844_#1#2#3# | SSSMP1VUIO-1844-20       | SSSMP1VUIO-1844-21       | 16/07/2015 | I         | BNLIITR1     | AIBKIT20   | 3,823,647.52 | USD      | %Sadd%         | Os%           | IR%                           | GB%                          |
      | SSSMP1VUIO-1762_SARIEMessage_SOAP.xml | SARIEMT#AML             | Transaction Reference 20 | Transaction Reference 21 | 19/05/2026 | I         | RECEIVBI     | SENDERBI   | 150,000      | USD      | Requester Name | Receiver Name | Requester Account Number IBAN | Receiver Account Number IBAN |
