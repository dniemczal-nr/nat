#mvn clean verify -Dtags="@TESTAUTOAI-300" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Tests changes on All Alerts screen

  Background:
    Given I open NetReveal Environment

  @FromAXAWithLove
  @TestCaseId:TESTAUTOAI-300
  @AXAGC-187
  Scenario: Check if drop downs items are added correctly on All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the title of the page contains: "INS: Search Alerts"
    And I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I assert that dropdown contains option with text on All Alerts page
      | dropdown name               | dropdown option |
      | Create New Case             | AML - Insurance |
      | Create New Alert            | AML - Insurance |
      | Type/Sub-Type               | AML - Insurance |
      | Link alert(s) to a new case | AML - Insurance |
#      | Organization Unit           | Europe             | - waiting for data
    And I assert that fields on All Alerts page are:
      | Policy Holder Name |
      | Policy ID          |
      | Party Type         |
    And I assert that elements are displayed on list table on All Alerts page:
      | Party Type |
      | Compare    |
    And I log out

  @FromAXAWithLove
  @TestCaseId:TESTAUTOAI-316
  @AXAGC-187
  Scenario: Check if customer details page entered from Alert Details page has implemented changes
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    And I search for customer that has highest number of operations on Customer Search page
    And I click on first customer name link on Customer Search page
    Then I assert that the screen ID of the page contains: "INS__PersonalCustomerSummary"
    When I select "Operations" tab on Personal Customer Summary screen
    Then I assert that the screen ID of the page contains: "INS_Customer_OpsPersonal"
    And I assert that following tabs are present on Customer Operations Personal page:
      | Summary      |
      | Alerts       |
      | Content      |
      | Subjects     |
      | CDD Risk     |
      | Exemptions   |
      | Monitors     |
      | Events       |
      | Audit Log    |
      | Web Events   |
      | Applications |
      | Network      |
    And I assert that following tabs are not present on Customer Operations Personal page:
      | Transactions    |
      | CB Transactions |
      | Cards           |
      | Accounts        |
    And I assert that values of fields Operations For and Customer Category are in correct format on Customer Operations Personal page
    And I assert that following sections are present on Customer Operations Personal page:
      | Search for Operations |
      | Customer Operations   |
    And I am providing and submitting a search criteria on Customer Operations Personal page:
      | field                       | value      |
      | Operation Date Between From | 01/01/2009 |
    And I assert that section Customer Operations contains following fields or table titles on Customer Operations Personal page:
      | Total Operations Amount Selected        |
      | Total CREDIT Operations Amount Selected |
      | Total DEBIT Operations Amount Selected  |
      | Total Operations Number Selected        |
      | Total CREDIT Operations Number Selected |
      | Total DEBIT Operations Number Selected  |
      | Total operations amount per day         |
      | Number of operations per day            |
      | Role(s)                                 |
      | Policy(ies)                             |
      | Operation Type                          |
      | Payment Method                          |
      | Foreign Operations                      |
      | IBAN                                    |
    And I assert that listed operations have hyperlinks on Customer Operations Personal page
    And I assert that button to export to CSV is present on Customer Operations Personal page
    And I log out

  @FromAXAWithLove
  @TestCaseId:TESTAUTOAI-316
  @AXAGC-1448
  Scenario: Check if customer details page entered from Alert Details page has implemented changes
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    And I search for customer that has highest number of operations on Customer Search page
    And I click on first customer name link on Customer Search page
    Then I assert that the screen ID of the page contains: "INS__PersonalCustomerSummary"
    When I select "Operations" tab on Personal Customer Summary screen
    Then I assert that the screen ID of the page contains: "INS_Customer_OpsPersonal"
    And I assert that following tabs are present on Customer Operations Personal page:
      | Summary      |
      | Alerts       |
      | Content      |
      | Subjects     |
      | CDD Risk     |
      | Exemptions   |
      | Monitors     |
      | Events       |
      | Audit Log    |
      | Applications |
      | Network      |
    And I assert that following tabs are not present on Customer Operations Personal page:
      | Transactions    |
      | CB Transactions |
      | Cards           |
      | Accounts        |
    And I assert that values of fields Operations For and Customer Category are in correct format on Customer Operations Personal page
    And I assert that following sections are present on Customer Operations Personal page:
      | Search for Operations |
      | Customer Operations   |
    And I am providing and submitting a search criteria on Customer Operations Personal page:
      | field                       | value      |
      | Operation Date Between From | 01/01/2009 |
    And I assert that section Customer Operations contains following fields or table titles on Customer Operations Personal page:
      | Total Operations Amount Selected        |
      | Total CREDIT Operations Amount Selected |
      | Total DEBIT Operations Amount Selected  |
      | Total Operations Number Selected        |
      | Total CREDIT Operations Number Selected |
      | Total DEBIT Operations Number Selected  |
      | Total operations amount per day         |
      | Number of operations per day            |
      | Role(s)                                 |
      | Policy(ies)                             |
      | Operation Type                          |
      | Payment Method                          |
      | Foreign Operations                      |
      | IBAN                                    |
    And I assert that listed operations have hyperlinks on Customer Operations Personal page
    And I assert that button to export to CSV is present on Customer Operations Personal page
    And I log out