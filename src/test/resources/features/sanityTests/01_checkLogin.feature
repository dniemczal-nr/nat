#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@OOTB_Sanity
@Sanity

Feature: NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  @LoginPermissionPerUser
  Scenario Outline: A test for NetReveal Login and Logout
    When I log into NetReveal as "<user>"
    And I am on Main Menu

    Examples:
      | user                     |
      | admin                    |
      | test-wlminvestigator     |
      | test-wlmsupervisor       |
      | test-cddinvestigator     |
      | test-cddsupervisor       |
      | test-sanandpepsupervisor |
      | test-tfsupervisor        |
