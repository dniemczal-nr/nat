@all
@cdd_odd
@P1
@CDD_SC001DetectionContainsIncorrectDataLabel

Feature: [CDD][P1][DNBPLATMIG-4463] CDD ODD - SC001 Detection contains incorrect data label and applicable for All Org Units after S11

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4463_Prerequirements
  Scenario Outline: Sending messages
    When I send "1" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | messageName              |
      | DNBPLATMIG-4463_LCGB.xml |
      | DNBPLATMIG-4463_MAXX.xml |
      | DNBPLATMIG-4463_PBDE.xml |
      | DNBPLATMIG-4463_PBSE.xml |
      | DNBPLATMIG-4463_SMDE.xml |
      | DNBPLATMIG-4463_SMSE.xml |
      | DNBPLATMIG-4463_AMNO.xml |
      | DNBPLATMIG-4463_OTHR.xml |
      | DNBPLATMIG-4463_PBFI.xml |
      | DNBPLATMIG-4463_SMFI.xml |
      | DNBPLATMIG-4463_SMGB.xml |

  @DNBPLATMIG-4463_1
  Scenario: [AC S12] Configuration validation
    When I select menu option: "Scenario Manager - CDD->Scenario Manager" to call screen
    And I click on first configuration in production
    And I wait here for: "40" seconds
    And I click on tab with label: "Detection"
    And I select value: "CustomerCDD" from dropdown list with id: "detection-form-entity"
    And I click on link with text: "SC001 AML SAR (Customer)"
    Then I see following org units on the list
      | ORGUNIT |
      | PBNO    |
      | PBDK    |
      | PBFI    |
      | PBDE    |
      | PBSE    |
      | PMNO    |
      | PMSE    |
      | LCSE    |
      | LCDK    |
      | LCFI    |
      | LCDE    |
      | SMNO    |
      | SMSE    |
      | SMDK    |
      | SMFI    |
      | SMDE    |
      | LINO    |
      | AMNO    |
      | MAXX    |
      | OTHR    |
    And I logout from application

  @DNBPLATMIG-4463_2
  Scenario Outline: [AC S12] Configuration validation - orgunit: <orgUnit> included in configuration
    When I go to Customer with org unit: "<orgUnit>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    When I click on tab with part of label: "Override"
    Then I see value: "SC001 AML SAR (Customer)" in field: "cell_CDD_ContributionCheckName" in the table
    And I logout from application

    Examples:
      | orgUnit                 | comment                                 |
      | Norway PB               | DNBPLATMIG-4463 Norway PB               |
      | Denmark PB              | DNBPLATMIG-4463 Denmark PB              |
      | Finland PB              | DNBPLATMIG-4463 Finland PB              |
      | Germany PB              | DNBPLATMIG-4463 Germany PB              |
      | Sweden PB               | DNBPLATMIG-4463 Sweden PB               |
      | Norway PM               | DNBPLATMIG-4463 Norway PM               |
      | Sweden PM               | DNBPLATMIG-4463 Sweden PM               |
      | Sweden LC               | DNBPLATMIG-4463 Sweden LC               |
      | Denmark LC              | DNBPLATMIG-4463 Denmark LC              |
      | Finland LC              | DNBPLATMIG-4463 Finland LC              |
      | Germany LC              | DNBPLATMIG-4463 Germany LC              |
      | Norway SME              | DNBPLATMIG-4463 Norway SME              |
      | Sweden SME              | DNBPLATMIG-4463 Sweden SME              |
      | Denmark SME             | DNBPLATMIG-4463 Denmark SME             |
      | Finland SME             | DNBPLATMIG-4463 Finland SME             |
      | Germany SME             | DNBPLATMIG-4463 Germany SME             |
      | Norway Livsforsikring   | DNBPLATMIG-4463 Norway Livsforsikring   |
      | Norway Asset Management | DNBPLATMIG-4463 Norway Asset Management |
      | Norway Markets          | DNBPLATMIG-4463 Norway Markets          |
      | Other                   | DNBPLATMIG-4463 Other                   |

  @DNBPLATMIG-4463_3
  Scenario Outline: [AC S12] Configuration validation - orgunit: <orgUnit> not included in configuration
    When I go to Customer with org unit: "<orgUnit>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    When I click on tab with part of label: "Override"
    Then I do not see value: "SC001 AML SAR (Customer)" in field: "ContributionCheckName"
    And I logout from application

    Examples:
      | orgUnit | comment                |
      | UK LC   | DNBPLATMIG-4463 UK LC  |
      | UK SME  | DNBPLATMIG-4463 UK SME |