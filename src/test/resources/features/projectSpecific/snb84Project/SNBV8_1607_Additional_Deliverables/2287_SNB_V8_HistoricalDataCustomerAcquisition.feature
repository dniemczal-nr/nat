#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2287_HistoricalDataCustomerAcquisition" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8_2282_SNB_V8_HistoricalWLMAlerts
@SNBV8-2287_HistoricalDataCustomerAcquisition

Feature: SNBV8-2287 - Historical Customer data acquisition

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                                 |
      | admin | SNBV8-2287_AL_ASSAD.txt                 |
      | admin | SNBV8-2287_BANIAS_REFINERY_COMPANY1.txt |
      | admin | SNBV8-2287_BANIAS_REFINERY_COMPANY2.txt |
      | admin | SNBV8-2287_Billy_Bob.txt                |
      | admin | SNBV8-2287_Brian_Sexton.txt             |
      | admin | SNBV8-2287_Ezedin_Abdel_Aziz_KHALIL.txt |
      | admin | SNBV8-2287_Jorge_Test.txt               |

  Scenario Outline: Verify if Customers are acquired
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<customerID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see following values in fields
      | FIELD NAME             | VALUE          |
      | CUST_NAME              | <customerName> |
      | CUSTOMER_SOURCE_REF_ID | <customerID>   |

    Examples:
      | user  | customerID    | customerName             |
      | admin | CUSTA10246    | AL ASSAD                 |
      | admin | DNR04CUSREF   | BANIAS REFINERY COMPANY1 |
      | admin | DNR03CUSREF   | BANIAS REFINERY COMPANY1 |
      | admin | CUSTA10123    | Billy Bob                |
      | admin | 4554214578    | Brian Sexton             |
      | admin | CUSTA10414    | Ezedin Abdel Aziz KHALIL |
      | admin | TEST_JSAML_33 | Jorge Test               |