#mvn clean verify -Dcucumber.filter.tags="@PRO_296_High_Risk_SO_Person_Subject_Name"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_296_High_Risk_SO_Person_Subject_Name
@BHFSGEP-2966
@BHFSGEP-2999
@screenshot

Feature: Project Specific - 296 - High Risk SO Person Subject Name

  Background:
    Given I open NetReveal Environment

  Scenario Outline: High Risk SO Person Subject Name
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I enter value: "<wlm>" to text field with Id: "EIMBHFS_CustomerAlerts_AllAlerts_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIMBHFS_CustomerAlerts_AllAlerts_interactiveListTable_wrapper"
    Then I see value: "FACTIVA PFA" in cell: "3" in row: "1" in section id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47"
    And I see value: "Delta Subject Name against Factiva PFA for HR PEPS" in cell: "4" in row: "1" in section id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47"
    And I see value: "Delta Subject Name and DOB and CTRY against Factiva PFA for HR PEPS" in cell: "4" in row: "2" in section id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47"
    And I see value: "Personal" in cell: "5" in row: "1" in section id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47"
    And I see text: "<dob>" in: "platformHighlighted"
    And I see text: "<country>" in: "platformHighlighted"

    Examples:
      | user  | id              | wlm                   | dob        | country |
      | admin | 1611_TestQA_001 | W%                    | 1954-11-23 | Belarus |
#      | admin | 1611_TestQA_002 | WSR230607000000785188 | 1956-12-24 | Ghana   |