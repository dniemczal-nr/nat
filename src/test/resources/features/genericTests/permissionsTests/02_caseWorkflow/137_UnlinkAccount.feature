#mvn clean verify -Dcucumber.filter.tags="@GEN_137_UnlinkAccount" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

##@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@GEN_137_UnlinkAccount

Feature: Permissions - 137 - Case - Unlink an Account

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink an account
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" and type "<type>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Case Details Page
    And I link Account if there is no Account linked on Case Details Page
    And I get first Account Id on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Account is not present on Case Details Page

    Examples:
      | user                 | status              | type |
      | admin                | Under Investigation |      |
      | test-cddinvestigator | Under Investigation |      |
      | test-cddsupervisor   | Under Investigation |      |
