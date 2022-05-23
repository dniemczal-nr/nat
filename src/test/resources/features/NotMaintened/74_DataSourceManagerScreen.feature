#mvn clean verify -Dtags=@74 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@74
@NetReveal
@WLM
@DataSourceManagerScreen

Feature: 74 Data Source Manager Screen

  Background:
    Given I open NetReveal Environment

  @Screens
  @74-1
  @EBE000320-1277
  @SEPA
  Scenario: Verify that columns do not exists on Data Source Manager screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Manager"
    And I click on link with text: "SWIFT_MX"
    Then I assert that I can not see following columns in data source fields table on Data Source Manager screen:
      | SEPA Message | Edit Field | Delete Field |
    And I am on Main Menu
    And I log out