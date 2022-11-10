#mvn clean verify -Dcucumber.filter.tags="@GEN_083_LinkACustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
@GEN_083_LinkACustomer

Feature: Permissions - 083 - Case - Link a Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link a customer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" and type "<type>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I navigate to "Case Details" tab on Case Details Page
    And I am getting Case Name on Case Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page
    When I select remembered Customer on Case Details Page
    And I navigate to "Cases" tab on Customer Details Page
    Then I assert that Case with remembered Name is present on Customer Details Page
    When I select remembered Case on Customer Details Page
    When I navigate to "Case Details" tab on Case Details Page
    And I navigate to "Subjects" Tab in Case Details Tab on Case Details Page
    And I link Customer To current Case by clicking person icon in Subjects tab on Case Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page

    Examples:
      | user                 | status              | type                      |
      | admin                |                     |                           |
      | test-wlminvestigator | Under Investigation |                           |
      | test-wlmsupervisor   |                     |                           |
      | test-cddinvestigator |                     |                           |
      | test-cddsupervisor   |                     |                           |