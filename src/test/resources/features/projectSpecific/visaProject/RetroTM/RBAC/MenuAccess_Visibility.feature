#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@VisaRBAC @VisaRTMMenuVisibility @Visa_B2BC_RBAC @Visa_Regression_Small @Visa_Regression

Feature: Test of accessibility of NetReveal menu items for B2BC RTM users

  Background:
    Given I open NetReveal Environment

  @MenuItems_B2bcAmlAnalyst @Amit_123
  Scenario: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "test_b2bc_aml_a_01"
    And I am on Main Menu
    Then I assert the following menu items are accessible
      | page                                 | title            | isItemAvailable | isStepActive |
      | My Work->Home                        | Home Page        | is              | is           |
      | My Work->My Alerts->My Active Alerts | My Alerts        | is              | is           |
      | My Work->My Cases->My Active Cases   | My Cases         | is              | is           |
      | Group Work->All Alerts               | Search Alerts    | is              | is           |
      | Group Work->All Cases                | Search All Cases | is              | is           |
