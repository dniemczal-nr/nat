#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_01_background_01_07 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_FR_IMI_CIB_01_background_TF
@ISPT3_branch_FR_IMI_CIB_01_background_TF_01_07
@ignore

Feature: 01 Background - 07 - Create Transaction Filtering Cases

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Prepare the cases for S&P to be linked
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                 |
      | Name              | <name>                |
      | Description       | <description>         |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | ISP-Madrid            |
    Then I see successfully created Case on case Details Page

    Examples:
      | name                        | description                 |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
      | Under Investigation L2      | Under Investigation L2      |
      | Pending RFI                 | Pending RFI                 |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       |
      | Block Proposed L2 (C)       | Block Proposed L2 (C)       |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     |
      | Under Investigation AMLO    | Under Investigation AMLO    |
      | Block Investigation L3      | Block Investigation L3      |
      | Block Investigation AMLO L3 | Block Investigation AMLO L3 |
      | Blocked AMLO                | Blocked AMLO                |
      | Blocked L3                  | Blocked L3                  |
      | Released L2                 | Released L2                 |
      | Released L3 (C)             | Released L3 (C)             |
      | Released AMLO               | Released AMLO               |
      | Case QA                     | Case QA                     |
      | Pending L3                  | Pending L3                  |
      | To Be Escalated to L3       | To Be Escalated to L3       |
      | Under Investigation L3      | Under Investigation L3      |
      | Possible True Hit L3        | Possible True Hit L3        |
      | False Positive L3           | False Positive L3           |
      | Blocked and Rejected L3     | Blocked and Rejected L3     |
      | Blocked and Freezed L3      | Blocked and Freezed L3      |
    