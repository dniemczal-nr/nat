#mvn clean verify -Dcucumber.filter.tags=@DS01_Dets -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@B4AmlAll

Feature: 05 Testing scenario DS01 - Detection check

  Background:
    Given I set connection with SMBD server

  Scenario Outline: I verify that the given customer has desired detections present
    Then I assert that the number of detections is at least for the following customer, scenario and model
      | <customerID> | <scenarioPrefix> | <smId> |

    Examples:
      | customerID           | scenarioPrefix | smId |
      | PB01_DS01HO_CUST_P02  | DS01           | 3200 |
      | PB01_DS01HO_CUST_P01  | DS01           | 3200 |
      | PB01_DS02HO_CUST_P01 | DS01           | 3200 |
      | PB01_DS02HO_CUST_P02 | DS01           | 3200 |
