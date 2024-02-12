#mvn clean verify -Dcucumber.filter.tags="@335_IDV_Interface" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@335_IDV_Interface
@BHFS-4002
@screenshot

Feature: Project Specific - 335 - Check if IDV interface work properly

  Background:
    Given I open NetReveal Environment

  @BHFS-4439
  Scenario Outline: Check response time for All Alerts Search - WLM View List
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4439_IDV.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4439_IDV.xml" and store Response Info
    And I open menu item: "Back Office->Subject->Customers"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    Then I see text: "Customer received from external source system" in: " COMMENT_TEXT"
    And I see text: "System User" in: " PERFORMED_BY"
    And I see text: "No Status" in: " FROM_STATUS"

    Examples:
      | user   |
      | admin  |