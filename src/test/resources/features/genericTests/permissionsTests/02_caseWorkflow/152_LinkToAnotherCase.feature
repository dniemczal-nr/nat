#mvn clean verify -Dcucumber.filter.tags="@GEN_152_LinkToAnotherCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
@OOTB_EIM
@GEN_152_LinkToAnotherCase

Feature: Permissions - 152 - Case - Link to Another Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link to another case (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value               |
      | Date From | 01/01/2000          |
      | Status    | Under Investigation |
    And I select the first not locked Case on All Cases Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value               |
      | Date From | 01/01/2000          |
      | Status    | Under Investigation |
    And I get "2" available Case Name on All Cases Page
    And I select "2" entity checkbox on All Cases Page
    And I link Case to current Case on All Cases Page (Mass Action)
    When I navigate back to current Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I search remembered Case using filter cell on Case Details Page
    Then I assert that remembered Case Name is present on Case Details Page

    Examples:
      | user  |
      | admin |