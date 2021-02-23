#mvn clean verify -Dcucumber.filter.tags="@LoginD3" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver87.exe"

@NetReveal
@NetRevealIsp
@Sanity
@NetRevealIspLogin
@LoginD3

Feature: NetReveal login permission procedure tests per user D3

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for NetReveal Login for D1 users
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I assert that menu is displayed correctly

    Examples:
      | user                             |
      | admin                            |
      | kyc fi l1 analyst                |
      | kyc fi competence center manager |
      | organizzazione                   |
      | kyc fi qa team                   |