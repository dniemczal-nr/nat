#mvn clean verify -Dcucumber.filter.tags="@374_Verify_Successful_Services_Manager_Error_Suppression"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#TO-DO Add-Again
#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@374_Verify_Successful_Services_Manager_Error_Suppression
@BHFS-4495
@screenshot

Feature: Project Specific - 374 - Verify successful Services Manager Error Suppression

  Background:
    Given I open NetReveal Environment

  @BHFS-5033
  Scenario Outline: Verify successful Services Manager Error Suppression
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5033_CUS.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5033_CUS.xml" and store Response Info
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5033_CUS.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5033_CUS.xml" and expect failure

    Examples:
      | user    |
      | admin   |
