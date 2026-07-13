@Positive_Scenario @Visa_Regression @CDD_Related_Entity
Feature: Verify related entities for cdd onboarding customer is populating on Customer detail page

  Background:
    Given I open NetReveal Environment
    And I prepare request for onboarding customer
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    And I assert that status for alert type "Entity" is "Approved" in response

  @Outline_Cdd_Related_Entity_A
  Scenario: Verify related entities is populating on Customer detail page
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching with customer id on Customers Page
    And I select the first available Customer on Customers Page
    Then I verify address present on Customer detail page is expected "PANAMA abc Suite12A 12A StarTower PANAMA Panama 507 PA CentralAmerica LATAM-PA PANAMA Panama 507 PA"
    When I navigate to "Subjects" tab on Customer Details Page
    Then I Validate below fields are displayed in Customers Tab on Alert Details Page
      | fieldName         | expectedValue                          |
      | ID                | VBCT0001                               |
      | Name              | JulyTest106 Bank                       |
      | Related as        | Commercial Customer / Participant Bank |