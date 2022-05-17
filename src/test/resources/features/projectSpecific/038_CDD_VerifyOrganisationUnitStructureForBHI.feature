#mvn clean verify -Dcucumber.filter.tags="@PRO_038_CDD_VerifyOrganisationUnitStructureForBHI" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_038_CDD_VerifyOrganisationUnitStructureForBHI
@BHFSGEP-922
@screenshot

Feature: Project Specific - 038 - Verify Organisation Unit Structure For BHI- verify the organisation unit structure name and description in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Organisation Unit Structure For BHI
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    Then I see value: "SHA" in field: "ab-value ab-control ab-text-field"
    And I see value: "GRO" in field: "ab-value ab-control ab-text-field"
    And I see value: "BHFS" in field: "ab-value ab-control ab-text-field"

    Examples:
      | user                       |
      | admin                      |