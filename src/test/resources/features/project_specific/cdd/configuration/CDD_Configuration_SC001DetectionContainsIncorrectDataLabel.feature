@all
@cdd_odd
@P1
@CDD_SC001DetectionContainsIncorrectDataLabel

Feature: [CDD][P1][DNBPLATMIG-4463] Configuration - SC001 Detection contains incorrect data label and applicable for All Org Units after S11

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4463_Prerequirements
  Scenario Outline: Sending messages
    When I send "1" number of messages with name: "<messageName>"

    Examples:
      | messageName              |
      | DNBPLATMIG-4463_DNGB.xml |
      | DNBPLATMIG-4463_LCGB.xml |
      | DNBPLATMIG-4463_MAGB.xml |
      | DNBPLATMIG-4463_MASG.xml |
      | DNBPLATMIG-4463_MAXX.xml |
      | DNBPLATMIG-4463_PBDE.xml |
      | DNBPLATMIG-4463_PBGB.xml |
      | DNBPLATMIG-4463_PBSE.xml |
      | DNBPLATMIG-4463_SMDE.xml |
      | DNBPLATMIG-4463_SMGB.xml |
      | DNBPLATMIG-4463_SMSE.xml |
    
  @DNBPLATMIG-4463_1
  Scenario: [AC S12] Configuration validation
    When I select menu option: "Scenario Manager - CDD->Scenario Manager" to call screen
    And I click on first configuration in production
    And I wait here for: "40" seconds
    And I click on tab with part of label: "Detection"
    And I select value: "CustomerCDD" from dropdown list with id: "detection-form-entity"
    And I click on link with text: "SC001 AML SAR (Customer)"
    Then I see following org units on the list
      | FIRST ELEMENT | ORGUNIT |
      | PBNO          | PBNO    |
      | PBNO          | PBDK    |
      | PBNO          | PBFI    |
      | PBNO          | PBDE    |
      | PBNO          | PBSE    |
      | PBNO          | PMNO    |
      | PBNO          | PMSE    |
      | PBNO          | LCSE    |
      | PBNO          | LCDK    |
      | PBNO          | LCFI    |
      | PBNO          | LCDE    |
      | PBNO          | SMNO    |
      | PBNO          | SMSE    |
      | PBNO          | SMDK    |
      | PBNO          | SMFI    |
      | PBNO          | SMDE    |
      | PBNO          | LINO    |
      | PBNO          | AMNO    |
      | PBNO          | MAXX    |
      | PBNO          | OTHR    |
    And I logout from application

  @DNBPLATMIG-4463_2
  Scenario Outline: [AC S12] Configuration validation - orgunit: <orgUnit> included in configuration
    When I go to Customer with org unit: "<orgUnit>"
    And I click on tab with part of label: "CDD Risk"
    And I run rescore on current customer
    And I wait and refresh after rescore
    And I click on tab with part of label: "Override"
    Then I see value: "SC001 AML SAR (Customer)" in field: "ContributionCheckName"
    And I logout from application

    Examples:
      | orgUnit                 |
      | Norway PB               |
      | Denmark PB              |
      | Finland PB              |
      | Germany PB              |
      | Sweden PB               |
      | Norway PM               |
      | Sweden PM               |
      | Sweden LC               |
      | Denmark LC              |
      | Finland LC              |
      | Germany LC              |
      | Norway SME              |
      | Sweden SME              |
      | Denmark SME             |
      | Finland SME             |
      | Germany SME             |
      | Norway Livsforsikring   |
      | Norway Asset Management |
      | Norway Markets          |
      | Other                   |

  @DNBPLATMIG-4463_3
  Scenario Outline: [AC S12] Configuration validation - orgunit: <orgUnit> not included in configuration
    When I go to Customer with org unit: "<orgUnit>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer
    And I wait and refresh after rescore
    And I click on tab with part of label: "Override"
    Then I do not see value: "SC001 AML SAR (Customer)" in field: "ContributionCheckName"
    And I logout from application

    Examples:
      | orgUnit           |
      | UK SME            |
      | UK LC             |
      | UK PB             |
      | WLM UK            |
      | UK Markets        |
      | Singapore Markets |