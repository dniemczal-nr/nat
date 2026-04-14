#mvn clean verify -Dcucumber.filter.tags="@411_IDVInterfaceProcessCustomer" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@411_IDVInterfaceProcessCustomer
@BHFS-7294
@screenshot

Feature: Project Specific - 411 - IDV Interface Process Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: IDV - 411 - Interface Process Customer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation (IDV)" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Under Investigation (IDV): Key Actions"

    Examples:
      | user  | id         |
      | admin | CDD_QA_142 |