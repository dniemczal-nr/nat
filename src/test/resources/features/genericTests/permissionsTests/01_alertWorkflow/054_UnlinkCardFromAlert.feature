#mvn clean verify -Dcucumber.filter.tags="@GEN_054_UnlinkCardFromAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
#@All
#@OOTB_EIM
@GEN_054_UnlinkCardFromAlert

Feature: Permissions - 054 - Alert - Unlink Card from Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions unlink card from alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Cards" Tab in Entities Tab on Alert Details Page
    And I link Card if there is no Card linked in Entities Tab on Alert Details Page
    And I get first available Card Number in Cards Tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I assert that remembered Card is not present in Cards Tab on Alert Details Page

    Examples:
      | user  |
      | admin |