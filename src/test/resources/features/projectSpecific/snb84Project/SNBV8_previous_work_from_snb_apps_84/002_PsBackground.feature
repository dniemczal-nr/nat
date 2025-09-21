#mvn clean verify -Dcucumber.filter.tags="@SNBV8_sanctionswlm" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_workflowactions
@SNBV8_sanctionswlm

Feature: SNB Workflow Actions - Request to Match - Escalate to Sanctions - Sanctions WLM

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Escalate To Sanctions - WLMView and source "<source>"
  When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value           |
      | Type/Sub-Type     | Operations WLM  |
      | Date From         | 01/05/2025      |
      | Assignment Status | Unassigned      |
      | Source            | <source>        |
      | Active/Inactive   | Active          |
      | Status            | New             |
    And I will remember First Available Alert Id on All Alerts Page
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I select key action "Request to Match" on Alert Details Page
    And I search and select for "<assignToUser1>" user in "<group1>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I logout
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Escalate To Sanctions"
    And I click button with label: "Cancel"
    Then I assert that Alert status is exactly "Match Requested" on Alert Details Page
    When I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "<assignToUser2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    Then I logout

Examples:
      | user1           | user2         | user3             | user4           | assignToUser1          | group1                       | assignToUser2         | group2                        | assignToUser3         | group3                      | source        |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | SNB Operations Superv* | Operations Supervisory Group | SNB Sanctions Invest* | Sanctions Investigation Group | SNB Sanctions Superv* | Sanctions Supervisory Group | Single Lookup |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | SNB Operations Superv* | Operations Supervisory Group | SNB Sanctions Invest* | Sanctions Investigation Group | SNB Sanctions Superv* | Sanctions Supervisory Group | Real Time     |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | SNB Operations Superv* | Operations Supervisory Group | SNB Sanctions Invest* | Sanctions Investigation Group | SNB Sanctions Superv* | Sanctions Supervisory Group | Single Lookup |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | SNB Operations Superv* | Operations Supervisory Group | SNB Sanctions Invest* | Sanctions Investigation Group | SNB Sanctions Superv* | Sanctions Supervisory Group | Real Time     |
      #| opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | SNB Operations Superv* | Operations Supervisory Group | SNB Sanctions Invest* | Sanctions Investigation Group | SNB Sanctions Superv* | Sanctions Supervisory Group | Batch         |
