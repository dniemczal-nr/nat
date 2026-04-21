#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_S&P&AM @Visa_WFA_MASS @Visa_B2BC @Visa_WLM_ES_Alert_MassAction
Feature: Verify Reopen Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_cba_01"
    When I perform the complete alert creation for "2" alerts using adhoc lookup with the following fields:
      | field                 | value                |
      | Processing Group      | WLM Processing Group |
      | Data Source           | EntityB2BC           |
      | delta_record_flag     | Y                    |
      | sanctionscheckenabled | Y                    |
      | screeningchannel      | RT                   |
      | screeningtype         | U                    |
      | subject_name          | Shahabuddin DELAWAR  |
    And I am logging out

  @Outline_WlmEsMass3
  Scenario Outline: <Jira Id> Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value           |
      | Type/Sub-Type     | Sanctions & PEP |
      | Organization Unit | <Organization>  |
    And I am searching for all alerts created today
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I perform "Ready" to "2nd Level Review" mass action on selected alerts
      | Key          | Value                                                                                                                                      |
      | Organization | <Organization>                                                                                                                             |
      | Alert Type   | <Alert Type>                                                                                                                               |
      | Reason       | Match on Name or alias/es and Country, Party name is a suspected potential match to a sanctions list. Escalating alert for further review. |
    And I change alert status from "2nd Level Review" to "<From Status>" on Alert Details page
      | Key                    | Value                      |
      | Is Maker For 2nd Level | <Is Maker For 2nd Level>   |
      | Second User            | test_b2bc_sm_02            |
      | Outcome                | <Outcome For Prerequisite> |
      | Is Document Required   | True                       |
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value           |
      | Type/Sub-Type     | Sanctions & PEP |
      | Organization Unit | <Organization>  |
    And I am searching for all alerts created today
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    @Visa_KnownIssue @VSAML-3845
    Examples:
      | Jira Id    | User            | From Status       | To Status        | Organization | Alert Type        | Action       | Reason                            | Comment      | Outcome For Prerequisite           | Is Maker For 2nd Level |
      | VSAML-1616 | test_b2bc_sm_01 | Closed            | 2nd Level Review | B2BC         | SANCTIONS AND PEP | Re-Open Mass | Additional Investigation Required | Test Comment | Name and country mismatch          | True                   |
      | VSAML-1617 | test_b2bc_sm_01 | Closed With Issue | 2nd Level Review | B2BC         | SANCTIONS AND PEP | Re-Open Mass | Additional Investigation Required | Test Comment | Name and country match             | False                  |
      | VSAML-1618 | test_b2bc_sm_01 | Entity Rejected   | 2nd Level Review | B2BC         | SANCTIONS AND PEP | Re-Open Mass | Additional Investigation Required | Test Comment | Close name match and country match | True                   |
