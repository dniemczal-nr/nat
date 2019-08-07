#mvn clean verify -Dtags="@NetrevaelISP_BasePlatform" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetrevaelIsp
@NetrevaelISP_BasePlatform
  @MP

Feature: NetReveal Menu Items test

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "it_administrator_dispositive"

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                                                                      | title                                         |
      | My Work->Home                                                             | EIM                                           |
      | Services Manager->Error Log                                               | Services Manager Error Log                    |
      | Services Manager->Operations->Monitoring Configuration                    | Operations Monitoring Details                 |
      | Services Manager->Operations->Monitoring                                  |                                               |
      | Services Manager->Acquisition Progress                                    | Acquisition Progress                          |
      | Services Manager->Acquisition Results                                     | Acquisition Results                           |