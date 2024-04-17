#mvn clean verify -Dcucumber.filter.tags="@376_Send_KYB_Review_Message_No_CustomerCategoryCode"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@376_Send_KYB_Review_Message_No_CustomerCategoryCode
@BHFS-5223
@screenshot

Feature: Project Specific - 376 - Send KYB Review message through API with no CustomerCategoryCode

  Background:
    Given I open NetReveal Environment

  @BHFS-5335
  Scenario Outline: Send KYB Review message through API with no CustomerCategoryCode
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5335_KYB.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5335_KYB.xml" and store Response Info
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I select value: "KYB_Review" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I see text: "Check not required" in: "pairRight fieldspan_ArachnysBHFS_InvestigationOutcome "
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "CDD%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    Then I see status: "Business Entity in Review"
    And I see any text in section: "pairRight fieldspan_CDDBHFS_KYB_KYP_URL"
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_5335_KYB.xml" and temporary replace "Address" with "Buemo Basmanti" and store Response Info
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I select value: "KYB_Review" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I see text: "Check not required" in: "pairRight fieldspan_ArachnysBHFS_InvestigationOutcome "
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "CDD%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    Then I see status: "New"
    And I see any text in section: "pairRight fieldspan_CDDBHFS_KYB_KYP_URL"

    Examples:
      | user    |
      | admin   |
