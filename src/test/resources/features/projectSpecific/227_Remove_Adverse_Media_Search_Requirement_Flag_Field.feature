#mvn clean verify -Dcucumber.filter.tags="@PRO_227_Remove_Adverse_Media_Search_Requirement_Flag_Field" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_227_Remove_Adverse_Media_Search_Requirement_Flag_Field
@BHFSGEP-6487
@screenshot

Feature: Project Specific - 227 - Remove "Adverse Media Search Requirement Flag " field ( without ) In Batch file & RT

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Remove "Adverse Media Search Requirement Flag " field ( without ) In Batch file & RT
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "CDD Risk"
    When I click on link with text: "CDD Risk"
    Then I see text: "Adverse Media Risk" in: "cell_CDD_ContributionCheckName_1"
    And I see text: "Adverse Media:" in: "cell_CDD_ContributionInfo_1"

    Examples:
      | user  | id                          |
      | admin | QA3_CUS_6488_001_C_MAIN     |
      | admin | QA3_CUS_6488_001_P_MAIN     |
      | admin | QA3_CUS_6488_001_P_PROPERTY |
