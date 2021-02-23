#mvn clean verify -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-303" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Tests changes for Alert Details -> Policy Details

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @FromAXAWithLove
  @TestCaseId:TESTAUTOAI-304
  @AXAGC-187
  Scenario: Checking correct display of tabs, dropdowns, dates format for Policy Details screen
    When I open menu item: "Back Office->Policies"
    Then I assert that the screen ID of the page contains: "INS_PolicySearch"
    When I go to details of policy that has all date fields filled on Policy Search page
    Then I assert that the screen ID of the page contains: "INS_PolicyDetails"
    And I assert that the Policy Details page contains tabs:
      | Policy Details              |
      | Policy Intermediary Details |
    And I assert that dropdown contains option with text on Policy Details page
      | dropdown name    | dropdown option |
      | Create New Case  | AML - Insurance |
      | Create New Alert | AML - Insurance |
    And I assert that dropdown does not contain option with text on Policy Details page
      | dropdown name              | dropdown option |
      | Go back to Alert->Subjects | Counterparties  |
      | Go back to Alert->Entities | Cards           |
      | Go back to Alert->Entities | Accounts        |
      | Go back to Alert->Entities | Transactions    |
      | Go back to Alert->Entities | CB Transactions |
    And I assert that field Primary Customer ID has a hyperlink as value on Policy Details page
    And I assert that for below fields dates are in format DD/MM/YYYY:
      | Surrender Date                 |
      | Beneficiary Clause Last Update |
      | Last Value Date                |
      | Subscription Date              |
      | Last Reimbursement Date        |
      | Inception Date                 |
      | Last Single Premium Date       |
      | Last Advance Date              |
      | Last Withdrawal Date           |
    And I log out

  @FromAXAWithLove
  @TestCaseId:TESTAUTOAI-305
  @AXAGC-187
  Scenario: Checking if Policy Intermediary Details is a second tab in order and if Intermediary Institution Name has a hyperlink as value
    When I open menu item: "Back Office->Policies"
    Then I assert that the screen ID of the page contains: "INS_PolicySearch"
    When I go to details of policy that has also intermediary institution linked on Policy Search page
    Then I assert that the screen ID of the page contains: "INS_PolicyDetails"
    When I click on tab Policy Intermediary Details on Policy Details page
    Then I assert that dropdown contains option with text on Policy Details page
      | dropdown name    | dropdown option |
      | Create New Case  | AML - Insurance |
      | Create New Alert | AML - Insurance |
    And I assert that dropdown does not contain option with text on Policy Details page
      | dropdown name              | dropdown option |
      | Go back to Alert->Subjects | Counterparties  |
      | Go back to Alert->Entities | Cards           |
      | Go back to Alert->Entities | Accounts        |
      | Go back to Alert->Entities | Transactions    |
      | Go back to Alert->Entities | CB Transactions |
    And I assert that Policy Intermediary Details tab is a second tab in that section on Policy Details page
    And I assert that field "Intermediary Institution Name" has a hyperlink as value on Policy Details page
    And I log out

  @FromAXAWithLove
  @FistfulOfCommits
  @TestCaseId:TESTAUTOAI-306
  @AXAGC-187
  @AXAGC-303
  Scenario: Checking placement of sections, tabs. Checking if Hint field contains correct text on Policy Details page
    When I open menu item: "Back Office->Policies"
    Then I assert that the screen ID of the page contains: "INS_PolicySearch"
    When I go to details of policy from first row on Policy Search page
    Then I assert that the screen ID of the page contains: "INS_PolicyDetails"
    When I go to tab with label "Policy Intermediary Details" on Policy Details page
    Then I assert that section Monitor Policy is placed at the bottom of Policy Details page
    And I assert that placement order of tab for section is equal to on Policy Details page
      | tab name                | no. in order | section name    |
      | Operations              | 1            | Operations List |
      | Beneficiary List        | 2            | Operations List |
      | Policy Operations       | 3            | Operations List |
      | Policy Current Monitors | 2            | Policy Monitor  |
    And I assert that field Hint contains following text on Policy Details page:
      | To remove monitor, set the New Expiry Date to the current date/time.     |
      | To add or extend monitor, set the New Expiry Date to a future date/time. |
    And I log out

  @FromAXAWithLove
  @TestCaseId:TESTAUTOAI-307
  @AXAGC-187
  Scenario: Checking placement order for Operations List section, presence of Policy Operations section and is Operation ID displayed as link on Policy Details Page
    When I open menu item: "Back Office->Policies"
    Then I assert that the screen ID of the page contains: "INS_PolicySearch"
    When I go to details of policy that is linked to operation on Policy Search Page
    Then I assert that the screen ID of the page contains: "INS_PolicyDetails"
    When I go to tab with label "Policy Intermediary Details" on Policy Details page
    Then I assert that placement order of tab for section is equal to on Policy Details page
      | tab name          | no. in order | section name    |
      | Policy Operations | 3            | Operations List |
    When I go to tab with label "Policy Operations" on Policy Details page
    Then I assert that Policy Operations section is present on Policy Details page
    And I assert that value in column Operation ID inside Policy Operations section has link on Policy Details Page
    And I log out

  @GoldenGoal
  @TestCaseId:TESTAUTOAI-493
  @AXAGC-1347
  Scenario: Checking if Policy can be found by the Surrendered status on Policy Search Screen
    When I open menu item: "Back Office->Policies"
    Then I assert that the screen ID of the page contains: "INS_PolicySearch"
    When I provide and submit a search criteria on Policy Search page:
      | field          | value       |
      | Policy Number  | %0%         |
      | Policy Status  | Surrendered |
      | Inception date | 01/12/2010  |
    And I go to details of policy from first row on Policy Search page
    Then I assert that the screen ID of the page contains: "INS_PolicyDetails"
    And I log out