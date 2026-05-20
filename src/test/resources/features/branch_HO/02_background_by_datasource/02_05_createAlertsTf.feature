#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_01_background_01_05 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_HO_02_background_by_datasource
@ISPT3_branch_HO_02_background_by_datasource_02_05

Feature: 02 Background - 05 - Create Transaction Filtering Alerts

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_HO_02_background_TF_by_datasource
  @ISPT3_branch_FR_HO_02_background_TF_by_datasource_02_05
    @ignore
  Scenario: Store number of succesful batches
    When I check the number of successful batches and store it

  @ISPT3_branch_FR_HO_02_background_TF_by_datasource
  @ISPT3_branch_FR_HO_02_background_TF_by_datasource_02_05
    @ignore
  Scenario Outline: I put Transaction Filtering batch files into the batchwatch directory
    And I open NetReveal Environment
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I copy file "<file>" into remote directory "/opt/netreveal_batch/conf/wlm/batchwatch/SWIFT@SWIFT_FLTS"
    And I copy file "<file>.flag" into remote directory "/opt/netreveal_batch/conf/wlm/batchwatch/SWIFT@SWIFT_FLTS"

    Examples:
      | file                                                                     |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo01.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo02.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo03.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo04.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo05.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo06.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo07.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo08.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo09.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo10.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo11.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo12.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo13.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo14.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo15.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo16.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo17.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo18.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo19.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo20.txt |
