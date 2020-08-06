#mvn clean verify -Dtags="@GEN_014_LinkCustomerToNewAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_014_LinkCustomerToNewAlert
@ignore

Feature: Permissions - 014 - Alert - Link Customer To New Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link customer to new alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Alerts tab on Customer Details Page
    And I link Customer To new Alert in Alerts tab on Customer Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Alert Details Page
    Then I assert that remembered Customer is present on Alert Details Page
    When I select remembered Customer on Alert Details Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Alerts tab on Customer Details Page
    Then I assert that remembered alert description is present on Customer Details Page

    Examples:
      | user                           |
	  | aml_officer                    |
	  | relationship_manager           |
	  | assistant_relationship_manager |
	  | general_manager                |