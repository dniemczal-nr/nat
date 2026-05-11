#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

#@Visa_WFA_MASS @Visa_WFA_TF @Visa_Regression @Visa_B2BC @Visa_WLM_PS_Alert_MassAction
Feature: Verify WLM Payment Screening Reopen Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_cba_01"
    When I perform the complete alert creation for "2" alerts using adhoc lookup with the following fields:
      | field                 | value                |
      | Processing Group      | WLM Processing Group |
      | Data Source           | PaymentB2BC          |
      | sanctionscheckenabled | Y                    |
      | screeningchannel      | RT                   |
      | messageinstructions   | Anthony George CENCI |
    And I am logging out
    And I log into NetReveal as "test_b2bc_sm_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | B2BC                  |
    And I am searching for all alerts created today
    And I select multiple Alerts raised by Mass Action on All Alerts

#  @Outline_WlmPsMass3
  Scenario Outline: <Jira Id> Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    When I perform "Ready" to "RFI Raised" mass action on selected alerts
      | Key          | Value                |
      | Organization | <Organization>       |
      | Alert Type   | <Alert Type>         |
      | Reason       | Information Required |
    And I change alert status from "RFI Raised" to "<From Status>" on Payment Screening Alert Details page
      | Key                    | Value                      |
      | Is Maker For 2nd Level | <Is Maker For 2nd Level>   |
      | Second User            | test_b2bc_sm_02            |
      | Outcome                | <Outcome For Prerequisite> |
      | Is Document Required   | True                       |
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | <Organization>        |
    And I am searching for all alerts created today
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    Examples:
      | Jira Id    | From Status      | To Status        | Organization | Alert Type             | Action       | Reason                            | Comment      | Outcome For Prerequisite                                                                | Is Maker For 2nd Level |
      | VSAML-1671 | Payment Released | 2nd Level Review | B2BC         | FILTERING TRANSACTIONS | Re-Open Mass | Additional Investigation Required | Test Comment | FM - Hits in the message field, no other parts of the message relate to the hit content | True                   |


#  @Outline_WlmPsMass4
  Scenario Outline: <Jira Id> Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    When I perform "Ready" to "2nd Level Review" mass action on selected alerts
      | Key          | Value           |
      | Organization | <Organization>  |
      | Alert Type   | <Alert Type>    |
      | Reason       | Potential Match |
    And I change alert status from "2nd Level Review" to "<From Status>" on Payment Screening Alert Details page
      | Key                    | Value                      |
      | Is Maker For 2nd Level | <Is Maker For 2nd Level>   |
      | Second User            | test_b2bc_sm_02            |
      | Outcome                | <Outcome For Prerequisite> |
      | Is Document Required   | True                       |
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | <Organization>        |
    And I am searching for all alerts created today
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    Examples:
      | Jira Id    | From Status      | To Status        | Organization | Alert Type             | Action       | Reason                            | Comment      | Outcome For Prerequisite                          | Is Maker For 2nd Level |
      | VSAML-1673 | Payment Rejected | 2nd Level Review | B2BC         | FILTERING TRANSACTIONS | Re-Open Mass | Additional Investigation Required | Test Comment | TM - Potential match to hits in the message field | True                   |


#  @Outline_WlmPsMass5
  Scenario Outline: <Jira Id> Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    When I perform "Ready" to "2nd Level Review" mass action on selected alerts
      | Key          | Value           |
      | Organization | <Organization>  |
      | Alert Type   | <Alert Type>    |
      | Reason       | Potential Match |
    And I change alert status from "2nd Level Review" to "<From Status>" on Payment Screening Alert Details page
      | Key                    | Value                      |
      | Is Maker For 2nd Level | <Is Maker For 2nd Level>   |
      | Second User            | test_b2bc_sm_02            |
      | Outcome                | <Outcome For Prerequisite> |
      | Is Document Required   | True                       |
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | <Organization>        |
    And I am searching for all alerts created today
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    Examples:
      | Jira Id    | From Status     | To Status        | Organization | Alert Type             | Action       | Reason                            | Comment      | Outcome For Prerequisite                          | Is Maker For 2nd Level |
      | VSAML-1672 | Payment Blocked | 2nd Level Review | B2BC         | FILTERING TRANSACTIONS | Re-Open Mass | Additional Investigation Required | Test Comment | TM - Potential match to hits in the message field | True                   |
