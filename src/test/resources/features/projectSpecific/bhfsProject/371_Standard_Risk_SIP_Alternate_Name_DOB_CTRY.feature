#mvn clean verify -Dcucumber.filter.tags="@371_Standard_Risk_SIP_Alternate_Name_DOB_CTRY"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@371_Standard_Risk_SIP_Alternate_Name_DOB_CTRY
@BHFS-4670
@screenshot
@WIP

Feature: Project Specific - 371 - Check outcome for Standard Risk SIPs Alternate Name DOB and CTRY

  Background:
    And I open NetReveal Environment

  @BHFS-4893
  Scenario Outline: Check outcome for Standard Risk SIPs Alternate Name DOB and CTRY
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4893_WLM.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4893_WLM.xml" and store Response Info
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "WSR%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    Then I see text: "No records found" in: "dataTables_empty"
    When I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4893_WLM.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4893_WLM.xml" and temporary replace "CustomerTypeCode" with "P" and store Response Info
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I search remembered Customer ID on Customers Page
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    And I enter value: "WSR%" to text field with Id: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    Then I see text: "Delta Alternate Name against Factiva PFA for HR SI Persons" in: "cell_WLM_MatchCheck_Name_v47"
    And I see text: "Delta Alternate Name and DOB and CTRY against Factiva PFA for HR SI Persons" in: "cell_WLM_MatchCheck_Name_v47"

    Examples:
      | user     |
      | admin    |
