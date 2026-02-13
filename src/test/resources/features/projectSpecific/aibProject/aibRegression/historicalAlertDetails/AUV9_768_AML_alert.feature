#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@AIB_HistoricalAlertDetails
@AUV9-768

Feature: Historical Alert Details - AML - AUV9-768 - Check if Historical Data fields are shown properly

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if there are proper fields in Historical Data Details and Historical Data Audit Log screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching customer by Customer ID "CUST-AIB18-N-TEST1-5" on Customers Page
    And I select the first available Customer Name on Customers Page
    And I navigate to "Historical Data" tab on Customer Details Page
    And I click alert by ID "A202505087018" in Historical Data tab on Customer Details Page


    Examples:
      | user  | userFullName | action | initStatus | toStatus |
      | admin | System User  | Assign | New        | New      |