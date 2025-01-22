#mvn clean verify -Dtags="@ZurichNetRevealMenuItems" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@NetReveal
@NetRevealSanity
@AbMenuItems
@AlexBankSanity
@AbTest


Feature: 02 Test of accessibility of NetReveal menu items for Alex Bank users

  Background:
    Given I open NetReveal Environment

  @MenuItemsAreAvailableAsExpected
  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    Examples:
      | user  | page               | title | isItemAvailable | isStepActive |
      | admin | My Work            |       | is              | is not       |
      | admin | My Work->My Alerts |       | is              | is not       |
