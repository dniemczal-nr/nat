#mvn clean verify -Dcucumber.filter.tags="@AIB_SmokeTests" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_SmokeTests
@AIB_Indexes

Feature: Smoke - 02 - Check if indexing is finished

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check If list have last build time
    And I take screenshot and save page source named "1" and attach it to allure report
    When I log into NetReveal as "<user>"
    And I take screenshot and save page source named "1" and attach it to allure report
    And I am on Main Menu
    And I take screenshot and save page source named "1" and attach it to allure report
    And I open menu item: "Watchlist Manager->Lists->Standard"
    And I take screenshot and save page source named "1" and attach it to allure report
    And I wait here for: "1" seconds
    And I take screenshot and save page source named "1" and attach it to allure report
    And I click link with title: "AIB Internal List"
    And I take screenshot and save page source named "1" and attach it to allure report
    And I wait here for: "1" seconds
    And I take screenshot and save page source named "1" and attach it to allure report
    Then I can see any build time on index id row

    Examples:
      | user  |
      | admin |

  Scenario Outline: Check if there is any DB indexing pending
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I check if indexation has ended

    Examples:
      | user  |
      | admin |