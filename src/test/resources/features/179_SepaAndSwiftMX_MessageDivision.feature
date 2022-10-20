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
    Given I have a real time SWIFT message named "testmultisepa_pacs003_i#" with IDs:
      | 4 |
    Then I am sending the real time SWIFT messages to MQ server
    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
    Then Messages are parsed into a list