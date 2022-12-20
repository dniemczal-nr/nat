#mvn clean verify -Dcucumber.filter.tags="@GEN_219_RemoveCustomerAssociatedPartyLink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@All
@GEN_219_RemoveCustomerAssociatedPartyLink

Feature: Permissions - 219 - Associated Party - Remove Customer/Associated Party Link

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove customer/associated party link
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I navigate to "Customers" tab on Associated Party Details Page
    And I unlink all listed entities from the Associated Party on Associated Party Details Page
    And I unlink all Customers if still exist in tree view in Customers tab on Associated Party Details Page
    And I link Customer if there is no Customer linked on Associated Party Details Page
    And I get first Customer name on Associated Party Details Page
    And I remove first link in Subjects tab on Associated Party Details Page
    Then I assert that remembered Customer is not present on Associated Party Details Page

    Examples:
      | user              |
      | opssupervisor     |
      | opsinvestigator   |
      | sanctsupervisor   |
      | sanctinvestigator |