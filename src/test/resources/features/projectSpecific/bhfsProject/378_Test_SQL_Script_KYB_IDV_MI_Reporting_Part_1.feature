#mvn clean verify -Dcucumber.filter.tags="@378_Test_SQL_Script_KYB_IDV_MI_Reporting_Part_1"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@378_Test_SQL_Script_KYB_IDV_MI_Reporting_Part_1
@BHFS-4856
@screenshot

Feature: Project Specific - 378 - Check alert in DB after creation and Assign to me

  Background:
    Given I open NetReveal Environment

  @BHFS-4934
  Scenario Outline: Check alert in DB after creation and Assign to me
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "CDD%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
#    When I run action: "Assign To Me" with reason: ""
    And I click element by text: "Assign"
    And I enter value: "test cddinvestigator" to text field: "USER_NAME"
    And I click element by id: "Search"
    And I click on link with text: "test cddinvestigator"
    And I select option: "Alert Ready For Treatment" from dropdown list with id: "WLMBHFS__ReasonAndCommentEdit__REASON_CODE"
    And I click element by id: "Save"
#    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
#    Then I see alert on DB and check first assign timestamp for remembered customer
#    And I see alert on DB and check create timestamp for remembered customer

    Examples:
      | user    |
      | admin   |

#  @BHFS-4934
#  Scenario Outline: Check alert in DB after creation and close alert
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
#    And I open menu item: "Back Office->Subjects->Customers"
#    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
#    And I search remembered Customer ID on Customers Page
#    And I click element by id: "Search"
#    And I select the first available Customer on Customers Page
#    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
#    And I enter value: "CDD%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
#    And I select the first available alert on Customer Page
#    And I run action: "Assign To Me" with reason: ""
#    And I click element by text: "Review Completed"
#    And I enter value: "test cddinvestigator" to text field: "USER_NAME"
#    And I click element by id: "Search"
#    And I click on link with text: "test cddinvestigator"
#    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
#    And I click element by id: "Save"
#    And I click element by text: "Close - Accept"
#    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
#    And I click element by id: "Save"
#    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
#    Then I see alert on DB and check first assign timestamp for remembered customer
#    And I see alert on DB and check create timestamp for remembered customer
#    And I see alert on DB and check close timestamp for remembered customer
#
#    Examples:
#      | user    |
#      | admin   |