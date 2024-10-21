#mvn clean verify -Dcucumber.filter.tags="@GEN_147_Email" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
#@All
#@OOTB_EIM
@GEN_147_Email

Feature: Permissions - 147 - Case - Email

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can send an email(s) (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value                     |
      | Date From       | 01/01/2000                |
    And I select first available Case checkbox on all Cases Page
    And I send Email to "user@netreveal.ai" on all Cases Page
    Then I assert that "Workflow action completed" label is present on all Cases Page
    And I select the first available case on All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Email" Tab in Content Tab on Case Details Page
    Then I assert that remembered email is present on Case Details Page

    Examples:
      | user  |
      | admin |