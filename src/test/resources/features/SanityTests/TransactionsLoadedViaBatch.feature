#mvn clean verify -Dtags="@AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Batch
@NetReveal
@NetRevealSanity
@NoWLM
@P1
@ignore
Feature: NetReveal sanity tests - Transactions loaded via Batch (Swift)

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value            |
      | Type/Sub-Type | Sanctions & PEP  |
    And I am providing and submitting a search criteria on All Alerts in Matching Alerts Section:
      | field         | value            |
      | Status        | New              |
    And I click on link in row: "1" in field "Status" in Matching Alerts Section
    And I assign new Key Action in WLM Alerts Section
    And I am providing and submitting a search criteria on EIM_Alert_Assign
      | field         | value            |
      | Name          | admin lastname   |
    And I click on link in row: "1" in field "Select User 1" in Matching Users Section
    And I click Save Button on WLM__SelectReasonAndComment_Edit
    And I click on Alert Management Section
    Then I assert that alert is assigned to "admin lastname"
    When I match and confirm in Key Action Section on WLM__BatchAlertDetails_Subject_EimInt_v47
    And I am providing and submitting a action comment parameters on WLM__SelectReasonCommentFlags:
      | field         | value            |
      | Comment       | Comment          |
      | On RCA List:  | Checked          |
    And I reopen in Key Actions Section on WLM__BatchAlertDetails_Subject_EimInt_v47
    And I click Save Button on WLM__SelectReasonAndComment_Edit
    And I disprove in Key Action Section on WLM__BatchAlertDetails_Subject_EimInt_v47
    Then I click Save button

