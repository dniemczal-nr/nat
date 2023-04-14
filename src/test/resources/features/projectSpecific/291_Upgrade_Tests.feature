#mvn clean verify -Dcucumber.filter.tags="@PRO_291_Upgrade_Tests"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_291_Upgrade_Tests
@BHFSGEP-7443
@screenshot

Feature: Project Specific - 291 - 8.3.0.16 Upgrade Tests

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 8.3.0.16 Upgrade Tests
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I click element by id: "search-button"
    And I enter value: "<search>" to text field with Id: "ftsSearchInput"
    And I click element by id: "search-submit-button"
    Then I click on link with text: "Donald S Trump"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "CDDRT%" to text field with ValueName: "ALERT_IDENTIFIER"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I hove over element with title: "Documentary evidence associated with a case: files, notes, emails, and so on."
    And I click element by text: "Email"
    Then I see link with text: "Email"
    When I click on link with text: "Email"
    And I click element with label: "Send email via EIM Form"
    And I am on Main Menu
    And I open menu item: "Administration->System->System Parameters"
    And I enter value: "bhfs.%" to text field with ValueName: "PARAMETER_KEY"
    And I click element by id: "Submit"
    And I see link with text: "System Parameters (12)"

    Examples:
      | user  | search                 |
      | admin | Main_BHFSGEP_7177_QA04 |
