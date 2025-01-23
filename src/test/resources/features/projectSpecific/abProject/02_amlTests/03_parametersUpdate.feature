#mvn clean verify -Dcucumber.filter.tags=@DS01_UI -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AlexBankAmlTestsPrereq
@04_parameterUpdateAB

Feature: 04 ISP_DATA_LABEL_PARAMETERS - update

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I update ISP_DATA_LABEL_PARAMETERS for following org unit
    When I update ISP_DATA_LABEL_PARAMETERS for following org unit
      | <parameter> | <value> | <orgunit> |

    Examples:
      | parameter                  | value | orgunit |
      | STRUCTURING_CASHAMOUNT_MAX | 20000 | GRO     |
      | STRUCTURING_AMOUNT_MIN     | 30000 | GRO     |
      | STRUCTURING_AMOUNT_MAX     | 45000 | GRO     |
#      | STRUCTURING_CASHAMOUNT_MAX | 20000 | 00037   |
#      | STRUCTURING_AMOUNT_MIN     | 30000 | 00037   |
#      | STRUCTURING_AMOUNT_MAX     | 45000 | 00037   |
#      | STRUCTURING_CASHAMOUNT_MAX | 20000 | 80030   |
#      | STRUCTURING_AMOUNT_MIN     | 30000 | 80030   |
#      | STRUCTURING_AMOUNT_MAX     | 45000 | 80030   |