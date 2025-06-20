#mvn clean verify -Dcucumber.filter.tags="@GEN_070_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@Smoke_Tests
@GEN_070_Assign
@NetRevealOOTB

Feature:  Permissions - 070 - Case - Assign (Single Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign case (single action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" and type "<type>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Assign" on Case Details Page
    And I select user "<actionUser>" to whom the Case will be assigned on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is assigned to "<actionUser>" on Case Details Page

    Examples:
      | user               | actionUser  | type                      |
      | admin              | System User | CDD - Customer Acceptance |
      | test-wlmsupervisor | System User |                           |
      | test-cddsupervisor | System User | CDD - Customer Acceptance |