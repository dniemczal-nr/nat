#mvn clean verify -Dcucumber.filter.tags="@GEN_046_LinkAssociatedPartyToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsAlert
@All
@GEN_046_LinkAssociatedPartyToCurrentAlert
@NetRevealOOTB

Feature: Permissions - 046 - Alert - Link Associated Party To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link associated party to current alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "Active", and type "<type>" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    And I link Associated Party To Alert in Associated Party Section on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    Then I assert that remembered Associated Party is present on Alert Details Page

    Examples:
      | user                 | type |
#      | admin                |      |
      | test-cddinvestigator | CDD  |
      | test-cddsupervisor   | CDD  |