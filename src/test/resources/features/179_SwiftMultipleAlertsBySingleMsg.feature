#mvn clean verify -Dtags="@179" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@179
@NetReveal
@SWIFT
@SWIFTMX
@WLM

Feature: 179 Generation of multiple Alerts by single SWIFT message

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"

  @179-1
  @Positive
  @MQ
  @SWIFT
  @REFMTMT6426
  Scenario: Swift MX message generates two WLM Alerts with one message
    Given I have a real time SWIFT message named "SWIFT_MX_mltpl_alert_msg_i#" with IDs:
      | 4 |

    When I go to the All Alerts page
    And I search for the the alert created today on All Alerts page
    And I count the Alerts with "SWIFT-mx_mltp_alert_4" ID before sending test message on All Alerts Page
    Then I am sending the real time SWIFT messages to MQ server
    And I go to the All Alerts page
    And I search for the the alert created today on All Alerts page
    And I count the Alerts with "SWIFT-mx_mltp_alert_4" ID after sending test message on All Alerts Page



