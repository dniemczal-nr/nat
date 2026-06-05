#mvn clean verify -Dcucumber.filter.tags=@wlmPaymentScreening -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true "-Dmaven.surefire.debug=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.xcompiler=NONE" -Dapplication.environment=visa_azureqa3

@Visa_Screen @Visa_Regression @Visa_Regression_Small
Feature: Validation of screen for all screening Detections scenarios

  Scenario: Validate paymentId for wlm Payment screening detection on Alert Details Page
    Given I prepare request for all screening detection
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    When I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Date From     | 01/02/2026            |
      | Type/Sub-Type | Transaction Filtering |
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
    And I click Alert Detail header to navigate to Alert Details page
    Then I assert payment Id display in Alert Management tab
    And I click on Related Alerts tab on Alert Details page
    And I assert the presence of related alert with same payment Id
    And I click on payment Id to navigate to Payment Details page
    And I assert that the title of the page contains: "Payment:"
    And I assert payment Id on Payment Details page

  Scenario: Validate paymentId for wlm Entity screening detection on Alert Details Page
    Given I prepare request for all screening detection
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    When I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Date From     | 01/02/2026            |
      | Type/Sub-Type | Sanctions & PEP       |
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
    And I click Alert Management tab to navigate to Alert Details page
    Then I assert payment Id display in Alert Management tab
    And I click on payment Id to navigate to Payment Details page
    And I assert that the title of the page contains: "Payment:"
    And I assert payment Id on Payment Details page

  Scenario: Validate paymentId for Live Monitoring screening detection on Alert Details Page
    Given I prepare request for Live monitor screening detection
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    When I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    And I am on Main Menu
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

  Scenario: Validate payment details for wlm Payment screening detection on Payment Detail Page
    Given I prepare request for Entity and Payment screening detection
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    When I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Date From     | 01/02/2026            |
      | Type/Sub-Type | Transaction Filtering |
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
    And I click Alert Detail header to navigate to Alert Details page
    And I click on payment Id to navigate to Payment Details page
    Then I validate that the following tabs are displayed on Payment Details page:
      | tabName              |
      | Summary              |
      | Alerts               |
      | Cases                |
    And I assert that Payment Details section visible and validate the following headers with values from request:
      | headerName                        |
      | Original Transaction ID           |
      | Rescreening Flag                  |
      | Action                            |
      | Version                           |
      | Network Mode                      |
      | Status Code                       |
      | Language Indicator                |
      | Origin Transaction ID             |
      | Transaction Type                  |
      | Settlement Currency               |
      | Base Currency                     |
      | Instructed Currency               |
      | Instructed Amount (Major/Decimal) |
      | Settlement Amount (Major/Decimal) |
      | Additional Information            |
      | Unstructured Information          |
    And I click on "Payment Notes" tab and validate the following headers with values from request:
      | headerName                 |
      | Purpose                    |
      | Contra Payment Notes       |
      | Message Instructions       |
      | Creditor Agent Instruction |
      | Additional Message Info    |
      | Source Of Funds            |
    And I click on "Payment Purpose" tab and validate the following headers with values from request:
      | headerName          |
      | Purpose Code        |
      | Purpose Description |
    And I click on "Invoice Details" tab and validate the following headers with values from request:
      | headerName      |
      | Invoice Number  |
      | Invoice Details |
      | PO Number       |
    And I click on "Payment Customers" tab and validate the following headers with values from request:
      | headerName               |
      | Entity Sub Type          |
      | ID                       |
      | Parent ID                |
      | Profile ID               |
      | Rescreening Flag         |
      | BID                      |
      | BIC                      |
      | Name                     |
      | Alternate Name           |
      | Nationality              |
      | Sender Reference Number  |

  Scenario: Validate Visa specific fields for Personal Entity
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching with customer name "Shahabuddin DELAWAR" and customer with type "Personal"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Biographical Summary"
    And I see and expand "Other Classification Attributes" section
    And I assert that "Organization Unit,BIC,Registration Country Name" is displayed

  Scenario: Validate Visa specific fields for Corporate Entity
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching with customer name "Johnathan D. Doe" and customer with type "Corporate"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Company Overview"
    And I see and expand "Other Classification Attributes" section
    And I assert that "Organization Unit,BIC,Registration Country Name" is displayed
