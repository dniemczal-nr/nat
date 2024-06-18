@all
@cdd_odd
@P3
@cddOdd_CustomerConnectionsDisplay
Feature: [DNBPLATMIG-5757] Connected persons is not removed from customers section under Subjects tab in NetReveal when the role has been deleted in NR DB

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5757
  Scenario: Initial verification
    When I go to Customer with id: "8000066666"
    And I click element by id: "EIM_CustAssocSubjectsHeadSubjectstab"
    Then I see "6" rows in table with ID: "EIM_CustomerAssociatedCustomers"

  @DNBPLATMIG-5757
  Scenario: Create additional relation
    When I run DB update: "insert into customer_customer_link (customer1_id, customer2_id, Link_Type, DNB_DELETED_FLAG) values ('SMNODN201211510005922X', 'PMNODN230913510033739A', 'FAMPEP', 'N')"


  @DNBPLATMIG-5757
  Scenario: Secondary verification
    When I go to Customer with id: "8000066666"
    And I click element by id: "EIM_CustAssocSubjectsHeadSubjectstab"
    Then I see "7" rows in table with ID: "EIM_CustomerAssociatedCustomers"
