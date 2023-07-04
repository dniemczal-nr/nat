#mvn clean verify -Dcucumber.filter.tags="@Test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# DRAFT FOR FEATURE FILES

@Test

Feature: Template feature

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    And I get and store NetReveal users data from DB
    Examples:
      | user  |
      | admin |

