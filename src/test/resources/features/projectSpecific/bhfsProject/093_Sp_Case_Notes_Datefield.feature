#mvn clean verify -Dcucumber.filter.tags="@PRO_093_Sp_Case_Notes_Datefield" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCustomer
@All
@PRO_093_Sp_Case_Notes_Datefield
@BHFSGEP-2238
@screenshot

Feature: Permissions - 093 - Case > Notes > Date field to show timestamp instead of date

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Case > Notes > Date field to show timestamp instead of date
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Notes" Tab in Content Tab on Case Details Page
    And I add a note on Case Details Page
    Then I assert that correct note is present on Case Details Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Notes" Tab in Content Tab on Case Details Page
    And I add a note on Case Details Page
    Then I assert that correct note is present on Case Details Page
    And I see time header with text

    Examples:
      | user  |
      | admin |