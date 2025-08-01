#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1575 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev2.ui.1.fs.caws.local -Dapplication.port=9080 -Dapplication.environment=snb_dev293

@Background
@SSSMP1VUIO-1575

@snb_apps_93
@snb_apps_93_1.9.0
@snb_apps_93_003

 Feature: SSSMP1VUIO-1575 SWIFT Message then make a search first on All Alerts, then on My Alerts

    Background:
        Given I open NetReveal Environment
        When I prepare a raw WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-1575_SWIFTMessage.xml"
        And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
        And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"

   #Scenario: Prepare test message
   #  When I prepare a raw WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-1575_SWIFTMessage.xml"
   #  And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
   #  And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
#
   Scenario Outline: Verify I can login and access to all alerts page, make a search, assign an alert, then search for it on My Alerts
     When I log into NetReveal as "<users>"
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
     And I filter results by "Type/Sub-Type" column with "Payment Operations" value
     Then I select the first not locked Wlm Alert on the All Alerts Page
        #Assigning an alert to be able to find it in My Active Alerts
     And I select key action type: "Assign"
     And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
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


