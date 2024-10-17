#mvn clean verify -Dcucumber.filter.tags="@GEN_091_LinkAnAccount" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
#@All
#@OOTB_EIM
@GEN_091_LinkAnAccount

Feature: Permissions - 091 - Case - Link An Account

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link an account
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value                     |
      | Date From       | 01/01/2000                |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Case Details" tab on Case Details Page
    And I am getting Case Name on Case Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Case Details Page
    And I link Account To current Case in Accounts tab on Case Details Page
    Then I assert that remembered Account is present on Case Details Page
    When I select remembered Account on Case Details Page
    And I navigate to "Summary" tab on Account Details Page
    Then I assert that Case with remembered Name is present on Account Details Page

    Examples:
      | user  |
      | admin |