#mvn clean verify -Dcucumber.filter.tags=@T3_01_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_FR_IMI_CIB_01_background
@ISPT3_branch_FR_IMI_CIB_01_background_01_04

Feature: 01 Background - 02 - Change Cases statuses for testing purposes

  Scenario Outline: I update the Case status from "<fromStatusName>" to "<toStatusName>"
    When I update random Case with status "<fromStatusName>" to status "<toStatusName>" with reason id "<reasonId>" and orgUnitId "1019"

    Examples:
      | fromStatusName         | toStatusName              | reasonId |
      | Under Investigation L2 | Pending RFI               | 1060     |
      | Under Investigation L2 | Block Proposed L2         | 1280     |
      | Under Investigation L2 | Released L2:forAutoAction | 1070     |
      | Under Investigation L2 | Released L2               | 1070     |
      | Under Investigation L2 | Released L2               | 1070     |
      | Under Investigation L2 | Block Investigation L3    | 1281     |
      | Under Investigation L2 | Block Investigation L3    | 1281     |
      | Under Investigation L2 | Block Investigation L3    | 1281     |
      | Under Investigation L2 | Case QA                   | 1054     |
      | Under Investigation L2 | To Be Escalated To L3     | 1189     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Under Investigation L3    | 1078     |
      | Under Investigation L2 | Released L3:forAutoAction | 1070     |
      | Under Investigation L2 | Released L3               | 1070     |
      | Under Investigation L2 | Released L3               | 1070     |
      | Under Investigation L2 | Case QA L3                | 1054     |