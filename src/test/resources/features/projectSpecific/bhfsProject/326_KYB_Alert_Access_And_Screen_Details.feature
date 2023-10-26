#mvn clean verify -Dcucumber.filter.tags="@326_KYB_Alert_Access_And_Screen_Details" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@326_KYB_Alert_Access_And_Screen_Details
@BHFS-3710
@screenshot

Feature: Project Specific - 323 - Check for KYB Alert Screen Details and Access

  Background:
    Given I open NetReveal Environment

@BHFS-4024
  Scenario Outline: Check if KYC Alert Screen accessible and is properly propagated
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    Then I am getting Alert ID from first Alert on All Alerts Page
    When I make sure that select view is set to "Generic" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see page with title: "CDD - KYB Alert"
    And I see header with name: "Assemble and View Alert Information"
    And I see link with text: "Key Actions"
    And I see header with name: "KYB Alert Details"
    And I see text: "KYB Details" in section: "ab-collapse expanded"
    And I see text: "People And Dates" in section: "ab-collapse expanded"
    And I see any text in section: "CustRefID"
    And I see any text in section: "CDDKYB_SubjectName"
    And I see any text in section: "TypeSubType"
    And I see any text in section: "OrgUnit"
    When I am updating description area with text on Alert Details Page
    Then I see any text in section: "KYB_Orbis_ID"
    And I see any text in section: "KYB_KYP_URL"
    And I see any text in section: "KYB_BvD_Search_Result"
    And I see any text in section: "KYB_BvD_Review_Result"
    And I see any text in section: "KYB_BvD_Source "
    And I see any text in section: "KYB_BvD_Source_Date"

    Examples:
      | user  |
      | admin |

@BHFS-4025
  Scenario Outline: Check if KYC Alert Screen accessible and is properly propagated from Customer Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I get Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I am getting Customer ID on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter remembered value: "customerName" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available Customer on Customers Page
    And I click first link in field id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I enter remembered value: "alertId" to text field with ID: "EIMBHFS_CustomerAlerts_AllAlerts_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page
    And I click first link in field id: "back"
    And I navigate to "Summary" tab on Customer Details Page
    And I click first link in field id: "EIMBHFS_CustomerAlertsListtab"
    And I navigate to "Summary" tab on Customer Details Page
    And I enter remembered value: "alertId" to text field with ID: "EIMBHFS_CustomerAlertsList_interactiveListTable_EIMBHFS_SubjectDetAlertsList_alertID_filterCell_0"
    And I select the first available alert on Customer Page

    Examples:
      | user  |
      | admin |

#Need work
@BHFS-4026
Scenario Outline: Check if KYC Alert Screen accessible and is properly propagated
  When I log into NetReveal as "<user>"
  And I am on Main Menu
  And I open menu item: "My Work->My Alerts"
  When I make sure that select view is set to "Generic" on All Alerts Page
  And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
  And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
  And I am searching for all alerts on All Alerts Page
  Then I see at least: "1" rows in All Alerts section
  When I make sure that select view is set to "Watch List Manager" on All Alerts Page
  And I select the first available alert on All Alerts Page
  And I select key action "Assign to me" on Alert Details Page
  And I am on Main Menu
  And I open menu item: "My Work->My Alerts"
  And I am searching for an alert with a remembered id on All Alerts Page

#Need work
  Examples:
    | user  |
    | admin |



