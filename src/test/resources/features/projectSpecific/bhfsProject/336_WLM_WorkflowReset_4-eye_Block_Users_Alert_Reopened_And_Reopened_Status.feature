#mvn clean verify -Dcucumber.filter.tags="@336_WLM_WorkflowReset_4-eye_Block_Users_Alert_Reopened_And_Reopened_Status" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@336_WLM_WorkflowReset_4-eye_Block_Users_Alert_Reopened_And_Reopened_Status
@BHFS-4464
@screenshot

Feature: Project Specific - 336 - Check Timestamps of new Alert are as expected

  Background:
    Given I open NetReveal Environment

  @BHFS-4560
  Scenario Outline: Check Timestamps of new Alert are as expected
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4560_WLM.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4560_WLM.xml" and store Response Info
    And I open menu item: "Back Office->Subject->Customers"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "W%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    And I am getting Alert ID from main content on Alert Details Page
#    Then I make sure that on DB Timestamps have same value for remembered Alert ID

    Examples:
      | user   |
      | admin  |