@all
@screen
@ignore
@P3
@Common_AddHyperlinkCDDRisk
Feature: [Common][P3][DNBPLATMIG-4295] Screen - Add hyperlink CDD risk functionality on 'Company Overview' and 'Biographical Summary' page tab

  Background:
    Given I open environment

  @DNBPLATMIG-4295
  Scenario Outline: [AC S12] Add hyperlink CDD risk functionality on 'Company Overview' and 'Biographical Summary' page tab
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with name: "<custName>"
    Then I see page with title: "EIM: Customer: <custName>"
    When I click on first link in field "CDDRisk" in section name: "Main KYC/CDD Risk Factors"
    And I switch to the newly opened tab
    And I wait here for: "30" seconds
    Then I see field with label: "Current View:" in section: "CDD Risk"
    When I logout from application
    And I switch to the newly opened tab
    And I logout from application


    Examples:
      | user  | password | custName         |
      #personal
      | admin | password | JOSE MARIA SISON |
      #corporate
      | admin | password | GEORGE YOUNG-SGL |