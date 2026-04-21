@T3Background
@ISPT3_branch_HO_01_background
@ISPT3_branch_HO_01_background_01_05

Feature: 01 Background - 05 - Update transaction filtering cases

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_01_background
  Scenario Outline: Change case statuses for testing
    When I update case workflow statuses to "<status>" based on case description

    Examples:
      | status                      |
      | Under Investigation L2      |
      | Pending RFI                 |
      | Block Proposed L2 (M)       |
      | Release Proposed L2 (M)     |
      | Block Investigation L2      |
      | Blocked L2                  |
      | Released L2                 |
      | Case QA                     |
      | Blocked and Rejected L2     |
      | Blocked and Freezed L2      |