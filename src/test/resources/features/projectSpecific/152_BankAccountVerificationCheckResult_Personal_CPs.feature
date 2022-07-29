#mvn clean verify -Dcucumber.filter.tags="@PRO_152_BankAccountVerificationCheckResult_Personal_CPs" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_152_BankAccountVerificationCheckResult_Personal_CPs
@BHFSGEP-3036
@screenshot

Feature: Project Specific - 152 - New "Bank Account Verification Check Result" field for Personal Customers/CPs (ID&V)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: New "Bank Account Verification Check Result" field for Personal Customers/CPs (ID&V)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I click element by id: "EIMBHFS_OtherCustAttributesPartition"
    And I am searching for all customers with type "<customerType>" and category "<category>"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I click on link with text: "ID&V"
    Then I see text: "Bank Account Verification Check Result" in : "EIMBHFS_CustIDV"

    Examples:
      | user  | customerType | category        |
      | admin | Personal     |                 |
      | admin |              | Connected Party |