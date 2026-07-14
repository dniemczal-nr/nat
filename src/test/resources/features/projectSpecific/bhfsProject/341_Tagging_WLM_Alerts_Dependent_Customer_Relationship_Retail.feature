#mvn clean verify -Dcucumber.filter.tags="@341_Tagging_WLM_Alerts_Dependent_Customer_Relationship_Retail" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@341_Tagging_WLM_Alerts_Dependent_Customer_Relationship_Retail
@BHFS-4463
@screenshot

Feature: Project Specific - 341 - Check if message is processed as expected
  Background:
    Given I open NetReveal Environment

  @BHFS-4538
  Scenario Outline: Check if alerts are displaying and available
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4538_CUS_A.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4538_CUS_A.xml" and store Response Info
    And I wait here for: "25" seconds
    And I open menu item: "Back Office->Subject->Customers"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    When I select the first available Customer on Customers Page
    Then I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "WSR" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    And I am getting Alert ID from main content on Alert Details Page
#    Then I see alert on DB with "PROSPECT" customer code and "CA" flag value and remembered customer
    When I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4538_CUS_A.xml" and temporary replace "CustomerCategoryCode" with "RETAIL" and store Response Info
    And I click element by id: "back"
    And I wait here for: "40" seconds
    And I make sure that value is set to descending on Alert Details Page
    And I select the first available alert on Customer Page
    And I am getting Alert ID from main content on Alert Details Page
#    Then I see alert on DB with "RETAIL" customer code and "ODD" flag value and remembered customer

    Examples:
      | user   |
      | admin  |