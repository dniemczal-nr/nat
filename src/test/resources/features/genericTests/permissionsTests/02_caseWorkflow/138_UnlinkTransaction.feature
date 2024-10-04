#mvn clean verify -Dcucumber.filter.tags="@GEN_138_UnlinkTransaction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
@OOTB_EIM
@GEN_138_UnlinkTransaction

Feature: Permissions - 138 - Case - Unlink a Transaction

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink a transaction
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value               |
      | Date From | 01/01/2000          |
      | Status    | Under Investigation |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    And I link Transaction if there is no Transaction linked on Case Details Page
    And I get first Transaction Id on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Transaction is not present on Case Details Page

    Examples:
      | user  |
      | admin |