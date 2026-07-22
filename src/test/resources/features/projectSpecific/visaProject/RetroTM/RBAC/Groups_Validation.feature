#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@VisaRBAC @VisaGroupsValidation_RTM @Visa_Regression @Visa_B2BC_RBAC @Visa_RTM_RBAC @Visa_Regression_Small @Visa_Smoke
Feature: Groups validation for B2BC RTM

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_aml_cbam_01"

  Scenario: VSAML-4215 | VSAML-4663 A test for asserting all groups are present as expected
    When I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I search group "<Group>" on Groups Page
    Then I validate following groups are present and enabled
      | B2BC AML Compliance Business Administrator Checker |
      | B2BC AML Compliance Business Administrator Maker   |
      | B2BC AML Compliance Officer                        |
      | B2BC AML Analyst                                   |
      | B2BC AML Manager                                   |
      | B2BC AML Quality Assurance                         |
      | B2BC AML Read Only                                 |
      | B2BC SAR Administrator                             |
      | B2BC SAR Approver                                  |
      | B2BC SAR Investigator                              |
      | B2BC SAR Reviewer                                  |
      | B2BC E-Filer                                       |