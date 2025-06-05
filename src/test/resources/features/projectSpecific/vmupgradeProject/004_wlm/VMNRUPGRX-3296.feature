#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3296
@wlm_regression
@full_regression

@mk_testing

Feature: [VMNRUPGRX-3296] - WLM Case WF Menu Items should be removed and not visible.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in dropdown list are displayed
    # Step 1
    When I log into NetReveal as "<user>"

    # Step 2
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    Then I click element by id: "EIM_CreateCase_VM__DOMAIN_ID"
    Then I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE                       |
      | DOMAIN_ID          | AML - DAML                   |
      | DOMAIN_ID          | AML - Legal Order            |
      | DOMAIN_ID          | AML - Manual SAR             |
      | DOMAIN_ID          | AML - Suspicious Activity    |
      | DOMAIN_ID          | CDD - ODD                    |

    Then I click button with label: "Cancel"
    # Step 3
    And I am on Main Menu
    Then I open menu item: "My Work->My Alerts->My Active Alerts"
    When I hover over element with title: "Link alert(s) to a new case" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"

    Then I compare extracted list and it contains
    | AML - DAML                   |
    | AML - Legal Order            |
    | AML - Manual SAR             |
    | AML - Suspicious Activity    |
    | CDD - ODD                    |

    Then I hover over element using xpath: "/html/body/div[1]/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/div[1]/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 4
    And I am on Main Menu
    Then I open menu item: "My Work->My Cases->My Active Cases"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[2]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[2]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |

    # Step 5
    And I am on Main Menu
    Then I open menu item: "Group Work->All Alerts"
    Then I change search view to "Watch List Manager" on All Alerts Page
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |

    # Step 6
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active   |
    Then I select the first available alert on All Alerts Page
    Then I assert that Key Action "Link to Current/New/Existing Case" is not present on Alert Details Page
    # Step 7
    Then I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects20"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    Then I click element by id: "VMEIM_AlertSubjects_AssociatedPartiestab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # step 8
    Then I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Entities30"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[4]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[4]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    Then I click element by id: "EIM_AlertEntitiesAccounttab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[4]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[4]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    Then I click element by id: "EIM_EntityAlertTransactionstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[4]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[4]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 9
    And I am on Main Menu
    Then I open menu item: "Group Work->Hibernated Alerts"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 10
    And I am on Main Menu
    Then I open menu item: "Group Work->Alerting Subjects"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 11
    And I am on Main Menu
    Then I open menu item: "Back Office->Subjects->Customers"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 12/13
    Then I am searching for all customers on Customers Page
    Then I select the first available Customer on Customers Page
    Then I click element by id: "EIM_EntityDetails_ToolbarEIM_Toolbar_LinkEntityToNewCaseEIM_Toolbar_MainActionButton10"
    Then I click element by id: "EIM_CreateCase_VM__DOMAIN_ID"
    Then I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE                       |
      | DOMAIN_ID          | AML - DAML                   |
      | DOMAIN_ID          | AML - Legal Order            |
      | DOMAIN_ID          | AML - Manual SAR             |
      | DOMAIN_ID          | AML - Suspicious Activity    |
      | DOMAIN_ID          | CDD - ODD                    |
    Then I click button with label: "Cancel"
    # Step 14
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td[2]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td[2]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 15/16
    Then I click element by id: "EIM_CustTransHeadtab"
    Then I click element by id: "VMEIM_CustomerTransListPersonaltab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 17
    Then I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    Then I click element by id: "VMAML_CustomerAlerts_AMLOpentab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    Then I click element by id: "VMCDD_CustomerAlerts_CDDOpentab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    Then I click element by id: "WLM_CustomerAlerts_EinInt_v46tab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 18
    Then I click element by id: "EIM_CustAssocSubjectsHeadSubjectstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[4]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[4]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    Then I click element by id: "VMEIM_CustomerOtherAssociatedPartiestab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[4]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[4]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 19
    And I am on Main Menu
    Then I open menu item: "Back Office->Subjects->Associated Parties"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 20
    Then I search any Associated Party on Associated Parties Page
    Then I select the first available Associated Party on Associated Parties Page
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td[2]/div/div[2]/div/div/div[1]/div/div[2]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td[2]/div/div[2]/div/div/div[1]/div/div[2]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 21
    Then I click element by id: "EIM_AssociatedPartySummary_Alertstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 22
    Then I click element by id: "EIM_AssociatedPartySummary_Subjectstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 23
    And I am on Main Menu
    Then I open menu item: "Back Office->Accounts"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[4]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[4]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 24
    Then I search all account on Accounts Page
    Then I select the first available account on Accounts Page
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[2]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[2]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 25
    Then I click element by id: "EIM_ReCustAccountHeadTranstab"
    Then I click element by id: "VMEIM_CustomerAccTransListtab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 26
    Then I click element by id: "EIM_ReSubjectAccDetAlertsHeadAlertstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 27
    And I am on Main Menu
    Then I open menu item: "Back Office->Transactions"
    Then I click element by id: "VMAML_CustomerAccAlerts_AMLOpentab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 28
    Then I enter value: "01/01/2015" to text field with Id: "VMEIM_TransactionsSearch__EIM_TransactionsSearchDateBetween__FROM"
    Then I search all Transactions on Transactions Page
    Then I select the first available Transaction on Transactions Page
    # Step 29
    Then I click element by id: "EIM_ViewTransactionSummaryAlertstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 30
    Then I click element by id: "EIM_ViewTransactionSummaryCasestab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[2]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[1]/div/div[2]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 31
    And I am on Main Menu
    Then I open menu item: "Dashboards->Detection Dashboard"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[2]/div/div/table/tbody/tr[5]/td/div/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[2]/div/div/table/tbody/tr[5]/td/div/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 32
    And I am on Main Menu
    Then I open menu item: "Group Work->All Cases"
    Then I search any Case on Alert Details Page
    Then I select the first available case on All Cases Page
    # Step 33
    Then I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3"
    Then I click element by id: "EIM_EntityCaseTransactionstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 34
    Then I click element by id: "EIM_CaseEntitiesRelatedAlertstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 35
    Then I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects2"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    Then I click element by id: "VMEIM_OtherAssociatedPartiestab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td[1]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    # Step 36
    Then I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3"
    Then I click element by id: "EIM_CaseEntitiesRelatedAlertstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    Then I click element by id: "EIM_CaseEntitiesAccountstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |
    Then I click element by id: "EIM_EntityCaseTransactionstab"
    Then I hover over element using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[3]/td/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |


    Examples:
      | user  |
      |test_live_supr        |
