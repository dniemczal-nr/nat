#mvn clean verify -Dcucumber.filter.tags="@337_Error_Displays_Clicking_Customer_Summary_Alert.feature" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@337_Error_Displays_Clicking_Customer_Summary_Alert.feature
@BHFS-4380
@screenshot

Feature: Project Specific - 337 - Check if alerts are displaying and available

  Background:
    Given I open NetReveal Environment

  @BHFS-4477
  Scenario Outline: Check if alerts are displaying and available
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "<testFile>" and store Response Info
    And I send xml RT messages via REST API from file "<testFile>" and store Response Info
    And I open menu item: "Back Office->Subject->Customers"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I clear field with title: "Alert Identifier"
    And I click element with title: "Alert Identifier"
    Then I get Alert ID from main content on Alert Details Page
    When I click element by id: "back"
    And I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I click element with title: "Alert Identifier"
    Then I get Alert ID from main content on Alert Details Page
    When I click element by id: "back"
    And I click element by id: "CDDBHFS_CustomerAlerts_CDDOpentab"
    And I click element with title: "Alert Identifier"
    Then I get Alert ID from main content on Alert Details Page
    When I click element by id: "back"
    Then I see text: "Customer: " in section: ""

    Examples:
      | user   | testFile                                                  |
      | admin  | ./testFiles/realTimeMessages/message_4546_KYB.xml         |
      | admin  | ./testFiles/realTimeMessages/message_4439_IDV.xml         |

  @BHFS-4477
  Scenario Outline: Check if alerts are displaying and available
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I click element by id: "EIMBHFS_WLMAlertsSearch_CheckReason_tokenised_dropdown_EIMBHFS_AlertsSearch"
    And I select value: "Personal" from multi-choice dropdown list with name: "WLM_CHECK_REASON"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                |
      | Type/Sub-Type   | Sanctions & PEP      |
    And I select the first available alert on All Alerts Page
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects20_spanicon"
    And I click element with title: "Name:"
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I clear field with title: "Alert Identifier"
    And I click element with title: "Alert Identifier"
    Then I get Alert ID from main content on Alert Details Page
    When I click element by id: "back"
    And I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I click element with title: "Alert Identifier"
    Then I get Alert ID from main content on Alert Details Page
    When I click element by id: "back"
    And I click element by id: "WLMBHFS_CustomerAlerts_EinInt_v46tab"
    And I click element with title: "Alert Identifier"
    And I click element by id: "WLMBHFS_BatchAlertDetails_Section_EimInt_v47tab"
    Then I get Alert ID from main content on Alert Details Page
    When I click element by id: "back"
    Then I see text: "Customer: " in section: ""

    Examples:
      | user   |
      | admin  |
