#mvn clean verify -Dcucumber.filter.tags="@PRO_024_SubjectTreeViewsectionontheCustomersdetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_024_SubjectTreeViewsectionontheCustomersdetails
@BHFSGEP-1669
@screenshot

Feature: Project Specific - 024 - Subject Tree View section on the Customers details  - Verify Corporate/Personal Customers navigation to the proper customer Summary screen in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Corporate/Personal Customers Navigation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and category "<customerCategory>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I click on link with text: "<screen>"

    Examples:
      | user  | customerType | customerCategory | screen               |
      | admin | Corporate    | Connected Party  | Company Overview     |
      | admin | Personal     | Connected Party  | Biographical Summary |