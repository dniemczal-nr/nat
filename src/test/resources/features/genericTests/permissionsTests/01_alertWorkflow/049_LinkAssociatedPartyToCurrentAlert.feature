#mvn clean verify -Dcucumber.filter.tags="@GEN_049_LinkAssociatedPartiesToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#functionality not working as intended

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsAlert
@All
@GEN_049_LinkAssociatedPartiesToCurrentAlert
@ignore
@NetRevealOOTB

Feature: Permissions - 049 - Alert - Link Associated Party(s) To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link associated party(s) to current alert (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "Active", and type "<type>" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I get first Associated Party Name on Associated Parties Page
    And I select first Associated Party checkbox on Associated Parties Page
    And I link Associated Party to current Alert on Associated Parties Page (Mass Action)
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    Then I assert that remembered Associated Party is present on Alert Details Page

    Examples:
      | user                 | type |
#      | admin                |      |
      | test-cddinvestigator | CDD  |
      | test-cddsupervisor   | CDD  |