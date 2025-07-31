#mvn clean verify -Dtags="@26" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@26

Feature: 26 Case Details Screen

  Background:
    Given I open NetReveal Environment

  @26-10
  @Sanity
  @Sanity26-10
  @Positive
  @Disclosures
  @CreateDisclosure
  @Functional
  @EBE000320-1218
  @EBE000320-3402Regression
  @Sanity94
  @Sanity95
  Scenario: 26-10 Verify that logged user can Create 'NORDEA' type disclousure action on AML case (Under Investigation -> Disclosure Determined)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-10] |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    And I assert that the case is in status "Under Investigation" on Case Details screen
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I click on link with text: "Continue"
    And I create disclosure with following data on Create Disclosure screen:
      | field                     | value               |
      | Script                    | Case Narrative      |
      | Explanation / Description | AutoTestDisc[26-10] |
    Then I assert that the case is in status "Disclosure Determined" on Case Details screen
    When I click on link with text: "Case Details"
    Then I assert that case description is equal to "AutoTestDisc[26-10]" on Case Details screen
    When I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I assert that I can see following data in disclosures tab on Case Details screen
      | Created By  | Status         |
      | System User | New Disclosure |
    And I am on Main Menu
    And I log out

  @26-11
    @Negative
    @Disclosures
    @CreateDisclosure
    @Functional
    @EBE000320-1218
    @EBE000320-3402Regression
  Scenario Outline: 26-11 Verify that logged user can't perform Create 'NORDEA' type disclousure action on AML case with <Status> status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Type/Sub-Type          | AML        |
      | Status                 | <Status>   |
      | Created Between (From) | 01/05/2020 |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that the case is in status "<Status>" on Case Details screen
    And I assert that I cannot see "Create Disclosure" button in Key Actions sections on Case Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Status                |
      | Awaiting Information  |
      | Closed                |
      | Case QA               |
      | Disclosure Determined |
      | Disclosure Review     |
      | Reported              |
      | Reported/Closed       |

  @26-4
  @P2
  @EIM
  @ManualCase
  @NetRevealSanity
  @Positive
  @OpenJDK
  @CreateCase
  @ActionLinkAnAlertToTheCase
  @MyCases
  @Functional
  @NetReveal
  @ActionOnSave
  @EBE000320-1219
  @EBE000320-978
  @Sanity
  @Sanity26-4
  @Sanity94
  @Sanity95
  Scenario: 26-4 Verify possibility of manually creating a case in EIM from My Cases menu item and linking it to an alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-4]  |
      | Description       | testest             |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Denmark |
      | Due Date          | 01/01/2022          |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    And I assert that the title of the page contains: "AutoTestCase[26-4]"
    When I note case identifier on Case Details screen
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "System User" Name in Find User section on EIM Search User screen
    And I click on link with text: "System User"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "System User" on Case Details screen
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I open case with saved case identifier on My Active Cases screen
    And I click link alert to case icon on Case Details screen
    And I search for alerts with following data on Eim Search Alerts screen:
      | field         | value |
      | Type/Sub-Type | AML   |
    And I select first alert and save it's identifier on Eim Search Alerts screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    Then I assert that I can see selected alert in Current Alerts tab on Case Details screen
    And I am on Main Menu
    And I log out
