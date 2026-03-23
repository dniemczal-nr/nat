#mvn clean verify -Dcucumber.filter.tags="@PRO_229_Customer_And_CP_That_Produces_No_Hits" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_229_Customer_And_CP_That_Produces_No_Hits
@BHFSGEP-6543
@screenshot

Feature: Project Specific - 229 - Customer and CP that produces no Hits

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Customer and CP that produces no Hits
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Adverse Media"
    And I see text: "Investigation Outcome:" in: "pairLeft captionspan_ArachnysBHFS_InvestigationOutcome"
    And I see text: "No hits" in: "pairRight fieldspan_ArachnysBHFS_InvestigationOutcome "
    And I see link with text: "Search From"
    And I see link with text: "Search To"
    And I see link with text: "Hits"
    And I see value: "No" in cell: "3" in row: "2" in section id: "ArachnysBHFS_AdverseMedia"
    And I see link with text: "Navigator URL"

    Examples:
      | user  | id                         |
      | admin | Main-BHFS-RT-C-6363-QA-004 |
      | admin | CP-BHFS-RT-C-6363-QA-004   |
      | admin | Main-BHFS-RT-P-6363-QA-003 |
#      | admin | CP-BHFS-RT-P-6363-QA-003   |