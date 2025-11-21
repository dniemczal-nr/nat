#mvn clean verify -Dcucumber.filter.tags="@GEN_018_LinkCustomerToCurrentAlertDpa" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_Linking
@GEN_018_LinkCustomerToCurrentAlertDpa

Feature: Permissions - 018 - Alert - Link Customer To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link customer to current alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/01/2000 |
      | Active/Inactive | Active     |
      | Type/Sub-Type   | <type>     |
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I link Customer "<customerId>" To current Alert in Customers tab on Alert Details Page
    Then I assert that remembered Customer is present on Alert Details Page
    When I select remembered Customer on Alert Details Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Alerts tab on Customer Details Page
    And I logout
#    Then I assert that Alert with remembered id is present on Customer Details Page

    # TO DO: Add automatically iteration number to customerID
    Examples:
      | user  | type                      | customerId                 |
      | admin | AML - Suspicious Activity | TA_DPA_CustAmlAlertMan_P-1 |
      #| admin | AML - Suspicious Activity | TA_DPA_CustAmlAlertMan_N-1  - No such customer - TO DO |
      | admin | CDD - ODD                 | TA_DPA_CustCddAlertMan_P-1 |
      #| admin | CDD - ODD                 | TA_DPA_CustCddAlertMan_N-1 - No such customer - TO DO |