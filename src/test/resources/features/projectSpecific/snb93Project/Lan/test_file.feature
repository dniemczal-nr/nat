#clean verify -Dcucumber.filter.tags="@test_file" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.rt.1.fs.caws.local -Dapplication.port=9080
@Background

@test_file
@screenshot

Feature: FirstTrial
    Background:
      Given I open NetReveal Environment
      Scenario Outline: Verify if after logging in as admin the user is on a home page
        When I log into application by login: "ldoan_admin" and password: "Password1"
        And I am on Main Menu
        And I am logging out

        Examples:
          | users       | password  |
          | ldoan_admin | Password1 |

