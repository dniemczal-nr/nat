#mvn clean verify -Dtags="@SMBD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0422

@NetReveal
@SMBD


Feature: Generating the TM alert via SMBD custom configuration for Nordea

  Scenario: Generating an alert with detection for For Each Transaction Record scenario
    Given I have the information about a Transaction made on Account of a Customer in the DB
      | CUSTOMER_SOURCE_UNIQUE_ID      | ACCOUNT_SOURCE_UNIQUE_ID       |
      | EBE000320-535_UQ_CUST_CB01d_01 | EBE000320-535_UQ_ACCT_CB01d_01 |
    When I put the transaction's "TRANSACTIONS_20160930.txt" from "smbdTest" into SMBD acquisition folder
    And I put "profiling_detection_ff.sh" from "smbdTest" into bin directory
    And I start the "profiling_detection_ff.sh" script via command line, in the bin directory
    Then Jobs are finished and I am able to see following detection in SMBD_detection DB table
      | CHECK_NAME                                                   | VIEW_ID                        | CHECK_TIME_PERIOD | VALID |
      | CB01d Transactions to or from countries known for corruption | EBE000320-535_UQ_ACCT_CB01d_01 | Weekly            | 1     |
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I search for the customer: "EBE000320-535_RF_CUST_CB01d_01" and I click on the value in Name column to go to EIM: Customer screen
    And I open the Alerts tab
    And I click on the Alert Identifier value to open alert displayed on the list with description "CB01d Transactions to or from countries known for corruption"
    Then I can see the following detection in Alert Score section:
      | Time Period | Scenario Name                                                | Account ID                     |
      | Weekly      | CB01d Transactions to or from countries known for corruption | EBE000320-535_RF_ACCT_CB01d_01 |