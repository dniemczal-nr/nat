#mvn clean verify -Dcucumber.filter.tags="@375_Update_RCA_Flag_Customer"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@375_Update_RCA_Flag_Customer
@BHFS-5359
@screenshot

Feature: Project Specific - 375 - Update RCA flag and verify score

  Background:
    Given I open NetReveal Environment

  @BHFS-5374
  Scenario Outline: Update RCA flag and verify score
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5359_WLM.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5359_WLM.xml" and store Response Info
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click on RCA cloud
    And I select option: "Yes" from dropdown list with id: "EIM_CustomerPEPUpdate__CUSTOMER_PEP_FLAG"
    And I click element by id: "EIM_CustomerRCAUpdateEIM_CustomerRcaSave10"
    Then I see text: "Yes" in section: "pairRight fieldspan_EIMBHFS_CustomerIsPEP_CP  platformRedBackground"
    When I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "CDD%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I wait here for: "180" seconds
    And I select the first available alert on Customer Page
    Then I see "100" RCA value

    Examples:
      | user    |
      | admin   |
