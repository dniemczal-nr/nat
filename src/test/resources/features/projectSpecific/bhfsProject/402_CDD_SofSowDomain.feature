#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@402_CDD_SofSowDomain
@BHFS-6272
@screenshot

Feature: CDD - 402 - CDD SOF/SOW Domain

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify CDD - SOF/SOW domain visibility
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Domains screen"
    Then I see value: "CDD - SOF/SOW" in field: "<string>"
    Then I assert that the "CDD - SOF/SOW" domain is visible as a child of the "CDD - Customer Acceptance" domain

    Examples:
      | user  |
      | admin |

  Scenario Outline: Verify CDD - SOF/SOW Sub-Type visibility in All Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I see following values in dropdown field
      | VALUE         | DROPDOWN FIELD NAME |
      | CDD - SOF/SOW | Type/Sub-Type       |

    Examples:
      | user  |
      | admin |

  Scenario Outline: Verify CDD - SOF/SOW Sub-Type not visible in Create Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Main Menu->"My Work->My Alerts->Create Alert"
    Then I do not see option value: "CDD - SOF/SOW" from dropdown list with name: "Type/Sub-Type"

    Examples:
      | user  |
      | admin |