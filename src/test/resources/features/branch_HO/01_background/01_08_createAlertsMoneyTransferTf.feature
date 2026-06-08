#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_01_background_01_08 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_HO_01_background
@ISPT3_branch_HO_01_background_01_08

Feature: 01 Background - 08 - Create Transaction Filtering Money Transfer Alerts

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_HO_01_background_TF
  @ISPT3_branch_FR_HO_01_background_TF_01_08
  Scenario: Store number of succesful batches
    When I check the number of successful batches and store it

  @ISPT3_branch_FR_HO_01_background_TF
    @ISPT3_branch_FR_HO_01_background_TF_01_08
  Scenario Outline: I put Transaction Filtering Money Transfer batch file into the batchwatch directory
    And I open NetReveal Environment
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I copy file "<file>" into remote directory "/opt/netreveal_batch/conf/wlm/batchwatch/Money Transfer@GSV"
    And I copy file "<file>.flag" into remote directory "/opt/netreveal_batch/conf/wlm/batchwatch/Money Transfer@GSV"

    Examples:
      | file                                                                                   |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo_MoneyTransfer01.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo_MoneyTransfer02.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo_MoneyTransfer03.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo_MoneyTransfer04.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo_MoneyTransfer05.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo_MoneyTransfer06.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo_MoneyTransfer07.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo_MoneyTransfer08.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo_MoneyTransfer09.txt |
      | ./testFiles/ispt3/background/workflow_HO/batchwatch_IntesaSanpaolo_MoneyTransfer10.txt |

