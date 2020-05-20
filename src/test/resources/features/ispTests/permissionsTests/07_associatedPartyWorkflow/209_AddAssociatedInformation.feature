#mvn clean verify -Dtags="@AddAssociatedInformationToAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@UpdateRCA
@AddAssociatedInformationToAssociatedParty

Feature: Permissions - 209 - Associated Party - Add Associated Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add associated information to associated party
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "MANUAL" Source on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Associated Information" tab on Associated Party Details Page
    And I add Associated Information about Arrest Details on Associated Party Details Page
    Then I assert that correct Associated Information about Arrest Details is present on Associated Party Details Page

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |