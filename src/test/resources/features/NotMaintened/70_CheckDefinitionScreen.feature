#mvn clean verify -Dtags="@70" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@70
Feature: 70 Check Definition Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @70-1
  @Screens
  @Positive
  @NetReveal
  @P1
  Scenario Outline: 70-1 Verify that <User> can create and delete check
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "GenericTransaction"
    And I add check on Detection Check Manager screen:
      | field       | value     |
      | Check Name  | TestCheck |
      | Description | desc      |
    And I add data source condition on Detection Check Manager screen:
      | field             | value      |
      | Data Source Field | account_id |
      | Is                | empty      |
    And I save data source check on Detection Check Manager screen
    And I search for "TestCheck" check on Detection Check Manager screen
    And I delete first matched check
    Then I assert that I see "No records found" on Detection Check Manager screen
    And I am on Main Menu
    And I log out

  @EBE000320-1630
    Examples:
      | User                             |
      | WLM Screening Administrator Role |