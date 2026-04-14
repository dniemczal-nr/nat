#mvn clean verify -Dcucumber.filter.tags="@328_Open_CDD_KYC_Alerts_Alert_ID_Field_Link"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@328_Open_CDD_KYC_Alerts_Alert_ID_Field_Link
@BHFS-4228
@screenshot

Feature: Project Specific - 328 - Verifying CDD Alerts Link Field on Customer Screen CDD-KYC tab

  Background:
    Given I open NetReveal Environment

@BHFS-4260
Scenario Outline: Check if CDD Alerts can be open from Customer CDD-KYC tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "<type/sub-type>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<active/inactive>" from dropdown list with name: "ACTIVE_FLAG"
    And I am searching for all alerts on All Alerts Page
    And I click element by id: "Search"
    And I select the first available link on customer All Alerts Page
    And I click first link in field id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I click first link in field id: "CDDBHFS_CustomerAlerts_CDDOpentab"
    And I select the first available alert on Customer Page

    Examples:
      | user  | active/inactive   | type/sub-type                   |
#      | admin | Active            | CDD - ODD                       |
      | admin | Active            | CDD - Customer Acceptance       |
#      | admin | Active            | CDD - IDV                       |
