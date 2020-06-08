#mvn clean verify -Dtags="@13" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@13
@AML
@SMBDProcessing

Feature: 13 Generate an AML alert on Nordea's SMBD configuration

  Background:
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"

  @13-1
  @NetReveal
  @P1
  @OpenJDK
  @AlertCreation
  @TimeBased
  @Functional
  Scenario: 13-1 Generate a tagged AML Alert on time based scenario
    Given I have the information about a Transaction made on Account of a Customer in the DB
      | CUSTOMER_SOURCE_UNIQUE_ID      | ACCOUNT_SOURCE_UNIQUE_ID       |
      | EBE000320-535_UQ_CUST_CB01d_01 | EBE000320-535_UQ_ACCT_CB01d_01 |
    Then I assert that jobs are finished and I am able to see following detection in SMBD_detection DB table
      | CHECK_NAME                                                   | VIEW_ID                        | CHECK_TIME_PERIOD | VALID |
      | CB01d Transactions to or from countries known for corruption | EBE000320-535_UQ_ACCT_CB01d_01 | Weekly            | 1     |
    And I assert that Customer with ID "EBE000320-535_UQ_CUST_CB01d_01" have following alert:
      | Source system | Alert Reason                                                 |
      | SM            | CB01d Transactions to or from countries known for corruption |
    When I search for the customer: "EBE000320-535_RF_CUST_CB01d_01" and I click on the value in Name column to go to EIM: Customer screen
    And I open the Alerts tab
    And I click on the Alert Identifier value with description "CB01" to open alert displayed on the list
    Then I assert that I can see the following detection in Alert Score section on AML Alert Details screen:
      | Time Period | Scenario Name                                                | Account ID                     |
      | Weekly      | CB01d Transactions to or from countries known for corruption | EBE000320-535_RF_ACCT_CB01d_01 |
    When I click on view hyperlink in Contributing Transactions column next to detection details on AML Alert Details screen
    Then I assert that the Contributing Transactions section gets populated with following transactions on AML Alert Details screen:
      | Transaction ID                           | Linked As | Unlink |
      | EBE000320-535-TX20161007000000-CB01d-1.1 |           |        |
    When I click on Link transactions to current alert icon on AML Alert Details screen
    Then I assert that Linked As value is changed to "Evidence" on AML Alert Details screen
    When I click on Unlink Transaction From Alert icon on AML Alert Details screen
    Then I assert that the transaction is described by initial values on AML Alert Details screen
      | Transaction ID                           | Linked As | Unlink |
      | EBE000320-535-TX20161007000000-CB01d-1.1 |           |        |
    And I am on Main Menu
    And I log out

  @13-2
  @NetReveal
  @OpenJDK
  @P1
  @AlertCreation
  @FETR
  @Functional
  Scenario: 13-2 Generate a tagged AML Alert on FETR scenario
    Given I have the information about a Transaction made on Account of a Customer in the DB
      | CUSTOMER_SOURCE_UNIQUE_ID     | ACCOUNT_SOURCE_UNIQUE_ID      |
      | EBE000320-535_UQ_CUST_CB04_01 | EBE000320-535_UQ_ACCT_CB04_01 |
    Then I assert that jobs are finished and I am able to see following detection in SMBD_detection DB table
      | CHECK_NAME                                                                       | VIEW_ID                       | CHECK_TIME_PERIOD | VALID |
      | CB04 Large cross border transaction to or from a new country compared to history | EBE000320-535_UQ_ACCT_CB04_01 | ForEachRecord     | 1     |
    And I assert that Customer with ID "EBE000320-535_UQ_CUST_CB04_01" have following alert:
      | Source system | Alert Reason                                                                     |
      | SM            | CB04 Large cross border transaction to or from a new country compared to history |
    When I search for the customer: "EBE000320-535_RF_CUST_CB04_01" and I click on the value in Name column to go to EIM: Customer screen
    And I open the Alerts tab
    And I click on the Alert Identifier value with description "CB04" to open alert displayed on the list
    Then I assert that I can see the following detection in Alert Score section on AML Alert Details screen:
      | Time Period   | Scenario Name                                                                    | Account ID                    |
      | ForEachRecord | CB04 Large cross border transaction to or from a new country compared to history | EBE000320-535_RF_ACCT_CB04_01 |
    When I click on view hyperlink in Contributing Transactions column next to detection details on AML Alert Details screen
    Then I assert that the Contributing Transactions section gets populated with following transactions on AML Alert Details screen:
      | Transaction ID                          | Linked As | Unlink |
      | EBE000320-535-TX20161007000000-CB04-1.2 | Automatic |        |
    When I click on Link transactions to current alert icon on AML Alert Details screen
    Then I assert that the transaction is described by initial values on AML Alert Details screen
      | Transaction ID                          | Linked As | Unlink |
      | EBE000320-535-TX20161007000000-CB04-1.2 | Automatic |        |
    And I am on Main Menu
    And I log out