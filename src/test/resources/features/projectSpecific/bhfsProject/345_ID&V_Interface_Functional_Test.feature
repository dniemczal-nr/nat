#mvn clean verify -Dcucumber.filter.tags="@338_Reopened_Status_WLM_Level_1_group" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@345_ID&V_Interface_Functional_Test
@BHFS-4002
@screenshot

Feature: Project Specific - 345 - Check if IDV Interface is working properly

  Background:
    Given I open NetReveal Environment

  @BHFS-4438
  Scenario Outline: Check if IDV Interface is producing customer alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4439_IDV.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4439_IDV.xml" and store Response Info
    And I open menu item: "Back Office->Subject->Customers"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    Then I see at least: "1" rows in section: "EIMBHFS_CustomerAlertsList_interactiveListTable"

    Examples:
     | user   |
     | admin  |