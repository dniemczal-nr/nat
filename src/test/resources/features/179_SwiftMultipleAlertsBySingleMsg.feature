#mvn clean verify -Dtags="@179" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@179
@NetReveal
@SWIFT
@Transformers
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
    Then I am sending the real time SWIFT messages to MQ server
    When I go to the All Alerts page
    And I search for the the alert created today on All Alerts page
    Then I check that search result contains multiple alerts on All Alerts page
    Then I count the messages with "SWIFT-mx_mltp_alert_4" ID on All Alerts Page
