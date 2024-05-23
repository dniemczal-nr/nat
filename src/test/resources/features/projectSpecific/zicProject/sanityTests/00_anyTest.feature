#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@anyTest

Feature: NetReveal login and logout test

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
#    When I log into NetReveal as "<user>"

#    When I delete "userGroupErrorsScreenshots" file or folder from SVN "Automation Tests Environment Workspace" folder
#    And I create new directory with "screenshots" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist

    Examples:
      | user  |
      | admin |