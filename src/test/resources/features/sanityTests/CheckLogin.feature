#mvn clean verify -Dcucumber.filter.tags="@Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@Sanity
@NetRevealSanity

Feature: NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  @LoginPermissionPerUser
  Scenario Outline: A test for NetReveal Login and Logout
    When I log into NetReveal as "<user>"
    And I am on Main Menu

    Examples:
      | user               |
      | admin              |
      | groupsupervisor    |
      | superuser          |
      | ccinvestigator     |
      | cddwlminvestigator |
      | investigator       |
      | supervisor         |