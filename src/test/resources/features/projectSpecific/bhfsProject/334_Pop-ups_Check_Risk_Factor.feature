#mvn clean verify -Dcucumber.filter.tags="@334_Pop-ups_Check_Risk_Factor"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@334_Pop-ups_Check_Risk_Factor
@BHFS-4296

Feature: Project Specific - 334 - Check for pop-ups in IDV_Review

  Background:
    Given I open NetReveal Environment

  @BHFS-4403
  Scenario Outline: Check for duplicates of Status in filters
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I make sure that CDD/KYC Risk Attributes view is set to "ab-collapse collapsed" on Customers Page
    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I select value: "No" from dropdown list with name: "PEP_FLAG"
    And I select value: "IDV-Review" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I select value: "Corporate" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click on PEP cloud
    And I select option: "Yes" from dropdown list with id: "EIM_CustomerPEPUpdate__CUSTOMER_PEP_FLAG"
    And I click element by id: "EIM_CustomerPEPUpdateEIM_CustomerPersonalPEPSave10"
    Then I see text: "Yes" in section: "pairRight fieldspan_EIMBHFS_CustomerIsPEP_CP  platformRedBackground"
    When I click on PEP type cloud
    And I select option: "Domestic" from dropdown list with id: "EIM_CustomerPersonalPEPType__CUSTOMER_PEP_TYPE"
    And I click element by id: "EIM_CustomerPersonalPEPTypeEIMCustomerPersonalPEPTypeSave10"
    And I click element by id: "EIMBHFS_BioSummary_CddRiskDivider_CP"
    And I click element by id: "popup_null__EIMBHFS_BioSummary_CustomerName_CP__EIM_CustomerPersonalNameRO"
    And I click element by class: "cs-icon cs-icon-delete"
    And I click element by id: "popup_null__EIMBHFS_BioSummary_Address_CP__EIM_CustomerAddressRO"
    And I click element by class: "cs-icon cs-icon-delete"
    And I click element by id: "popup_null__EIMBHFS_Email1_CP__EIM_CTR_EMAIL"
    And I click element by class: "cs-icon cs-icon-delete"
    And I click element by id: "popup_null__EIMBHFS_BioSummary_Phone_CP__EIM_CTR_Phone"
    And I click element by class: "cs-icon cs-icon-delete"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I select value: "IDV-Review" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I select value: "Corporate" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click on RCA cloud
    And I select option: "Yes" from dropdown list with id: "EIM_CustomerPersonalPEPType__CUSTOMER_PEP_TYPE"
    And I click element by id: "EIM_CustomerRCAUpdateEIM_CustomerRcaSave10"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I select value: "No" from dropdown list with name: "ON_OTHER_WATCH_LIST_FLAG"
    And I select value: "IDV-Review" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I select value: "Corporate" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click on Other Watch cloud
    And I select option: "Yes" from dropdown list with id: "EIM_CustomerOnWatchListUpdate__CUSTOMER_ON_WATCH_LIST"
    And I click element by id: "EIM_CustomerOnWatchListUpdateEIM_CustomerOnWatchListSave10"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I select value: "IDV-Review" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I select value: "Corporate" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I select value: "No" from dropdown list with name: "SANCTIONED_FLAG"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click on Sanctioned cloud
    And I select option: "Yes" from dropdown list with id: "EIM_CustomerSanctionedUpdate__CUSTOMER_SANCTIONED"
    And I click element by id: "EIM_CustomerSanctionedUpdateEIM_CustomerSanctionedSave10_spanicon"

    Examples:
      | user   |
      | admin  |