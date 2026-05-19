#mvn clean verify -Dcucumber.filter.tags=@T3_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_FR_IMI_CIB_01_background
@ISPT3_branch_FR_IMI_CIB_01_background_01_03

Feature: 01 Background - 03 - Create Sanctions & PEP Cases

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_01_background_SP
  Scenario Outline: Prepare the cases for S&P to be linked
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value           |
      | Name              | <name>          |
      | Description       | <name>          |
      | Type/Sub-Type     | Sanctions & PEP |
      | Organization Unit | ISP-Madrid      |

    Examples:
      | name                   |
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
      | Under Investigation L2 |
      | Pending RFI            |
      | Stop Proposed L2       |
      | Released L2            |
      | Block Investigation L3 |
      | Case QA                |
      | Case QA L3             |
      | To Be Escalated To L3  |
      | Under Investigation L3 |
      | Released L3            |
      | Stopped L3             |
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
