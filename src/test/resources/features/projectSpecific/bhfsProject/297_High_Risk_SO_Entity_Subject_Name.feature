#mvn clean verify -Dcucumber.filter.tags="@PRO_297_High_Risk_SO_Entity_Subject_Name"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_297_High_Risk_SO_Entity_Subject_Name
@BHFSGEP-3000
@BHFSGEP-3001
@BHFSGEP-3002
@screenshot

Feature: Project Specific - 297 - High Risk SO Entity Subject Name

  Background:
    Given I open NetReveal Environment

  Scenario Outline: High Risk SO Entity Subject Name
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
    And I see value: "<check name1>" in cell: "4" in row: "1" in section id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47"
    And I see value: "<check name2>" in cell: "4" in row: "2" in section id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47"
    And I see value: "<match>" in cell: "5" in row: "1" in section id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47"
    And I see text: "<country>" in: "platformHighlighted"

    Examples:
      | user  | id             | wlm                   | match    | check name1                                               | check name2                                                           | country |
      | admin | 1611_TestQA_03 | W%                    | Entity   | Delta Subject Name against Factiva PFA for HR SO Entities | Delta Subject Name and CTRY against Factiva PFA for HR SO Entities    | China   |
      | admin | 1611_TestQA_04 | WSR230607000000785181 | Entity   | Delta Subject Name against Factiva PFA for SR SO Entities | Delta Subject Name and CTRY against Factiva PFA for SR SO Entities    | Germany |
      | admin | 1611_TestQA_05 | W%                    | Personal | Delta Alternate Name against Factiva PFA for HR PEPS      | Delta Alternate Name and DOB and CTRY against Factiva PFA for HR PEPS | Belarus |