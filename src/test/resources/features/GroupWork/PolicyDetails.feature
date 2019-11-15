#mvn clean verify -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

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

  @TESTAUTOAI-304
  @AXAGC-187
  Scenario:
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts screen
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value           |
      | Date From     | 01/10/2009      |
      | Type/Sub-Type | AML - Insurance |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    When I click on tab Customer Policies on Alert Details page
    And I click on first policy ID link on Alert Details page
    Then I assert that the screen ID of the page contains: "INS_PolicyDetails"
    And I assert that the page contains tabs:
      | Policy Details              |
      | Policy Intermediary Details |
    And I assert that dropdown contains option with text on Policy Details page
      | drop down name   | drop down option |
      | Create New Case  | AML - Insurance  |
      | Create New Alert | AML - Insurance  |
    And I assert that dropdown does not contain option with text on Policy Details page
      | drop down name             | drop down option |
      | Go back to Alert->Subjects | Counterparties   |
      | Go back to Alert->Entities | Cards            |
      | Go back to Alert->Entities | Accounts         |
      | Go back to Alert->Entities | Transactions     |
      | Go back to Alert->Entities | CB Transactions  |
    And I assert that field Primary Customer ID has a hyperlink as value on Policy Details page
    And I assert that for below fields dates are in format DD/MM/YYYY:
      | Surrender Date:                 |
      | Beneficiary Clause Last Update: |
      | Last Value Date:                |
      | Policy Duration:                |
      | Subscription Date:              |
      | Last Reimbursement Date:        |
      | Inception Date:                 |
      | Last Single Premium Date:       |
      | Last Advance Date:              |
      | Last Withdrawal Date:           |

  @TESTAUTOAI-305
  @AXAGC-187
  Scenario:
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts screen
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value           |
      | Date From     | 01/10/2009      |
      | Type/Sub-Type | AML - Insurance |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    When I click on tab Customer Policies on Alert Details page
    And I click on first policy ID link on Alert Details page
    Then I assert that the screen ID of the page contains: "INS_PolicyDetails"
    When I click on tab Policy Intermediary Details on Policy Details page
    And I assert that dropdown contains option with text on Policy Details page
      | drop down name   | drop down option |
      | Create New Case  | AML - Insurance  |
      | Create New Alert | AML - Insurance  |
    And I assert that dropdown does not contain option with text on Policy Details page
      | drop down name             | drop down option |
      | Go back to Alert->Subjects | Counterparties   |
      | Go back to Alert->Entities | Cards            |
      | Go back to Alert->Entities | Accounts         |
      | Go back to Alert->Entities | Transactions     |
      | Go back to Alert->Entities | CB Transactions  |
    And I assert that Policy Intermediary Details tab is a second tab in that section on Policy Details page
    And I assert that field "Intermediary Institution Name:" has a hyperlink as value on Policy Details page

  @TESTAUTOAI-305
  @AXAGC-187
  Scenario Outline:
    When I open menu item: "Back Office->Policies"
    Then I assert that the screen ID of the page contains: "INS_PolicySearch"
    When I go to details of policy from first row on Policy Search page
    Then I assert that the screen ID of the page contains: "INS_PolicyDetails"
    And I assert that "<tab name>" is "<no. in order>" in order for section "<section name>" on Policy Details page
    Examples:
      | tab name                | no. in order | section name    |
      | Operations              | 1            | Operations List |
      | Beneficiary List        | 2            | Operations List |
      | Policy Operations       | 3            | Operations List |
      | Policy Current Monitors | 2            | Policy Monitor  |