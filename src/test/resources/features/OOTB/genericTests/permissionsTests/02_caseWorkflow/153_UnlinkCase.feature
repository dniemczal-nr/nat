#mvn clean verify -Dcucumber.filter.tags="@GEN_153_UnlinkCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

  #Functionality Not working as intednded

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
@OOTB_EIM
@GEN_153_UnlinkCase
@ignore

Feature: Permissions - 153 - Case - Unink Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value                     |
      | Date From       | 01/01/2000                |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I link another Case to current Case in Related Cases tab on Case Details Page
    And I search remembered Case using filter cell on Case Details Page
    And I get first Case Name on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Case is not present on Case Details Page

    Examples:
      | user  |
      | admin |