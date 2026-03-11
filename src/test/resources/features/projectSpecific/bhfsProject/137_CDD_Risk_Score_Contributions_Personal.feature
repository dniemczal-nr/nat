#mvn clean verify -Dcucumber.filter.tags="@PRO_137_CDD_Risk_Score_Contributions_Personal"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_137_CDD_Risk_Score_Contributions_Personal
@BHFSGEP-960
@screenshot

Feature: Project Specific - 137 - CDD_Risk Score Contributions - Personal

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD_Risk Score Contributions - Personal
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and type "<partnerType>" and unit "<organizationUnit>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see value: "<partnerType>" in field: "ab-value ab-read-only ab-text-field"
    And I see link with text: "Biographical Summary"
    And I see value: "Main KYC/CDD Risk Factors" in field: "SectionDivider DividerSame"
    And I see text: "PEP" in: "pairLeft captionspan_EIMBHFS_CustomerIsPEP"
    And I see text: "PEP Type" in: "pairLeft captionspan_EIMBHFS_CustomerPepType"
    And I see text: "Sanctioned" in: "pairLeft captionspan_EIMBHFS_CustomerSanctionedField"
    And I see text: "CDD Risk" in: "pairLeft captionspan_EIMBHFS_CustomerCDDRisk"
    When I click on link with text: "CDD Risk"
    Then I see link with text: "Score Contributions"
    And I see text: "SM Config ID" in: "Score Contributions"
    And I see text: "Score Date" in: "Score Contributions"
    And I see text: "PEP Risk" in: "Score Contributions"
    And I see text: "PEP Type Risk" in: "Score Contributions"
    And I see text: "Sanctioned Risk" in: "Score Contributions"
    And I see text: "Country of Residence Risk" in: "Score Contributions"
    And I see text: "Nationality Risk" in: "Score Contributions"
    And I see text: "Active WLM Alert" in: "Score Contributions"
    And I see text: "Manual Risk Adjustment" in: "Score Contributions"

    Examples:
      | user  | customerType | partnerType | organizationUnit |
      | admin | Personal     | Home        | Shared           |
      | admin | Personal     | MPP         | Shared           |
