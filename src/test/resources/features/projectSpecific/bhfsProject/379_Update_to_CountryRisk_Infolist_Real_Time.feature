#mvn clean verify -Dcucumber.filter.tags="@378_Test_SQL_Script_KYB_IDV_MI_Reporting_Part_1"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@379_Update_to_CountryRisk_Infolist_Real_Time
@BHFS-5439
@screenshot

Feature: Project Specific - 379 - Update to CountryRisk infolist - Real Time test

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Update to CountryRisk infolist - Real Time test
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click on link with text: "CDD Risk"

    Examples:
      | user    |
      | admin   |