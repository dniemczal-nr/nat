#mvn clean verify -Dtags="@31" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@31
@Cases
@ManualCase
@Screens
@EIM


Feature: 31 My Cases Screen

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @31-1
  @NetRevealSanity
  @Positive
  @OpenJDK
  @CreateCase
  @ActionLinkAnAlertToTheCase
  @MyCases
  @Functional
  @NetReveal
  @P2
  Scenario: Verify possibility of manually creating a case in EIM from My Cases menu item
    When I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value                     |
      | Name              | AutoTestCase[1]           |
      | Description       | testest                   |
      | Type/Sub-Type     | Filtering Transactions    |
      | Organization Unit | Nordea Bank Denmark - CBB |
      | Due Date          | 01/01/2022                |
    Then I see "CFG-20009 - Workflow action completed" success message
    When I note case name on Case Details screen
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "admin lastname" Name in Find User section
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname"
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I open case with saved case name on My Active Cases screen
    And I click link alert to case icon on Case Details screen
    And I search for alerts with following data on Eim Search Alerts screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    And I select first alert and save it's identifier on Eim Search Alerts screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I can see selected alert in Current Alerts tab on Case Details screen
