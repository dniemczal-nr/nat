@screen
@P2
@Screen_AccountListShouldBeDefault

Feature: [DNBPLATMIG-3297][P2] Customer Screen : 'Account List' should be the default tab and not 'Account Summary'

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"


  @DNBPLATMIG-3297_1
  Scenario Outline: [AC S3] Entering Customer from an Alert
    When I go to Alert with id: "* " relating customerId: "<custID>" with view: "Generic"
    And I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID" in section name: "Subject Details"
    Then I see at least: "1" rows in section name: "Accounts List"
    And I logout from application

    Examples:
      | custID      |
      | 26501050000 |

  @DNBPLATMIG-3297_2
  Scenario Outline: [AC S3] Entering Customer from a Case
    When I select menu option: "Group Work->All Cases" to call screen
    And I enter value: "* " to text field: "CASE_IDENTIFIER"
    And I open section with text: "Linked to:" if it is not opened
    And I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I click arrow icon button with hint: "People and businesses related to the case" and choose text link: "Customers"
    And I click on first link in field "CUSTOMER_NAME" in section name: "Customers"
    Then I see at least: "1" rows in section name: "Accounts List"
    And I logout from application

    Examples:
      | custID      |
      | 26501050000 |

  @DNBPLATMIG-3297_3
  Scenario Outline: [AC S3] Entering Customer from Back Office -> Subjects
    When I go to Customer with id: "<custID>"
    Then I see at least: "1" rows in section name: "Accounts List"
    And I logout from application

    Examples:
      | custID      |
      | 26501050000 |