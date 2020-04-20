#mvn clean verify -Dtags="@AddOrUpdateCustomerMonitoringStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@UpdateCustomerPep
@Ignore

Feature: Permissions - 204 - Customer - Update Customer PEP

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update customer PEP
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page


    Examples:
      | user  |
      | admin |