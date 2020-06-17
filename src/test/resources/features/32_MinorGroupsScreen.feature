#mvn clean verify -Dtags="@32" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@32
@MinorGroups
@Screens
@EIM

Feature: 32 Minor Groups Screen

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @32-1
  @NetRevealSanity
  @Positive
  @OpenJDK
  @BasePlat
  @MinorGroups
  @MyMinorGroups
  @ActionLinkAnotherCaseToThisMinorGroup
  @CreateMinorGroup
  @Functional
  @NetReveal
  @P2
  @EBE000320-978
  Scenario: 32-1 Verify possibility of manually creating a minor group in EIM from My Minor Groups menu item and linking a case to the group
    When I open menu item: "My Work->My Minor Groups->Create Minor Group"
    And I create a new Minor Group with following data:
      | field             | value                     |
      | Name              | Test Minor Group 32       |
      | Type/Sub-Type     | Filtering Transactions    |
      | Organization Unit | Nordea Bank Denmark - CBB |
    And I open cases tab on Minor Group Details screen
    And I click on Link another Case to this Minor Group icon on Minor Group Details screen
    And I search for cases with following data on Eim Search Cases screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    And I select first case and save it's identifier on Eim Search Cases screen
    Then I assert that the case with saved identifier is present in Matching cases on Minor Group Details screen
    And I am on Main Menu
    And I log out