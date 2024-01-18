#mvn clean verify -Dcucumber.filter.tags="@334_Pop-ups_Check_Risk_Factor" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@334_Pop-ups_Check_Risk_Factor
@BHFS-4296

Feature: Project Specific - 333 - Check for pop-ups in IDV_Review

  Background:
    Given I open NetReveal Environment

  @BHFS-4403
  Scenario Outline: Check for duplicates of Status in filters
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page

    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I select value: "No" from dropdown list with name: "PEP_FLAG"
    And I select value: "IDV-Review" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click on PEP cloud
    And I select option: "Yes" from dropdown list with id: "EIM_CustomerPEPUpdate__CUSTOMER_PEP_FLAG"
    And I click element by id: "EIM_CustomerPEPUpdateEIM_CustomerPersonalPEPSave10"
    Then I see text: "Yes" in section: "pairRight fieldspan_EIMBHFS_CustomerIsPEP_CP  platformRedBackground"
    And I click on PEP type cloud
    And I select option: "Domestic" from dropdown list with id: "EIM_CustomerPersonalPEPType__CUSTOMER_PEP_TYPE"
    And I click element by id: "EIM_CustomerPersonalPEPTypeEIMCustomerPersonalPEPTypeSave10"
    And I click element by id: "popup_null__EIMBHFS_BioSummary_CustomerName_CP__EIM_CustomerPersonalNameRO"




    And I make sure that select view is set to "<viewType>" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "<active/inactive_1>" from dropdown list with name: "ACTIVE_FLAG"
    Then I do not see option value: "<status>" from dropdown list with name: "STATUS_ID"
    When I select value: "<active/inactive_2>" from dropdown list with name: "ACTIVE_FLAG"
    Then I see one value: "<status>" in dropdown list with name: "STATUS_ID"
    When I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I click element by id: "Search"
    Then I see at least: "1" rows in All Alerts section
    And I see one option: "<status>" from dropdown list with id: "EIMBHFS_AlertsSearchResults_interactiveListTable_EIMBHFS_AlertStatusResourceKey_filterCell_0"
    When I select option: "<status>" from dropdown list with id: "EIMBHFS_AlertsSearchResults_interactiveListTable_EIMBHFS_AlertStatusResourceKey_filterCell_0"
    Then I see at least: "1" rows in All Alerts section

    Examples:
      | user   | viewType           | active/inactive_1 | status       | active/inactive_2 |
      | admin  | Generic            | Inactive          | Under Review | Active            |
      | admin  | Watch List Manager | Inactive          | Under Review | Active            |
      | admin  | Generic            | Active            | Confirmed    | Inactive          |
      | admin  | Watch List Manager | Active            | Confirmed    | Inactive          |