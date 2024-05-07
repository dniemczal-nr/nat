@all
@cdd_odd
@P2
@CddOdd_ViewXmlReportDoc

Feature: [CRR 2024][DNBPLATMIG-6053] View XML Report Documentation

  Background:
    Given I open environment

  @DNBPLATMIG-6053
  Scenario Outline: Visibility of replaced CRR versions
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on link in row: "1" in field "cell_DNB_XML_Report" in section name: "Customer CDD Risk History"
    Examples:
      | custID          |
      | DNBPLATMIG6093R |