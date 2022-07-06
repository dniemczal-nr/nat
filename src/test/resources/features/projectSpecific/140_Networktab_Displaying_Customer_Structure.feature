#mvn clean verify -Dcucumber.filter.tags="@PRO_140_Networktab_Displaying_Customer_Structure" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_140_Networktab_Displaying_Customer_Structure
@BHFSGEP-3443
@screenshot

Feature: Project Specific - 140 - Network tab--> Displaying the customer structure differently

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Network tab--> Displaying the customer structure differently
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link with text: "Network"
    And I click element by id: "EIMBHFS_CustomerKeyLines_exportBtn"

    Examples:
      | user  |
      | admin |

