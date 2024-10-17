#clean verify -Dcucumber.filter.tags=@MyFirstFeature -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa.rt.1.fs.caws.local -Dapplication.port=9080
@Background

@MyFirstFeature
@screenshot

Feature: FirstTrial
    Background:
      Given I open NetReveal Environment
      Scenario Outline: Verify if after logging in as admin the user is on a home page
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I am logging out

        Examples:
          | users |
          | admin |
          |rl_user|

