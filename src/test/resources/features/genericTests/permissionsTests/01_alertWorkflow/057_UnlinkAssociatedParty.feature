#mvn clean verify -Dcucumber.filter.tags="@GEN_057_UnlinkAssociatedPartyFromAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
#@All
#@OOTB_EIM
@GEN_057_UnlinkAssociatedPartyFromAlert

Feature: Permissions - 057 - Alert - Unlink Associated Party from Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions unlink associated party from alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    And I link Associated Party if there is no Associated Party linked in Entities Tab on Alert Details Page
    And I get first available Associated Party Name in Associated Parties Tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I assert that remembered Associated Party is not present in Associated Parties Tab on Alert Details Page

    Examples:
      | user  |
      | admin |