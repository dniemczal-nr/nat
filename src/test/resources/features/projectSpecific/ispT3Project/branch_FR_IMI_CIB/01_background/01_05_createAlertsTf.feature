#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_01_background_01_05 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background

Feature: 01 Background - 05 - Create Transaction Filtering Alerts

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_01_background
    @ISPT3_branch_FR_IMI_CIB_01_background_01_05
  @ISPT3_branch_FR_IMI_CIB_01_background_TF
    @ISPT3_branch_FR_IMI_CIB_01_background_TF_01_05
  Scenario Outline: I put Transaction Filtering batch files into the batchwatch directory
    And I open NetReveal Environment
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I copy file "<file>" into remote directory "<path>"
    And I copy file "<file>.flag" into remote directory "<path>"

    Examples:
      | file                                                                    | path                                                      |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid.txt  | /opt/netreveal_batch/conf/wlm/batchwatch/SWIFT@SWIFT_FLTS |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid2.txt | /opt/netreveal_batch/conf/wlm/batchwatch/SWIFT@SWIFT_FLTS |
