#mvn clean verify -Dcucumber.filter.tags="@344_Inaccurate_Customer_Details_Updated_Comment_Displayed_CDD_IDV_Alert_Audit " rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@344_Inaccurate_Customer_Details_Updated_Comment_Displayed_CDD_IDV_Alert_Audit
@BHFS-4583
@screenshot

Feature: Project Specific - 344 - Check if Audit log is showing proper comment
  Background:
    Given I open NetReveal Environment

  @BHFS-4658
  Scenario Outline: Check if Audit log is showing proper comment
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4439_IDV.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4439_IDV.xml" and store Response Info
    And I open menu item: "Back Office->Subject->Customers"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I select the first available alert on Customer Page
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    Then I see text: "IDV Alert created" in: ""

    Examples:
      | user   |
      | admin  |