#mvn clean verify -Dcucumber.filter.tags="@GEN_094_LinkAccountToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

##@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@GEN_094_LinkAccountToCurrentCase

Feature: Permissions - 094 - Case - Link Account(s) To Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link account(s) to current case (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" and type "" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I get first Account Id on Accounts Page
    And I select first Account checkbox on Accounts Page
    And I link Account to current Case on Accounts Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Account is present on Case Details Page
    When I select remembered Account on Case Details Page
    And I navigate to "Summary" tab on Account Details Page
    Then I assert that Case with remembered Name is present on Account Details Page

    Examples:
      | user                 |
      | admin                |
      | test-wlminvestigator |
      | test-wlmsupervisor   |
      | test-cddinvestigator |
      | test-cddsupervisor   |
