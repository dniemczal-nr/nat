#mvn clean verify -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Tests changes on Alert Details screen - operation summary

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @ignore
  @FromAXAWithLove
  @TESTAUTOAI-301
  @AXAGC-187
  Scenario: Check content of Operation Summary tab on Alert Details screen - operation summary
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts screen
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am searching for alert that has linked operation ID on All Alerts page
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    When I click on first operation ID link on Alert Details page
    Then I assert that the screen ID of the page contains: "INS__iOperationSummaryDetails"
    And I assert that dropdown contains option with text on Operation Summary page
      | drop down name   | drop down option |
      | Create New Case  | AML - Insurance  |
      | Create New Alert | AML - Insurance  |
    And I assert that dropdown does not contain option with text on Operation Summary page
      | drop down name             | drop down option |
      | Go back to Alert->Subjects | Counterparties   |
      | Go back to Alert->Entities | Cards            |
      | Go back to Alert->Entities | Accounts         |
      | Go back to Alert->Entities | Transactions     |
      | Go back to Alert->Entities | CB Transactions  |
    And I assert that the fields for Operation Summary tab on Operation Summary Details page are:
      | Summary For:       |
      | Customer:          |
      | Date of Birth:     |
      | Customer ID:       |
      | Policy ID:         |
      | Operation Type:    |
      | Operation Channel: |
      | Base Amount:       |
      | Currency:          |
      | Original Amount:   |
      | Original Currency: |
      | OrgUnit Code:      |
      | Branch ID:         |
      | Account Number:    |
      | Credit or Debit?:  |
      | IBAN:              |
      | BIC:               |
      | Foreign Flag:      |
      | Intermediary ID:   |
      | Payment Method:    |
      | Source of Funds:   |
    And I am on Main Menu
    And I am logging out

  @FromAXAWithLove
  @TESTAUTOAI-302
  @AXAGC-187
  Scenario: Check content of Alerts tab on Alert Details screen - operation summary
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts screen
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am searching for alert that has linked operation ID on All Alerts page
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    When I click on first operation ID link on Alert Details page
    Then I assert that the screen ID of the page contains: "INS__iOperationSummaryDetails"
    When I go to Alerts tab on Operation Summary Details page
    Then I assert that the screen ID of the page contains: "INS_OperationAlertDetails"
    And I assert that section Alerts List is present on Operation Alert Details page
    And I assert that dropdown contains option with text on Operation Alert Details page
      | drop down name                 | drop down option |
      | Create New Case                | AML - Insurance  |
      | Create New Alert               | AML - Insurance  |
      | Link alert(s) to a new case    | AML - Insurance  |
      | Create an Alert on Transaction | AML - Insurance  |
    And I assert that dropdown does not contain option with text on Operation Alert Details page
      | drop down name             | drop down option |
      | Go back to Alert->Subjects | Counterparties   |
      | Go back to Alert->Entities | Cards            |
      | Go back to Alert->Entities | Accounts         |
      | Go back to Alert->Entities | Transactions     |
      | Go back to Alert->Entities | CB Transactions  |
    And I assert that the fields for Alerts tab on Operation Alert Details page are:
      | Alerts For:    |
      | Customer:      |
      | Date of Birth: |
    And I am on Main Menu
    And I am logging out

  @ignore
  @FromAXAWithLove
  @TESTAUTOAI-303
  @AXAGC-187
  Scenario: Check content of Cases tab on Alert Details screen - operation summary
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts screen
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am searching for alert that has linked operation ID on All Alerts page
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    When I click on first operation ID link on Alert Details page
    Then I assert that the screen ID of the page contains: "INS__iOperationSummaryDetails"
    When I go to Cases tab on Operation Summary Details page
    Then I assert that the screen ID of the page contains: "INS_OperationCaseDetails"
    And I assert that section Cases List is present on Operation Case Details page
    And I assert that dropdown contains option with text on Operation Case Details page
      | drop down name                        | drop down option |
      | Create New Case                       | AML - Insurance  |
      | Create New Alert                      | AML - Insurance  |
      | Create a new Case on this transaction | AML - Insurance  |
    And I assert that dropdown does not contain option with text on Operation Case Details page
      | drop down name             | drop down option |
      | Go back to Alert->Subjects | Counterparties   |
      | Go back to Alert->Entities | Cards            |
      | Go back to Alert->Entities | Accounts         |
      | Go back to Alert->Entities | Transactions     |
      | Go back to Alert->Entities | CB Transactions  |
    And I assert that the fields for Cases tab on Operation Case Details page are:
      | Cases For:     |
      | Customer:      |
      | Date of Birth: |
    And I am on Main Menu
    And I am logging out

  @FistfulOfCommits
  @TESTAUTOAI-318
  @AXAGC-225
  Scenario: Check content of Operation Summary tab on Alert Details screen - operation summary
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts screen
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am providing and submitting a search criteria on All Alerts:
      | field         | value           |
      | Date From     | 01/10/2009      |
      | Type/Sub-Type | AML - Insurance |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that there are tabs with below labels on Alert Details page:
      | Subject Details   |
      | Customer Policies |
    And I am on Main Menu
    And I am logging out