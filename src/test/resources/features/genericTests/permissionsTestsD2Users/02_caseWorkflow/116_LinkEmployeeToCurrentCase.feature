#mvn clean verify -Dcucumber.filter.tags="@GEN_116_LinkEmployeeToCurrentCase_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase2
@GEN_116_LinkEmployeeToCurrentCase
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase1_D2
@GEN_116_LinkEmployeeToCurrentCase_D2

Feature:  Permissions - 116 - Case - Link Employee(s) to Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link employee(s) to current case (mass action)
    When I log into NetReveal as "admin" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                       |
      | Assignment        | admin                       |
      | Type/Sub-Type     | AML - Correspondent Banking |
      | Description       | BEST                        |
      | Organization Unit | ISP-Head Office             |
      | Score             | 55                          |
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    And I link Employee with Org Unit "ISP-Head Office" to Alert in Employee Section on Alert Details Page
    And I close NetReveal Environment
    And I open NetReveal Environment
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    And I get first available Employee Name on Alert Details Page
    And I select first available Employee checkbox on Alert Details Page
    And I link Employee to current Case on Alert Details Page (Mass Action)
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Case Details Page
    Then I assert that Employee is linked to Case in Employee Tab on Case Details Page

    Examples:
      | user                          |
      | ISP L2 Supervisor             |
      | ISP L2 Analyst                |
      | ISP Competence Center Manager |
      | ISP QA Team                   |