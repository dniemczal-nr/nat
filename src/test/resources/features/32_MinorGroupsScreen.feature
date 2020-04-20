#mvn clean verify -Dtags="@32" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@32
@MinorGroups
@Screens
@EIM

Feature: 31 Minor Groups Screen

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @NetRevealSanity
  @Positive
  @OpenJDK
  @MyMinorGroups
  @ActionLinkAnotherCaseToThisMinorGroup
  @CreateMinorGroup
  @Functional
  @NetReveal
  @P2
  Scenario: Verify possibility of manually creating a case in EIM from My Cases menu item
    When I open menu item: "My Work->My Cases->Create Minor Group"
    And I create a new Minor Group with following data:
      | field             | value                     |
      | Name              | Test Minor Group 32-1     |
      | Type/Sub-Type     | Filtering Transaction     |
      | Organization Unit | Nordea Bank Denmark - CBB |
    And I click on Link another Case to this Minor Group icon
    And I search for cases with following data on Eim Search Cases screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    And I select first case and save it's identifier on Eim Search Cases screen
    And I populate mandatory fields on Action Comment Section and click Save button
    And I click on Cases button on Minor Group Details screen
    Then I see case with saved identifier in Matching cases on Minor Group Details screen

