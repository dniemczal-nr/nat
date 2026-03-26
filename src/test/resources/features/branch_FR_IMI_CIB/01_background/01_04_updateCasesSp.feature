#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_01_background_01_04 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_FR_IMI_CIB_01_background
@ISPT3_branch_FR_IMI_CIB_01_background_01_04

Feature: 01 Background - 04 - Update Sanctions and PEP cases

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_01_background_SP
  Scenario Outline: Change case statuses for testing
    When I update case workflow statuses to "<status>" based on case description

    Examples:
      | status                 |
      | Under Investigation L2 |
      | Pending RFI            |
      | Stop Proposed L2       |
      | Released L2            |
      | Stop Investigation L3  |
      | Case QA                |
      | Case QA L3             |
      | To Be Escalated To L3  |
      | Under Investigation L3 |
      | Released L3            |
      | Stopped L3             |
 