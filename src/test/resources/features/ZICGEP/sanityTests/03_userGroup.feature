#mvn clean verify -Dtags="@ZurichNetRevealUserGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@NetReveal
@NetRevealSanity
@ZurichNetRevealUserGroup

Feature: Test of existence User Groups in NetReveal as expected

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if groups from file "<groupNamesFile>" exist and are enabled on Groups Page
    When I log into NetReveal as "test_fcrs_superadmin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I create new "userGroupErrorsScreenshots" directory with timestamp added in "Screenshots" test files directory
    Then I check if groups from file "<groupNamesFile>" exist and are enabled and remember the results on Groups Page
    When I create new directory with current Jenkins Build Info as name in SVN "Screenshots" folder
    And I put file "remembered:currentScreenshotsDirectory" from "Screenshots" local test files to SVN "inJenkinsBuildFolder:Screenshots" folder replacing it if exists
    Then I assert that all User Groups exist and are enabled

    Examples:
      | groupNamesFile                |
      | zurichExpectedGroupsNames.txt |