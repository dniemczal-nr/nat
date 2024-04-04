#mvn clean verify -Dcucumber.filter.tags="@373_Send_Customer_ID_Containing_Backslash"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@373_Send_Customer_ID_Containing_Backslash
@BHFS-4651
@screenshot

Feature: Project Specific - 373 - Check if customer containing backslash was created

  Background:
    Given I open NetReveal Environment

  @BHFS-5363
  Scenario Outline: Check if customer containing backslash was created
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5363_WLM.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5363_WLM.xml" and store Response Info
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page


    Examples:
      | user    |
      | admin   |
