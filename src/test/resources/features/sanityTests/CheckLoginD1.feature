#mvn clean verify -Dcucumber.filter.tags="@LoginD1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealSantander
@Sanity
@NetRevealSantanderLogin
@LoginD1
@NetRevealSanity

Feature: NetReveal login permission procedure tests per user D1

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for NetReveal Login for D1 users
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I assert that menu is displayed correctly

    Examples:
      | user  |
      | admin |