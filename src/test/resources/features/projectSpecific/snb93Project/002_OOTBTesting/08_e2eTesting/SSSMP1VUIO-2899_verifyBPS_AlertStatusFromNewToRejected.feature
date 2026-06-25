#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2899 -Dheadless=false

#@snb_apps_93
#@snb_apps_93_2.6.0
#@snb_apps_93_003 <- Disabled as BPS queue is not configured yet
#@SSSMP1VUIO-2899

Feature: SSSMP1VUIO-2899-MVP Create e2e NAT TC (status from New-to-Reject) for BPS message (SARIE-MX-BPS sequence) for alerts.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify BPS Alerts can be moved from one status to another (status from New-to-Reject)
    When I prepare an unique WLM TF messages from SVN file "<XML File>"
    And I send the prepared WLM TF messages for IMI CIB on queue "<Incoming Queue>"
    And I save WLM TF responses for previously sent messages from queue "<1st Response Queue>" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | <Status>   |
      | BPS Flag        | Yes        |
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I wait here for: "5" seconds
    And I select the first not locked Wlm Alert on the All Alerts Page
    #MAKING ASSIGN ACTION ON ALERT
    When I select key action type: "Assign"
    And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
        #Execute Request Reject action
    And I select key action type: "Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
    And I wait here for: "5" seconds
    And I assert that Alert status is "Reject Requested"
     #Execute Reject action
    And I select key action type: "Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "Autotest Comment" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    Then I am logging out

    Examples:
      | users | Status | XML File                      | Incoming Queue | 1st Response Queue |
      | admin | New    | SARIE_IN_SNB_BPS_TESTDATA.xml | BPS.IN         | BPS.OUT            |