#mvn clean verify -Dtags="@GEN_226_UpdateAssociatedPartyPep_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_226_UpdateAssociatedPartyPep
@NetRevealGenericPermissionsAssociatedParty_D1
@NetRevealGenericPermissionsOther_D1
@GEN_226_UpdateAssociatedPartyPep_D1
@ignore

Feature: Permissions - 226 - Associated Party - Update Associated Party PEP

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update associated party PEP
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "Manual" Source on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Summary" tab on Associated Party Details Page
    And I update PEP factor on Associated Party Details Page
    Then I assert that remembered PEP factor is present on Associated Party Details Page

    Examples:
      | user                           |
      | ISP AML Analyst                |
      | ISP AML Officer                |
      | ISP Relationship Manager       |
      | Assistant Relationship Manager |
      | ISP General Manager            |