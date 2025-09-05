#mvn clean verify -Dtags="@143" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@143
@NetReveal
@SWIFT_MX
@WLM

Feature: 143 Generation of multiple Alerts by single SWIFT message

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"

  @143-1
  @Positive
  @MQ
  @SWIFT_MX
  @REFMTMT6426
  Scenario: Swift MX message generates two WLM Alerts with one message
    Given I have a real time SWIFT message named "SWIFT_MX_mltpl_alert_msg_i#" with IDs:
      | 5 |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit current date on All Alerts screen
    And I count the Alerts with "SWIFT-mx_mltp_alert_5" ID before sending test message on All Alerts Page
    Then I am sending the real time SWIFT messages to MQ server
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit current date on All Alerts screen
    And I count the Alerts with "SWIFT-mx_mltp_alert_5" ID after sending test message on All Alerts Page