#mvn clean verify -Dcucumber.filter.tags="@PRO_228_Customer_And_CP_That_Produces_Hits" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_228_Customer_And_CP_That_Produces_Hits
@BHFSGEP-6542
@screenshot

Feature: Project Specific - 228 - Customer and CP that produces Hits

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Customer and CP that produces Hits
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Adverse Media"
    And I see text: "Investigation Outcome:" in: "pairLeft captionspan_ArachnysBHFS_InvestigationOutcome"
    And I see text: "Hits Pending Investigation" in: "pairRight captionspan_ArachnysBHFS_InvestigationOutcome"
    And I see link with text: "Search From"
    And I see link with text: "Search To"
    And I see link with text: "Hits"
    And I see value: "Yes" in cell: "3" in row: "2" in section id: "ArachnysBHFS_AdverseMedia"
    And I see link with text: "Navigator URL"

    Examples:
      | user  | id                         |
      | admin | Main-BHFS-RT-6363-QA-C-001 |
      | admin | CP-BHFS-RT-CP-6363-QA-001  |
      | admin | Main-BHFS-RT-P-6363-QA-002 |
      | admin | CP-BHFS-RT-P-6363-QA-002   |
      | admin | CP-BHFS-RT-CP-6363-QA-001  |

