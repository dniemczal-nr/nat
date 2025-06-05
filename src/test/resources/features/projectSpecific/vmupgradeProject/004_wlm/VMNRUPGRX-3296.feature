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
    # Step 12
    Then I am searching for all customers on Customers Page
    Then I select the first available Customer on Customers Page
    Then I hover over element using xpath: "/html/body/table/tbody/tr[2]/td[2]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/span" and extract list using xpath: "/html/body/table/tbody/tr[2]/td[2]/div/div[2]/div/div/div[1]/div/div[1]/span[1]/ul/li/ul"
    Then I compare extracted list and it contains
      | AML - DAML                   |
      | AML - Legal Order            |
      | AML - Manual SAR             |
      | AML - Suspicious Activity    |
      | CDD - ODD                    |












    Examples:
      | user  |
      |test_live_supr        |
