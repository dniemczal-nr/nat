#mvn clean verify -Dcucumber.filter.tags="@GEN_214_UpdateAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@All
@GEN_214_UpdateAssociatedParty

Feature: Permissions - 214 - Associated Party - Update Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update associated party on associated party details page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "Manual" Source with type "Personal" on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Associated Party" tab on Associated Party Details Page
    And I update Personal Associated Party Name on Associated Party Details Page
    Then I assert that Personal Associated Party name is updated on Associated Party Details Page
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "Manual" Source with type "Corporate" on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Associated Party" tab on Associated Party Details Page
    And I update Corporate Associated Party Name on Associated Party Details Page
    Then I assert that Corporate Associated Party name is updated on Associated Party Details Page

    Examples:
      | user              |
      | opssupervisor     |
      | opsinvestigator   |
      | sanctsupervisor   |
      | sanctinvestigator |