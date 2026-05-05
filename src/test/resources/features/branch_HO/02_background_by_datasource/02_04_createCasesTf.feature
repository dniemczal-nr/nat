#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_01_background_01_04 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_HO_02_background_by_datasource
@ISPT3_branch_HO_02_background_by_datasource_02_04

Feature: 02 Background - 04 - Create Transaction Filtering Cases

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Prepare the cases for HO TF
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                 |
      | Name              | <name>                |
      | Description       | <description>         |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | <organization unit>   |
    Then I see successfully created Case on case Details Page
    And I link Alert to current Case in Current Alerts tab on Case Details Page

    Examples:
      | name                        | description                 | organization unit   |
      | Under Investigation L2      | Under Investigation L2      | Intesa Sanpaolo     |
      | Pending RFI                 | Pending RFI                 | Intesa Sanpaolo     |
      | Block Proposed L2 (M)       | Block Proposed L2 (M)       | Intesa Sanpaolo     |
      | Release Proposed L2 (M)     | Release Proposed L2 (M)     | Intesa Sanpaolo     |
      | Block Investigation L2      | Block Investigation L2      | Intesa Sanpaolo     |
      | Blocked L2                  | Blocked L2                  | Intesa Sanpaolo     |
      | Released L2                 | Released L2                 | Intesa Sanpaolo     |
      | Case QA                     | Case QA                     | Intesa Sanpaolo     |
      | Blocked and Rejected L2     | Blocked and Rejected L2     | Intesa Sanpaolo     |
      | Blocked and Freezed L2      | Blocked and Freezed L2      | Intesa Sanpaolo     |