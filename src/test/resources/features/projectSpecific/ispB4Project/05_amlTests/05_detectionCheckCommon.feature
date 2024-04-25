#mvn clean verify -Dcucumber.filter.tags=@DS01_Dets -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@B4AmlAll

Feature: 05 Testing all scenarios - Detection check

  Background:
    Given I set connection with SMBD server

  Scenario Outline: I verify that the given customer has desired detections present
    Then I assert that the number of detections is at least for the following customer, scenario and model
      | <viewID> | <scenarioPrefix> | <smId> |

    Examples:
      | viewID              | scenarioPrefix | smId |
      | AUTO_DS01HO_P01     | DS01           | 3300 |
      | AUTO_DS01HO_P02     | DS01           | 3300 |
      | AUTO_DS02HO_P01_ACC | DS02           | 3300 |
      | AUTO_DS02HO_P02_ACC | DS02           | 3300 |
      | AUTO_DS03HO_P01     | DS03           | 3300 |
      | AUTO_DS03HO_P02     | DS03           | 3300 |
      | AUTO_DS04HO_P01     | DS04           | 3300 |
      | AUTO_DS04HO_P02     | DS04           | 3300 |
      | AUTO_DS04HO_P03     | DS04           | 3300 |
      | AUTO_DS05HO_P01     | DS05           | 3300 |
      | AUTO_DS05HO_P02     | DS05           | 3300 |
      | AUTO_DS06HO_P01     | DS06           | 3300 |
      | AUTO_DS06HO_P02     | DS06           | 3300 |
      | AUTO_DS06HO_P03     | DS06           | 3300 |
      | AUTO_DS06HO_P04     | DS06           | 3300 |
      | AUTO_DS06HO_P05     | DS06           | 3300 |
      | AUTO_DS07HO_P01     | DS07           | 3300 |
      | AUTO_DS07HO_P02     | DS07           | 3300 |
      | AUTO_DS07HO_P03     | DS07           | 3300 |
      | AUTO_DS07HO_P04     | DS07           | 3300 |
      | AUTO_DS07HO_P05     | DS07           | 3300 |
      | AUTO_DS08HO_P01     | DS08           | 3300 |
      | AUTO_DS08HO_P02     | DS08           | 3300 |
      | AUTO_DS08HO_P03     | DS08           | 3300 |
      | AUTO_DS08HO_P04     | DS08           | 3300 |
      | AUTO_DS09HO_P01     | DS09           | 3300 |
      | AUTO_DS09HO_P02     | DS09           | 3300 |
      | AUTO_DS09HO_P03     | DS09           | 3300 |
      | AUTO_DS09HO_P04     | DS09           | 3300 |
      | AUTO_DS10HO_P01     | DS10           | 3300 |
      | AUTO_DS10HO_P02     | DS10           | 3300 |
      | AUTO_DS10HO_P03     | DS10           | 3300 |
      | AUTO_DS10HO_P04     | DS10           | 3300 |
      | AUTO_DS11HO_P01     | DS11           | 3300 |
      | AUTO_DS11HO_P02     | DS11           | 3300 |
      | AUTO_DS11HO_P03     | DS11           | 3300 |
      | AUTO_DS12HO_P01     | DS12           | 3300 |
      | AUTO_DS12HO_P02     | DS12           | 3300 |
      | AUTO_DS12HO_P03     | DS12           | 3300 |
      | AUTO_DS13HO_P01     | DS13           | 3300 |
      | AUTO_DS13HO_P02     | DS13           | 3300 |
      | AUTO_DS14HO_P01     | DS14           | 3300 |
      | AUTO_DS15HO_P01     | DS15           | 3300 |
      | AUTO_DS15HO_P02     | DS15           | 3300 |
      | AUTO_DS15HO_P03     | DS15           | 3300 |
      | AUTO_DS16HO_P01     | DS16           | 3300 |
      | AUTO_DS16HO_P02     | DS16           | 3300 |
      | AUTO_DS16HO_P03     | DS16           | 3300 |
      | AUTO_DS16HO_P04     | DS16           | 3300 |
      | AUTO_DS16HO_P05     | DS16           | 3300 |
      | AUTO_DS16HO_P06     | DS16           | 3300 |
      | AUTO_DS16HO_P07     | DS16           | 3300 |
      | AUTO_DS16HO_P08     | DS16           | 3300 |
      | AUTO_DS16HO_P09     | DS16           | 3300 |
      | AUTO_DS17HO_P01     | DS17           | 3300 |
      | AUTO_DS17HO_P02     | DS17           | 3300 |
      | AUTO_DS17HO_P03     | DS17           | 3300 |
      | AUTO_DS17HO_P04     | DS17           | 3300 |
      | AUTO_DS17HO_P05     | DS17           | 3300 |
      | AUTO_DS17HO_P06     | DS17           | 3300 |
      | AUTO_DS17HO_P07     | DS17           | 3300 |
      | AUTO_DS18HO_P01     | DS18           | 3300 |
      | AUTO_DS18HO_P02     | DS18           | 3300 |
      | AUTO_DS18HO_P03     | DS18           | 3300 |
      | AUTO_DS18HO_P04     | DS18           | 3300 |
      | AUTO_DS18HO_P05     | DS18           | 3300 |
      | AUTO_DS18HO_P06     | DS18           | 3300 |
      | AUTO_DS18HO_P07     | DS18           | 3300 |
      | AUTO_DS20HO_P01     | DS20           | 3300 |
      | AUTO_DS20HO_P02     | DS20           | 3300 |
      | AUTO_DS21HO_P01_ACC | DS21           | 3300 |
      | AUTO_DS21HO_P02_ACC | DS21           | 3300 |
      | AUTO_DS21HO_P03_ACC | DS21           | 3300 |
      | AUTO_DS22HO_P01     | DS22           | 3300 |
      | AUTO_DS23HO_P01     | DS23           | 3300 |
      | AUTO_DS24HO_P01     | DS24           | 3300 |
      | AUTO_DS24HO_P02     | DS24           | 3300 |
      | AUTO_DS24HO_P03     | DS24           | 3300 |
      | AUTO_DS25HO_P01     | DS25           | 3300 |
      | AUTO_DS25HO_P02     | DS25           | 3300 |
      | AUTO_DS25HO_P03     | DS25           | 3300 |
      | AUTO_DS25HO_P04     | DS25           | 3300 |
      | AUTO_DS25HO_P05     | DS25           | 3300 |
      | AUTO_DS26HO_P01     | DS26           | 3300 |
      | AUTO_DS26HO_P02     | DS26           | 3300 |
      | AUTO_DS26HO_P03     | DS26           | 3300 |
      | AUTO_DS26HO_P04     | DS26           | 3300 |
      | AUTO_DS26HO_P05     | DS26           | 3300 |
      | AUTO_DS27HO_P01     | DS27           | 3300 |
      | AUTO_DS27HO_P02     | DS27           | 3300 |
      | AUTO_DS27HO_P03     | DS27           | 3300 |
      | AUTO_DS27HO_P04     | DS27           | 3300 |
      | AUTO_DS27HO_P05     | DS27           | 3300 |
      | AUTO_DS28HO_P01     | DS28           | 3300 |
      | AUTO_DS28HO_P02     | DS28           | 3300 |
      | AUTO_DS28HO_P03     | DS28           | 3300 |
      | AUTO_DS28HO_P04     | DS28           | 3300 |
      | AUTO_DS28HO_P05     | DS28           | 3300 |
      | AUTO_DS29HO_P01     | DS29           | 3300 |
      | AUTO_DS29HO_P02     | DS29           | 3300 |

