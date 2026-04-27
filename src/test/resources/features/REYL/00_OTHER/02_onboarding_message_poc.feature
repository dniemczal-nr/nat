@REYL_OB_POC

Feature: Process kafka message for onboarding POC

  Background:
    Given I open NetReveal Environment

  Scenario: Send a message via rest api on confluent kafka
    Given I prepare onboarding message from the following files
      | envelope | ./testFiles/IFS-RT/example/example.json             |
      | payload  | ./testFiles/IFS-RT/example/data_payload_example.xml |
    When I send the message to kafka "http://kafka.hub.reyl.fs.caws.local:8082/v3/clusters/MkU3OEVBNTcwNTJENDM2Qk/topics/STG4_nr-applications/records"
    Then I should receive 200 response code
    # later on add check if the message is processed correctly in the system, for now just check if the message is sent to kafka without any error
