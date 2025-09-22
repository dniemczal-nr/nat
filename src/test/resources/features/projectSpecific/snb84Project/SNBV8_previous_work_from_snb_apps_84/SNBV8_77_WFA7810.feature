#mvn clean verify -Dcucumber.filter.tags=@SNBV8_77_WFA7810 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_77
@SNBV8_77_WFA7810

Feature: SNBV8-77 - SNB Workflow Actions - Reopen (from Reported)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Generating Sanction Alerts
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Source            | <Source>   |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Match"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    When I log into NetReveal as "<user3>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Request to Match"
    And I search and select for "SNB Sanctions Supervisor*" user in "Sanctions Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user4>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I wait here for: "1" seconds
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I wait here for: "1" seconds
    And I select key action type: "Report"
    And I click button with label: "Confirm"
    And I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    Then I click button with label: "Save"
    When I select key action type: "Reopen"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."

    Examples:
      | user1           | user2         | user3             | user4           | Source        |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Real Time     |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Single Lookup |