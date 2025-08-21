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

