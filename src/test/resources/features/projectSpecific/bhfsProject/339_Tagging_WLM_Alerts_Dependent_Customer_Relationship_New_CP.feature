#mvn clean verify -Dcucumber.filter.tags="@339_Tagging_WLM_Alerts_Dependent_Customer_Relationship_New_CP" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@339_Tagging_WLM_Alerts_Dependent_Customer_Relationship_New_CP
@BHFS-4463
@screenshot

Feature: Project Specific - 339 - Check if message is processed as expected
  Background:
    Given I open NetReveal Environment

  @BHFS-3876
  Scenario Outline: Check if message is processed as expected
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_3876_CUS.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_3876_CUS.xml" and store Response Info
    And I open menu item: "Back Office->Subject->Customers"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    When I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I select the first available alert on Customer Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I see alert on DB with "CONNECTED_PARTY" customer code and "null" flag value and remembered customer

    Examples:
      | user   |
      | admin  |