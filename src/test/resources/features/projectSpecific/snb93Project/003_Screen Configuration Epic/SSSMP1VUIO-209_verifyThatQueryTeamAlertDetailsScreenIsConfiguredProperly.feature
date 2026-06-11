#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-209 -Dheadless=false
@snb_apps_93
@SSSMP1VUIO-209
@snb_apps_93_1.3.0
@snb_apps_93_003

Feature: SSSMP1VUIO-209-Verify that Query Team Alert Details screen is configured properly

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if all elements are visible in Query Alert Details screen
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field                           | value         |
      | Date From                       | 01/05/2009    |
      | Active/Inactive                 | Active        |
      | Information Requested?          | No            |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I open first Alert on Query Team Alerts Page
    And I wait for end of the processing
    #CHECK IF ALL SECTIONS ARE PRESENT
    And I assert that I can see any element with the following texts
      | Alert Details         |
      | Key Actions           |
      | Attached Files        |
      | Audit Log             |
      | Notes                 |
      | Email                 |
    #CHECK IF ALL ALERT DETAILS SECTION ELEMENTS ARE PRESENT
    And I assert that I can see any element with the following texts
      | Alert ID              |
      | Organization Unit     |
      | Model Name            |
      | Type/Sub-Type         |
      | Status                |
      | Opened For            |
      | Data Source           |
      | Score                 |
      | Detection Check       |
      | Last Updated On       |
      | Created On            |
      | Closed On             |
      | Assigned By           |
      | Assigned To           |
      | Message ID            |
      | Last Updated By       |
      | Linked Flag           |
      | Customer ID           |
      | Currency Cut-Off Time |
      | Follow-up?            |
      | Priority?             |
      | Released By           |
      | Rejected By           |
      | Excluded By           |
      | Number of Matches     |
    #CHECK FOLLOW-UP POPUP CONTENT
    And I click element by id: "popup_null__SNB_WLM_AlertDetails_FollowUpFlag__SNB_WLM_FollowUp_Popup"
    And I assert that I can see any element with the following texts
      | Follow-up             |
      | Comment               |
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME            |
      | Yes   | SNB_FOLLOW_UP_FLAG             |
      | No    | SNB_FOLLOW_UP_FLAG             |
    And I click CLOSE button
    #CHECK PRIORITY POPUP CONTENT
    And I click element by id: "popup_null__SNB_WLM_AlertDetails_PriorityFlag__SNB_WLM_Priority_Popup"
    And I assert that I can see any element with the following texts
      | Priority              |
      | Comment               |
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME            |
      | Yes   | SNB_PRIORITY_FLAG              |
      | No    | SNB_PRIORITY_FLAG              |
    And I click CLOSE button
    Then I am logging out

    Examples:
# Domains used by SNB
      | users |  TypeSubType        |
      | admin |  AML                |
      | admin |  Payment Operations |
      | admin |  Compliance         |
      | admin |  SSU                |