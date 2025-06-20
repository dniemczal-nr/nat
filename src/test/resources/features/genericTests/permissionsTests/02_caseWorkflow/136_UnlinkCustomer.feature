#mvn clean verify -Dcucumber.filter.tags="@GEN_136_UnlinkCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@GEN_136_UnlinkCustomer
@NetRevealOOTB

Feature: Permissions - 136 - Case - Unlink a Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink a customer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" and type "<type>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I link Customer if there is no Customer linked on Case Details Page
    And I get first Customer name on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Customer is not present on Case Details Page

    Examples:
      | user                 | status              | type |
#      | admin                | Under Investigation |      |
      | test-cddinvestigator | Under Investigation |      |
      | test-cddsupervisor   | Under Investigation |      |
