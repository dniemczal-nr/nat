#mvn clean verify -Dcucumber.filter.tags=@DS01_UI -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@IspAmlTestsPrereq00035
@IspAmlTestsPrereq00037
@IspAmlTestsPrereq80023
@IspAmlTestsPrereq80026
@IspAmlTestsPrereq80030
@IspAmlTestsPrereq80031
@IspAmlTestsPrereq80061
@04_parameterUpdate

Feature: 04 ISP_DATA_LABEL_PARAMETERS - update

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I update ISP_DATA_LABEL_PARAMETERS for following org unit
    When I update ISP_DATA_LABEL_PARAMETERS for following org unit
      | <parameter> | <value> | <orgunit> |

    Examples:
      | parameter                  | value | orgunit |
      | STRUCTURING_CASHAMOUNT_MAX | 20000 | 80026   |
      | STRUCTURING_AMOUNT_MIN     | 30000 | 80026   |
      | STRUCTURING_AMOUNT_MAX     | 45000 | 80026   |
      | STRUCTURING_CASHAMOUNT_MAX | 20000 | 00037   |
      | STRUCTURING_AMOUNT_MIN     | 30000 | 00037   |
      | STRUCTURING_AMOUNT_MAX     | 45000 | 00037   |
      | STRUCTURING_CASHAMOUNT_MAX | 20000 | 80030   |
      | STRUCTURING_AMOUNT_MIN     | 30000 | 80030   |
      | STRUCTURING_AMOUNT_MAX     | 45000 | 80030   |
      | STRUCTURING_CASHAMOUNT_MAX | 20000 | 80031   |
      | STRUCTURING_AMOUNT_MIN     | 30000 | 80031   |
      | STRUCTURING_AMOUNT_MAX     | 45000 | 80031   |
      | STRUCTURING_CASHAMOUNT_MAX | 20000 | 80061   |
      | STRUCTURING_AMOUNT_MIN     | 30000 | 80061   |
      | STRUCTURING_AMOUNT_MAX     | 45000 | 80061   |
      | STRUCTURING_CASHAMOUNT_MAX | 20000 | 00035   |
      | STRUCTURING_AMOUNT_MIN     | 30000 | 00035   |
      | STRUCTURING_AMOUNT_MAX     | 45000 | 00035   |
      | STRUCTURING_CASHAMOUNT_MAX | 20000 | 80023   |
      | STRUCTURING_AMOUNT_MIN     | 30000 | 80023   |
      | STRUCTURING_AMOUNT_MAX     | 45000 | 80023   |