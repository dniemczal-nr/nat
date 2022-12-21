#mvn clean verify -Dcucumber.filter.tags="@GEN_220_ChangeRelationshipBetweenAssociatedPartyAndCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@All
@GEN_220_ChangeRelationshipBetweenAssociatedPartyAndCustomer

Feature: Permissions - 220 - Associated Party - Change Relationship between Associated Party and Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can change relationship between associated party and customer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I unlink all listed entities from the Associated Party on Associated Party Details Page
    And I unlink all Customers if still exist in tree view in Customers tab on Associated Party Details Page
    And I link Customer if there is no Customer linked on Associated Party Details Page
    And I change first relationship type in Subject "Customers" tab on Associated Party Details Page
    Then I assert that first relationship type in Subjects tab is changed on Associated Party Details Page

    Examples:
      | user              |
      | opssupervisor     |
      | opsinvestigator   |
      | sanctsupervisor   |
      | sanctinvestigator |