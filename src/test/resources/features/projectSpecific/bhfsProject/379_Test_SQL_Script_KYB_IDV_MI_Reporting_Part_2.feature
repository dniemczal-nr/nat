#mvn clean verify -Dcucumber.filter.tags="@379_Test_SQL_Script_KYB_IDV_MI_Reporting_Part_2"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@379_Test_SQL_Script_KYB_IDV_MI_Reporting_Part_2
@BHFS-4856
@screenshot

Feature: Project Specific - 379 - Check alert in DB after creation and Assign to me

  Background:
    Given I open NetReveal Environment

  @BHFS-4940
  Scenario Outline: Check alert in DB after creation and Assign to me
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4940_IDV.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4940_IDV.xml" and store Response Info
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "CDD%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    When I run action: "Assign To Me" with reason: ""
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    Then I see alert on DB and check first assign timestamp for remembered customer
    And I see alert on DB and check create timestamp for remembered customer

    Examples:
      | user    |
      | admin   |

  @BHFS-4940
  Scenario Outline: Check alert in DB after creation and close alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4940_IDV.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4940_IDV.xml" and store Response Info
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "CDD%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    And I run action: "Assign To Me" with reason: ""
    And I click element by text: "Recommend to Pass"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    And I click element by text: "Assign"
    And I enter value: "test cddinvestigator" to text field: "USER_NAME"
    And I click element by id: "Search"
    And I click on link with text: "test cddinvestigator"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    And I logout
    And I log into NetReveal as "test-cddsupervisor"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "CDD%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    And I click element by text: "Close Pass"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    Then I see alert on DB and check first assign timestamp for remembered customer
    And I see alert on DB and check create timestamp for remembered customer
    And I see alert on DB and check close timestamp for remembered customer

    Examples:
      | user    |
      | admin   |

  @BHFS-4940
    @WIP
  Scenario Outline: Check alert in DB after creation and close alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4940_IDV.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4940_IDV.xml" and store Response Info
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "CDD%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    And I run action: "Assign To Me" with reason: ""
    And I click element by text: "Recommend to Fail"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    And I click element by text: "Assign"
    And I enter value: "test cddinvestigator" to text field: "USER_NAME"
    And I click element by id: "Search"
    And I click on link with text: "test cddinvestigator"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    And I logout
    And I log into NetReveal as "test-cddsupervisor"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "CDD%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    And I click element by text: "Close Fail"
    And I enter value: "test" to text field with Id: "CDDBHFS_ReasonAndCommentIDVEdit__CDDIDV_Comment"
    And I click element by id: "Save"
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    Then I see alert on DB and check first assign timestamp for remembered customer
    And I see alert on DB and check create timestamp for remembered customer
    And I see alert on DB and check close timestamp for remembered customer

    Examples:
      | user    |
      | admin   |