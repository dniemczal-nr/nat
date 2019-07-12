#mvn clean verify -Dtags="@SMBD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0422

@NetReveal
@SMBD

Feature: Generating the TM alert via SMBD custom configuration for Nordea

  Background:
#    Given I have the information about a Transaction made on Account of a Customer in the DB
#      | CUSTOMER_SOURCE_UNIQUE_ID      | ACCOUNT_SOURCE_UNIQUE_ID       |
#      | EBE000320-535_UQ_CUST_CB01d_01 | EBE000320-535_UQ_ACCT_CB01d_01 |
#      | EBE000320-535_UQ_CUST_CB04_01  | EBE000320-535_UQ_ACCT_CB04_01  |
#    When I put "TRANSACTIONS_20160930.txt" and "TRANSACTIONS_20160927.txt" from "smbdTest" into SMBD acquisition folder
#    And I put "profiling_detection_ff.sh" from "smbdTest" into bin directory
#    And I start the "profiling_detection_ff.sh" script via command line, in the bin directory
#    Then Jobs are finished and I am able to see following detection in SMBD_detection DB table
#      | CHECK_NAME                                                                       | VIEW_ID                        | CHECK_TIME_PERIOD | VALID |
#      | CB01d Transactions to or from countries known for corruption                     | EBE000320-535_UQ_ACCT_CB01d_01 | Weekly            | 1     |
#      | CB04 Large cross border transaction to or from a new country compared to history | EBE000320-535_UQ_ACCT_CB04_01  | ForEachRecord     | 1     |
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"

  Scenario: Generate an AML Alert for time based (Weekly) scenario
#    When I search for the customer: "EBE000320-535_RF_CUST_CB01d_01" and I click on the value in Name column to go to EIM: Customer screen
    When I search for the customer: "EBE000320-535_RF_CUST_CB01b_02" and I click on the value in Name column to go to EIM: Customer screen
    And I open the Alerts tab
#    And I click on the Alert Identifier value with description "CB01d" to open alert displayed on the list
    And I click on the Alert Identifier value with description "CB01c" to open alert displayed on the list
    Then I can see the following detection in Alert Score section:
      | Time Period | Scenario Name                                                                        | Account ID                     |
#      | Weekly        | CB01d Transactions to or from countries known for corruption                     | EBE000320-535_RF_ACCT_CB01d_01 |
      | Weekly      | CB01c Transactions to or from sanctioned countries or countries with close proximity | EBE000320-535_RF_ACCT_CB01b_02 |
    When I click on view hyperlink in Contributing Transactions column next to detection details
    Then The Contributing Transactions section gets populated with following transactions:
      | Transaction ID                           | Linked As | Unlink |
#      | EBE000320-535-TX20160930000000-CB01d-1.1 |           |        |
      | EBE000320-535-TX20160928000000-CB01b-2.1 |           |        |
    When I click on Link transactions to current alert icon
    Then Linked As value is changed to "Evidence"
    And In Unlink column an Unlink Transaction From Alert icon is displayed
    When I click on Unlink Transaction From Alert icon
    Then The transaction is described by initial values
      | Transaction ID                           | Linked As | Unlink |
 #      | EBE000320-535-TX20160930000000-CB01d-1.1 |           |        |
      | EBE000320-535-TX20160928000000-CB01b-2.1 |           |        |

#  Scenario: Generate an AML Alert for For Each Transaction Record scenario
#    And I search for the customer: "EBE000320-535_RF_CUST_CB04_01" and I click on the value in Name column to go to EIM: Customer screen
#    And I open the Alerts tab
#    And I click on the Alert Identifier value with description "CB04" to open alert displayed on the list
#    Then I can see the following detection in Alert Score section:
#      | Time Period   | Scenario Name                                                                    | Account ID                    |
#      | ForEachRecord | CB04 Large cross border transaction to or from a new country compared to history | EBE000320-535_RF_ACCT_CB04_01 |
#    When I click on view hyperlink in Contributing Transactions column next to detection details
#    Then The Contributing Transactions section gets populated with following transactions:
#      | Transaction ID                          | Linked As | Unlink |
#      | EBE000320-535-TX20160930000000-CB04-1.2 | Automatic |        |
#    When I click on Link transactions to current alert icon
#    Then The transaction is described by initial values
#      | Transaction ID                          | Linked As | Unlink |
#      | EBE000320-535-TX20160930000000-CB04-1.2 | Automatic |        |
