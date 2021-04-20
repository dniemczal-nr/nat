#mvn clean verify -Dtags="@GEN_227_UpdateAssociatedPartyPepType_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_227_UpdateAssociatedPartyPepType
@NetRevealGenericPermissionsAssociatedParty_D1
@NetRevealGenericPermissionsOther_D1
@GEN_227_UpdateAssociatedPartyPepType_D1
@ignore

Feature: Permissions - 227 - Associated Party - Update Associated Party PEP Type

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update associated party PEP type
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "Manual" Source on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Summary" tab on Associated Party Details Page
    And I make sure that PEP factor is set to Yes on Associated Party Details Page
    And I update PEP Type factor on Associated Party Details Page
    Then I assert that remembered PEP Type factor is present on Associated Party Details Page

    Examples:
      | user                           |
      | ISP AML Analyst                |
      | ISP AML Officer                |
      | ISP Relationship Manager       |
      | Assistant Relationship Manager |
      | ISP General Manager            |