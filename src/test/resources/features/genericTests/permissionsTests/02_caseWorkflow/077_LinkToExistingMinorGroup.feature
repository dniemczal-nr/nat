#mvn clean verify -Dcucumber.filter.tags="@GEN_077_LinkCaseToExistingMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
@OOTB_EIM
@GEN_077_LinkCaseToExistingMinorGroup

Feature:  Permissions - 077 - Case - Link to a Existing Minor Group

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I navigate to "Cases" tab on Minor Group Details Page

  Scenario: Unlocking blocked case if it's needed
    When I get first available Case Id on Minor Group Details Page
    And I click first link on Cases List table on Minor Group Details Page
    And I am getting Case locked entity id if it is locked on Case Details Page
    And I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked Case and unlock it if it is needed on Lock Manager Page

  Scenario: Checking if user with permissions can link case to a existing minor group (single action) from minor group
    When I link Case to Existing Minor Group (single action) on Minor Group Details Page
    Then I assert that Existing Minor Group is linked to Case in Cases Tab on Minor Group Details Page
