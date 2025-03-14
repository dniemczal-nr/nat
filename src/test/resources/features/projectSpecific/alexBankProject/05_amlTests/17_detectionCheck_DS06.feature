#mvn clean verify -Dcucumber.filter.tags=@05_detectionCheck_DS01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@B4AMLDS01

Feature: 17 Testing scenario DS06 - Detection check

  Background:
    Given I set connection with SMBD server

  Scenario Outline: I verify that the given customer has desired detections present
    Then I assert that the number of detections is at least for the following customer, scenario and model
      | <customerID> | <scenarioPrefix> | <smId> |

    Examples:
      | customerID      | scenarioPrefix | smId |
      | AUTO_DS06HO_P01 | DS06           | 3200 |
      | AUTO_DS06HO_P02 | DS06           | 3200 |
      | AUTO_DS06HO_P03 | DS06           | 3200 |
      | AUTO_DS06HO_P04 | DS06           | 3200 |
      | AUTO_DS06HO_P05 | DS06           | 3200 |
