#mvn clean verify -Dtags="@T3_04_04" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@T3BasePlatform
@T3_04_04

Feature: 04 Base platform - 04 - Menu item accessibility

  Scenario: A test for asserting that the specified user can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
      | My Work->My Alerts->My Active Alerts   | true  |
      | My Work->My Alerts->My Inactive Alerts | false |
