#mvn clean verify -Dcucumber.filter.tags="@GEN_071_AddDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
#@All
#@OOTB_EIM
@GEN_071_AddDocument

Feature: Permissions - 071 - Case - Add Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add document
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Status          | Under Investigation       |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Case Details Page
    And I attach document on Case Details Page
    Then I assert that remembered document is present on Case Details Page

    Examples:
      | user  |
      | admin |