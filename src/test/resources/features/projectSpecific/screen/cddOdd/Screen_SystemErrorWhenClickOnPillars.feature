@all
@screen
@P1
@CDD_SystemErrorWhenClickOnPillars

Feature: [CDDODD][P1][DNBPLATMIG-5265] Screen CDD ODD - CBP-10200 - System Error! when clicked on Pillars

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    @DNBPLATMIG-5265_1
  Scenario Outline: CDD Risk Tab
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer
    #Override
    And I click element by id: "DNB_CRR_PillarOvrDetails_OnSearchCustScoretab"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    # Geography
    When I click element by id: "DNB_CRR_PillarGeoDetails_OnSearchCustScoretab"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    # Customer
    When I click element by id: "DNB_CRR_PillarCusDetails_OnSearchCustScoretab"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    # Channel
    When I click element by id: "DNB_CRR_PillarChnDetails_OnSearchCustScoretab"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    # Product
    When I click element by id: "DNB_CRR_PillarPrdDetails_OnSearchCustScoretab"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    # Transactions
    When I click element by id: "DNB_CRR_PillarTrxDetails_OnSearchCustScoretab"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    # Other
    When I click element by id: "DNB_CRR_PillarNADetails_OnSearchCustScoretab"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"

    Examples:
      | custID      |
      | 0101075079A |

  @DNBPLATMIG-5265_2
  Scenario Outline: CDD Alert
    When I go to Alert with id: "CDD*" relating customerId: "<custID>" with view: "Generic"
    And I click on tab with label: "CDD Score History"
    And I click button with label: "Rescore"
    And I enter value: "Test" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I click on tab with label: "Override (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with part of label: "Geography"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Customer (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Channel (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with part of label: "Product"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Transactions "
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with part of label: "Other (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"

    Examples:
      | custID      |
      | 0101075079A |

  @DNBPLATMIG-5265_3
  Scenario Outline: Search customer
    When I select menu option: "Back Office->Search Customer Score" to call screen
    And I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link with text: "<custID>"
    When I click on tab with label: "Override (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with part of label: "Geography"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Customer (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Channel (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with part of label: "Product"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with part of label: "Transactions "
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with part of label: "Other (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"

    Examples:
      | custID      |
      | 0101075079A |