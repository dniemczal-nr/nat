#mvn clean verify -Dcucumber.filter.tags=@DS01_Dets -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@B4AmlAll

Feature: 05 Testing scenario DS01 - Detection check

  Background:
    Given I set connection with SMBD server

  Scenario Outline: I verify that the given customer has desired detections present
    Then I assert that the number of detections is at least for the following customer, scenario and model
      | <customerID> | <scenarioPrefix> | <smId> |

    Examples:
      | customerID      | scenarioPrefix | smId |
      | AUTO_DS01HO_P01 | DS01           | 3200 |
      | AUTO_DS01HO_P02 | DS01           | 3200 |
      | AUTO_DS02HO_P01 | DS02           | 3200 |
      | AUTO_DS02HO_P02 | DS02           | 3200 |
      | AUTO_DS03HO_P01 | DS03           | 3200 |
      | AUTO_DS03HO_P02 | DS03           | 3200 |
      | AUTO_DS04HO_P01 | DS04           | 3200 |
      | AUTO_DS04HO_P02 | DS04           | 3200 |
      | AUTO_DS04HO_P03 | DS04           | 3200 |
      | AUTO_DS05HO_P01 | DS05           | 3200 |
      | AUTO_DS05HO_P02 | DS05           | 3200 |
      | AUTO_DS06HO_P01 | DS06           | 3200 |
      | AUTO_DS06HO_P02 | DS06           | 3200 |
      | AUTO_DS06HO_P03 | DS06           | 3200 |
      | AUTO_DS06HO_P04 | DS06           | 3200 |
      | AUTO_DS06HO_P05 | DS06           | 3200 |

