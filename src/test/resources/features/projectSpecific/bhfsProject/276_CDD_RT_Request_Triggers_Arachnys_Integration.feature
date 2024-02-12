#mvn clean verify -Dcucumber.filter.tags="@PRO_276_CDD_RT_Request_Triggers_Arachnys_Integration"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_276_CDD_RT_Request_Triggers_Arachnys_Integration
@BHFSGEP-7177
@screenshot

Feature: Project Specific - 276 - CDD RT Request triggers Arachnys integration

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD RT Request triggers Arachnys integration
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Adverse Media"
    And I see value: "Investigation Outcome:" in field: "pairLeft captionspan_ArachnysBHFS_InvestigationOutcome"
    And I see text: "Hits pending investigation" in: "pairRight fieldspan_ArachnysBHFS_InvestigationOutcome "
    And I see link with text: "https://app.arachnys.com/workflow/#/project/121342"
    And I see link with text: "CDD Risk"
    When I click on link with text: "CDD Risk"
    Then I see text: "Adverse Media Risk" in: "cell_CDD_ContributionCheckName_1"
    And I see text: "Adverse Media: Hits pending investigation" in: "cell_CDD_ContributionInfo_1"

    Examples:
      | user  | id                |
      | admin | BHFSGEP_6883_QA01 |