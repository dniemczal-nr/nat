#mvn clean verify -Dcucumber.filter.tags="@327_Verifying_Alerts_In_Alert_Section_On_Customer_Screen"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@327_Verifying_Alerts_In_Alert_Section_On_Customer_Screen
@BHFS-4053
@screenshot

Feature: Project Specific - 327 - Verifying KYB Alerts In Alert Section On Customer Screen

  Background:
    Given I open NetReveal Environment

@BHFS-4116
  Scenario Outline: Check if KYC Alerts can be open from Customer Screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<active/inactive>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I get Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I am getting Customer ID on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter remembered value: "customerName" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click on link with text: "Alerts"
    And I select the first available alert on Customer Page
    And I click first link in field id: "back"
    And I click on link with text: "Open CDD/KYC Alerts"
    And I select the first available alert on Customer Page
    And I click first link in field id: "back"
    And I click on link with text: "Summary"
    And I click first link in field id: "EIMBHFS_CustomerAlertsListtab"
    And I select the first available alert on Customer Page

    Examples:
      | user  | active/inactive   | status                          |
      | admin | Active            | New                             |
      | admin | Active            | Business Entity in Review       |
      | admin | Active            | Business Entity Review Complete |
      | admin | Inactive          | Closed - Verified               |
      | admin | Inactive          | Closed - Rejected               |

  @BHFS-4181
  Scenario Outline: Check if Alerts can be open from Customer Screen (WLM)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "<active/inactive>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I am getting Customer ID on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter remembered value: "customerName" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    And I click on link with text: "Alerts"
    And I select the first available alert on Customer Page
    And I click first link in field id: "back"
    And I click on link with text: "Open WLM Alerts"
    And I select the first available alert on Customer Page
    And I click first link in field id: "back"
    And I click on link with text: "Summary"
    And I click first link in field id: "EIMBHFS_CustomerAlertsListtab"
    And I select the first available alert on Customer Page

    Examples:
      | user  | active/inactive   | status                          |
      | admin | Active            | Under Review                    |