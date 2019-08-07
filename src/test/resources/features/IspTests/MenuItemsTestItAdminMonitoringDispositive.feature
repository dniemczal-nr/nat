#mvn clean verify -Dtags="@NetrevaelISP_BasePlatform" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetrevaelIsp
@NetrevaelISP_BasePlatform

Feature: NetReveal Menu Items test

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | user                            | page                                                                      | title                                         |
      | it_administrator_monitoring     | My Work->Home                                                             | EIM                                           |
      | it_administrator_monitoring     | Services Manager->Error Log                                               | Services Manager Error Log                    |
      | it_administrator_monitoring     | Services Manager->Operations->Monitoring Configuration                    | Operations Monitoring Details                 |
      | it_administrator_monitoring     | Services Manager->Operations->Monitoring                                  |                                               |
      | it_administrator_monitoring     | Services Manager->Acquisition Progress                                    | Acquisition Progress                          |
      | it_administrator_monitoring     | Services Manager->Acquisition Results                                     | Acquisition Results                           |
      | it_administrator_dispositive    | My Work->Home                                                             | EIM                                           |
      | it_administrator_dispositive    | Services Manager->Error Log                                               | Services Manager Error Log                    |
      | it_administrator_dispositive    | Services Manager->Operations->Monitoring Configuration                    | Operations Monitoring Details                 |
      | it_administrator_dispositive    | Services Manager->Operations->Monitoring                                  |                                               |
      | it_administrator_dispositive    | Services Manager->Acquisition Progress                                    | Acquisition Progress                          |
      | it_administrator_dispositive    | Services Manager->Acquisition Results                                     | Acquisition Results                           |