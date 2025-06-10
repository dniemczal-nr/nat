@all
@screen
@P2
@CddOdd_DeactivationOfScenariosSC511AndSC512

Feature: [CCR 2025] SC511 & SC512 contributions shall be deactivated +  MV needs to be updated with new data points.

  Background:
    Given I open environment

  @DNBPLATMIG-6624
  Scenario Outline: GUI check for scenarios visibility
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I enter value: "%0%" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I select value: "Norway LC" from dropdown list with name: "ORGUNIT_ID"
    And I click button with label: "Search"
    And I click on first link in field "CUSTOMER_NAME" in section name: "Matching Customers"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-6624"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-6624"
    And I click element by id: "DNB_CRR_PillarTrxDetailstab"
    Then I do not see value: "SC511 Sum of international transactions in" in field: "cell_CDD_ContributionCheckName_1"
    And I do not see value: "SC512 Sum of international transactions out" in field: "cell_CDD_ContributionCheckName_1"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                                       | DROPDOWN FIELD NAME |
      | SC511 Sum of international transactions in  | CHECK_NAME          |
      | SC512 Sum of international transactions out | CHECK_NAME          |

    Examples:
      | login | password |
      | admin | password |