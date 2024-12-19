#mvn clean verify -Dtags="@ZurichNetRevealUserGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
# Author: Bartosz Galazka (Poznan Office)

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
    Then I check if groups from file "<groupNamesFile>" exist and are enabled on Groups Page

    Examples:
      | groupNamesFile                |
      | zurichExpectedGroupsNames.txt |