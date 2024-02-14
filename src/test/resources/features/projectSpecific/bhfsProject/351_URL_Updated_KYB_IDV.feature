#mvn clean verify -Dcucumber.filter.tags="@351_URL_Updated_KYB_IDV.feature " rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@351_URL_Updated_KYB_IDV.feature
@BHFS-4809
@screenshot

Feature: Project Specific - 351 - Check if ULR is correct in CDD Alert

  Background:
    Given I open NetReveal Environment

  @BHFS-4919
  Scenario Outline: Check if ULR is correct in <type/sub-type> Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "<type/sub-type>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "https://kyp-admin.prod.booking.com/"

    Examples:
     | user     | type/sub-type |
     | admin    | CDD - KYB     |
     | admin    | CDD - IDV     |

