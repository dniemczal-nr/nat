#mvn clean verify -Dtags="@35" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Lists
@WLM
@35
Feature: Standard lists screen

  Background:
    Given I open NetReveal Environment


  @35-1
  @ignore
  @OpenJDK
  @NetRevealSanity
  @WatchlistManager
  @Lists
  @StandardLists
  @Modify
  @Functional
  @P2
  @Sanity
  @Sanity35-1
  Scenario: Verify edit row action on a list
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click on link with text: "EU Country list"
    And I click add row icon on Standard Lists screen
    And I add row with following data on Standard Lists screen:
      | field        | value           |
      | Country Name | AutoTestCountry |
    And I add remarks "edit test" to first entry on Standard lists screen
    Then I assert that I can see "edit test" remarks on the first entry on Standard Lists screen

  @35-2
  @ignore
  @OpenJDK
  @NetRevealSanity
  @WatchlistManager
  @Lists
  @StandardLists
  @Modify
  @Functional
  @P2
  @Sanity
  @Sanity35-2
  Scenario: Verify possibility of add and delete list row with message
    When I try to log into application by login: "admin" and password: "password"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click on link with text: "EU Country list"
    And I delete every row with country name equal to "AutoTestCountry" on Standard Lists screen
    And I click add row icon on Standard Lists screen
    And I add row with following data on Standard Lists screen:
      | field        | value           |
      | Country Name | AutoTestCountry |
    Then I assert that I can see row with Country Name "AutoTestCountry" on Standard Lists screen
    When I am on Main Menu
    And I log out
    Given I open NetReveal RT Environment
    When I try to log into application by login: "admin" and password: "password"
    When I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    And I send this "StandardListsTestMessage[1].txt" through NetReveal SVN directory "http://iedc1csusvnv01.csu.local/svn/norkom/NEST/Projects/nordea__upgrade/branches/testData/ConfigRepository/7.1.XX/Messages/MessagesForAutoTests"
    Then The message gets successfully processed
    When I am on Main Menu
    And I log out
    Given I open NetReveal Environment
    When I try to log into application by login: "admin" and password: "password"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Message ID no prefix   | EBE000320-1694#HIT     |
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    When I click on link with text: "EU Country list"
    And I delete row with Country Name "AutoTestCountry" on Standard Lists screen
    Then I assert that I can't see row with Country Name "AutoTestCountry" on Standard Lists screen
    When I rebuild "country" index on Standard Lists screen
    Then I assert that I see that last build time for "country" index correspond with today's date on Standard Lists screen
    And I am on Main Menu
    And I log out
    Given I open NetReveal RT Environment
    When I try to log into application by login: "admin" and password: "password"
    When I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    And I send this "StandardListsTestMessage[2].txt" through NetReveal SVN directory "http://iedc1csusvnv01.csu.local/svn/norkom/NEST/Projects/nordea__upgrade/branches/testData/ConfigRepository/7.1.XX/Messages/MessagesForAutoTests"
    Then The message gets successfully processed
    When I am on Main Menu
    And I log out
    Given I open NetReveal Environment
    When I try to log into application by login: "admin" and password: "password"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Message ID no prefix   | EBE000320-1694#NOHIT   |
    Then I assert that I can't see any alerts in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

  @ignore
  @35-3
  @Lists
  @StandardLists
  @Modify
  @Functional
  @P2
  Scenario Outline: Verify possibility of add and delete list row
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click on link with text: "EU Country list"
    And I click add row icon on Standard Lists screen
    And I add row with following data on Standard Lists screen:
      | field        | value           |
      | Country Name | AutoTestCountry |
    Then I assert that I can see row with Country Name "AutoTestCountry" on Standard Lists screen
    When I delete row with Country Name "AutoTestCountry" on Standard Lists screen
    Then I assert that I can't see row with Country Name "AutoTestCountry" on Standard Lists screen
    And I am on Main Menu
    And I log out

  @EBE000320-1630
  @WatchlistManager
    Examples:
      | User                         |
      | Watchlist Administrator Role |