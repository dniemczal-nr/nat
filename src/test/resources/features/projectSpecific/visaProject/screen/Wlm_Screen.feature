#mvn clean verify -Dcucumber.filter.tags=@wlmPaymentScreening -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true "-Dmaven.surefire.debug=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.xcompiler=NONE" -Dapplication.environment=visa_azureqa3

 @Visa_Regression
Feature: Validation of screen for wlm positive scenario

  Scenario: Validate paymentId for wlm Payment screening detection on Alert Details Page
    Given I prepare request for all screening detection
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 03/01/2026 |
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on All Alerts Page
    And I click Alert Detail header to navigate to Alert Details page
    Then I assert payment Id display in Alert Management tab
    And I click on Related Alerts tab on Alert Details page
    And I assert the presence of related alert with same payment Id
    And I click on payment Id to navigate to Payment Details page
    And I assert that the title of the page contains: "Payment:"
    And I assert payment Id on Payment Details page

  @Visa_Screening
  Scenario: Validate paymentId for wlm Entity screening detection on Alert Details Page
    Given I prepare request for all screening detection
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 03/01/2026 |
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Sanctions & PEP" in typeSubType dropdown
    And I select the first available alert on All Alerts Page
    And I click Alert Management tab to navigate to Alert Details page
    Then I assert payment Id display in Alert Management tab
    And I click on payment Id to navigate to Payment Details page
    And I assert that the title of the page contains: "Payment:"
    And I assert payment Id on Payment Details page

  @Visa_Screening
  Scenario: Validate paymentId for Live Monitoring screening detection on Alert Details Page
    Given I prepare request for all screening detection
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Fraud-Payment view on All Alerts:
      | field     | value      |
      | Date From | 03/01/2026 |
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Fraud - Payment B2BC" in typeSubType dropdown
    And I select the first available alert on All Alerts Page
    Then I assert payment Id display in Alert Management tab
    And I click on payment Id to navigate to Payment Details page
    And I assert that the title of the page contains: "Payment:"
    And I assert payment Id on Payment Details page