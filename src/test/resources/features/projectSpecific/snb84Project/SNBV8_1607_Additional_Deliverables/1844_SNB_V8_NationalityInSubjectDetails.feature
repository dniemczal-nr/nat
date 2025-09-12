#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2162_SNB_V8_CustomerCIFInAlertResults" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBv8_1607_AdditionalDeliverables
@SNBV8-1844-NationalityInSubjectDetails

Feature: SNBV8-1731 - Display nationality of the customer in the subject details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                 |
      | admin | SNBV8-1844_Customer.txt |

  Scenario Outline: Fields display check on GUI
    When I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "SKT_CUST_ID_1844_001" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    And I click on tab with label: "Subject Details"
    And I see following fields in section
      | FIELD LABEL | SECTION NAME    |
      | Nationality | Subject Details |
    Then I see value: "Saudi Arabia" in text field: "Nationality"

    Examples:
      | user  |
      | admin |