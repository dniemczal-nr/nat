#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_01_background_01_08 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_FR_IMI_CIB_01_background_TF
@ISPT3_branch_FR_IMI_CIB_01_background_TF_01_08
@ignore

Feature: 01 Background - 08 - Update transaction filtering cases

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_01_background_TF
  Scenario Outline: Change case statuses for testing
    When I update case workflow statuses to "<status>" based on case description

    Examples:
      | status                      |
      | Under Investigation L2      |
      | Pending RFI                 |
      | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     |
      | Under Investigation AMLO    |
      | Block Investigation L3      |
      | Block Investigation AMLO L3 |
      | Blocked AMLO                |
      | Blocked L3                  |
      | Released L2                 |
      | Released L3 (C)             |
      | Released AMLO               |
      | Case QA                     |
      | Pending L3                  |
      | To Be Escalated to L3       |
      | Under Investigation L3      |
      | Possible True Hit L3        |
      | False Positive L3           |
      | Blocked and Rejected L3     |
      | Blocked and Freezed L3      |
 