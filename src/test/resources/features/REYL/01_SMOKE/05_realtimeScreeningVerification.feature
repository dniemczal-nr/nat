#mvn clean verify -Dcucumber.filter.tags=@REYL_SMOKE_08 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_SMOKE
@REYL_SMOKE_05
@TC-005
@ignore
Feature: 01 Smoke - 05 - Realtime screening

  Background:
    Given I open NetReveal Environment

  Scenario: Send onboarding message to Kafka and verify response code
    Given I prepare onboarding message from the following files
      | envelope | ./testFiles/IFS-RT/example/example.json             |
      | payload  | ./testFiles/IFS-RT/example/data_payload_example.xml |
    When I send the message to kafka "http://kafka.hub.reyl.fs.caws.local:8082/v3/clusters/MkU3OEVBNTcwNTJENDM2Qk/topics/STG4_nr-applications/records"
    Then I should receive 200 response code
