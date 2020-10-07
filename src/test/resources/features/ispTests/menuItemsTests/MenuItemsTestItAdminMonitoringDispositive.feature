#mvn clean verify -Dtags="@Monitoring" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspBasePlatform
@NetRevealIspMenuItems
@Monitoring

Feature: NetReveal Menu Items test for IT admin monitoring/dispositive

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "<user>" - ISP
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"

    Examples:
      | user                         | page                                                   | title                         |
      #it administrator monitoring
      #| it administrator monitoring  | My Work->Home                                          | ISP HomePage                  |
      | it administrator monitoring  | Services Manager->Error Log                            | Services Manager Error Log    |
      | it administrator monitoring  | Services Manager->Operations->Monitoring Configuration | Operations Monitoring Details |
      | it administrator monitoring  | Services Manager->Operations->Monitoring               |                               |
      | it administrator monitoring  | Services Manager->Acquisition Progress                 | Acquisition Progress          |
      | it administrator monitoring  | Services Manager->Acquisition Results                  | Acquisition Results           |

      #it administrator dispositive
      #| it administrator dispositive | My Work->Home                                          | EIM                           |
      | it administrator dispositive | Services Manager->Error Log                            | Services Manager Error Log    |
      | it administrator dispositive | Services Manager->Operations->Monitoring Configuration | Operations Monitoring Details |
      | it administrator dispositive | Services Manager->Operations->Monitoring               |                               |
      | it administrator dispositive | Services Manager->Acquisition Progress                 | Acquisition Progress          |
      | it administrator dispositive | Services Manager->Acquisition Results                  | Acquisition Results           |