@all
@screen
@P2
@Common_RemoveRoleFieldFromCust
Feature: [Common][P2][DNBPLATMIG-4486] Screen Common - Remove 'Roles' field from Customer Full View Screen

  Background:
    Given I open environment

  @DNBPLATMIG-4486
  Scenario Outline: [AC S12] Remove 'Roles' field from Customer Full View Screen
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with name: "<custName>"
    Then I see page with title: "EIM: Customer: <custName>"
    When I click icon button with hint: "View Full Details"
    Then I see value: "<segment>" in field: "pairRight fieldspan_EIM_FullCustomerRecord_<letterS>egment"
    But I do not see any element with label: "Roles"
    And I logout from application

    Examples:
      | user  | password | custName         | segment | letterS |
      #personal
      | admin | password | JOSE MARIA SISON | PERS    | s      |
      #corporate
      | admin | password | GEORGE YOUNG-SGL | CORP    | S      |