#mvn clean verify -Dcucumber.filter.tags="@Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@Sanity

Feature: Verify of login procedure to EVO CTB application

  Background:
    Given I open EvoCTB Environment

  Scenario Outline: A test for CTB login
    When I log into EvoCTB as "<user>"
    And I am on CTB Main Menu

    Examples:
      | user   |
      | test01 |