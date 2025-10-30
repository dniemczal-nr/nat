#mvn clean verify -Dcucumber.filter.tags="@GEN_165_CreateMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@All
@OOTB_EIM
@Dpa_MinorGroup
@GEN_165_CreateMinorGroupDpa

Feature: Permissions - 165 - Minor Groups - Create Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create a minor group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Minor Groups->Create Minor Group"
    And I fill required fields to create "AML" Minor Group, remember its name and click save
    Then I assert that Minor Group is created successfully and is in status: "New"

    Examples:
      | user  |
      | admin |
      | admin |
      | admin |
      | admin |