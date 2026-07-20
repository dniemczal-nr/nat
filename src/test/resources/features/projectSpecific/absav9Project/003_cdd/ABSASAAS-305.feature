#mvn clean verify -Dcucumber.filter.tags="@mk_testing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@regression_test

Feature: CDD Rescore

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I am searching for all customers on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I submit customer for rescore with "<reason>" reason on Customer Details Page
    And I navigate to "Audit Log" tab on Customer Details Page
    Then I see rescore reason in the table "EIM_CustAuditLog_Results_interactiveListTable"

    Examples:
      | user  | reason                        |
      | admin | Rescore required              |