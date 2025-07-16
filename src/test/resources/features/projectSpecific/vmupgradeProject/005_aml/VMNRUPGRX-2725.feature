#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-2725" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-2725
@aml_regression
@full_regression

Feature: [VMNRUPGRX-2725] - Group Work-> All Alerts(Generic view)-> Alerted Account ID field is not working in Supplementary Attributes section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify field operation for Alerted Account ID in Supplementary Attributes section on All Alerts Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I execute the following query and get an account id
      | SELECT DISTINCT v.ACCOUNT_SOURCE_REF_ID as ACCOUNT_ID FROM V_ACCOUNTS_SEARCH_RESULTS v LEFT OUTER JOIN ALERT_REASONS ar ON v.ACCOUNT_ID=ar.REASON_RAISED_ON_ID WHERE v.ORGUNIT_CODE IN ('VMAMLA','VMBENE','VMEMP','VMUK','GRO','SHA') AND ar.REASON_SOURCE_SYSTEM='SMBD' AND ar.REASON_RAISED_ON_NAME='Account' |
    And I enter the remembered accountId into the field with xpath "//input[@id='VMEIM_SearchAccount__VMEIM_SearchAccountSourceRefId']"
    And I click button with label: "Search"
    And I click on element with XPath: "(//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]//a)[1]"
    And I click on element with XPath: "//a[@id='EIM_ReSubjectAccDetAlertsHeadAlertstab']"
    And I hover over element using xpath: "//*[@id='EIM_InvestigatAlertLinkAccountsEIM_CreateNewAlertLinkToAccounts2']" and click element using xpath: "//*[@id='EIM_InvestigatAlertLinkAccountsAML_SA_CreateNewAlertLinkToAccountsOneClickEIM_CreateNewAlertLinkToAccounts20']"
    And I click on element with XPath: "//a[@id='back']"
    And I wait here for: "2" seconds
    And I expand section with XPath: "//div[@id='outerSectionEIM_EntityAlertsSearch']//span[contains(@class,'minMaxButton') and @role='button']"
    And I am clearing search criteria on All Alerts Page
    And I click element by id: "EIM_EntityAlertsSearch__EIM_SearchAlertCreatedBetween__TO"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I get table with name "EIM_InvestigatAlertLinkAccounts_interactiveListTable" and store in TABLE_CONTENT
    And I remember all values from column "Alert Identifier" in TABLE_CONTENT as "visibleAlertIds"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I enter the remembered accountId into the field with xpath "//input[@id='VMEIM_AlertsSearch__VM_EIM_AlertAcctID']"
    And I click button with label: "Search"
    And I get table with name "VMEIM_AlertsSearchResults_interactiveListTable" and store in TABLE_CONTENT
    And I remember all values from column "Alert Identifier" in TABLE_CONTENT as "visibleAlertIdsAllAlerts"
    Then I assert the list "visibleAlertIds" matches the list "visibleAlertIdsAllAlerts"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I hover over element using xpath: "//*[@id='EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Entities30']" and click element using xpath: "//*[@id='EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Entities_AccountsEIM_AlertDetailsAssembleViewCaseInformation_Entities20']"
    And I click element by id: "EIM_AlertEntitiesAccountEIM_LinkAccToAlert2"
    And I enter the remembered accountId into the field with xpath "//input[@id='VMEIM__SearchAccount_Search__VMEIM__SearchAccount_AccountNumber']"
    And I click button with label: "Search"
    And I select the first available account on Accounts Page
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I enter the remembered accountId into the field with xpath "//input[@id='VMEIM_SearchAccount__VMEIM_SearchAccountSourceRefId']"
    And I click button with label: "Search"
    And I click on element with XPath: "(//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]//a)[1]"
    And I click on element with XPath: "//a[@id='EIM_ReSubjectAccDetAlertsHeadAlertstab']"
    And I expand section with XPath: "//div[@id='outerSectionEIM_EntityAlertsSearch']//span[contains(@class,'minMaxButton') and @role='button']"
    And I am clearing search criteria on All Alerts Page
    And I click element by id: "EIM_EntityAlertsSearch__EIM_SearchAlertCreatedBetween__TO"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I get table with name "EIM_InvestigatAlertLinkAccounts_interactiveListTable" and store in TABLE_CONTENT
    And I remember all values from column "Alert Identifier" in TABLE_CONTENT as "visibleAlertIds1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I enter the remembered accountId into the field with xpath "//input[@id='VMEIM_AlertsSearch__VM_EIM_AlertAcctID']"
    And I click button with label: "Search"
    And I get table with name "VMEIM_AlertsSearchResults_interactiveListTable" and store in TABLE_CONTENT
    And I remember all values from column "Alert Identifier" in TABLE_CONTENT as "visibleAlertIdsAllAlerts1"
    Then I assert the list "visibleAlertIds1" matches the list "visibleAlertIdsAllAlerts1"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |