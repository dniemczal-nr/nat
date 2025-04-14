#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_01_background_01_05 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background

Feature: 01 Background - 05 - Create Transaction Filtering Alerts

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_01_background_TF
    @ISPT3_branch_FR_IMI_CIB_01_background_TF_01_05
  Scenario Outline: I put Transaction Filtering batch files into the batchwatch directory
    And I open NetReveal Environment
    When I wait to have "<ListName>" imported within last two hours for "600" seconds at maximum
    When I check the number of successful batches and store it
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I copy file "<file>" into remote directory "/opt/netreveal_batch/conf/wlm/batchwatch/SWIFT@SWIFT_FLTS"
    And I copy file "<file>.flag" into remote directory "/opt/netreveal_batch/conf/wlm/batchwatch/SWIFT@SWIFT_FLTS"

    Examples:
      | file                                                                     |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid01.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid02.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid03.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid04.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid05.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid06.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid07.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid08.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid09.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid10.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid11.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid12.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid13.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid14.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid15.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid16.txt |
      | ./testFiles/ispt3/background/workflow_IMICIB/batchwatch_ISP-Madrid17.txt |
