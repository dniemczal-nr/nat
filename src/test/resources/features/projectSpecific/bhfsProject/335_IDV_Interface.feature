#mvn clean verify -Dcucumber.filter.tags="@333_Check_Duplicates_Status_In_filters" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@335_IDV_Interface
@BHFS-4002
@screenshot

Feature: Project Specific - 335 - Check if IDV interface work properly

  Background:
    Given I open NetReveal Environment

  @BHFS-4417
  Scenario Outline: Check response time for All Alerts Search - WLM View List
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subject->Customers"
    And I enter value: "BHFS-QA-4002-*" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I make sure that ID is set to descending on Customers Page
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4002_IDV.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4002_IDV.xml" and store Response Info
    And I click element by id: "Search"
    Then I check if first customer name has changed on Customers Page
    When I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    Then I see text: "New (IDV)" in: ""

    Examples:
      | user   |
      | admin  |