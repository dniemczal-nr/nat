#mvn clean verify -Dcucumber.filter.tags="@LoginD2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealIsp
@Sanity
@NetRevealIspLogin
@LoginD2

Feature: NetReveal login permission procedure tests per user D2

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for NetReveal Login for D2 users
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I assert that menu is displayed correctly

    Examples:
      | user                          |
      | admin                         |
      | isp l1 analyst                |
      | l1 analyst - external cc      |
      | isp l1 supervisor             |
      | l1 supervisor - external cc   |
      | isp l2 supervisor             |
      | isp l2 analyst                |
      | isp competence center manager |
      | isp aml officer head office   |
      | isp qa team                   |
      | isp first level controls      |
      | compliance audit              |
      | isp sars head office function |