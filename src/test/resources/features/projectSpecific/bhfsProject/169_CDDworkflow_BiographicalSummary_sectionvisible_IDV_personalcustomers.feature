#mvn clean verify -Dcucumber.filter.tags="@PRO_169_CDDworkflow_BiographicalSummary_sectionvisible_IDV_personalcustomers"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_169_CDDworkflow_BiographicalSummary_sectionvisible_IDV_personalcustomers
@BHFSGEP-5197
@screenshot

Feature: Project Specific - 169 - QC CDD workflow - Biographical Summary section visible for IDV personal customers

  Background:
    Given I open NetReveal Environment

  Scenario Outline: QC CDD workflow - Biographical Summary section visible for IDV personal customers
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<customerType>" and category "<customer category>"
    And I get first Customer Name on Customers Page
    When I select the first available Customer on Customers Page
    Then I see link with text: "Biographical Summary"
    And I see link with text: "ID&V"
    When I click on link with text: "ID&V"
    Then I see link with text: "ID&V"

    Examples:
      | user  | customerType | customer category |
      | admin | Personal     | IDV-Review        |
      | admin | Personal     | Connected Party   |
