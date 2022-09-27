#mvn clean verify -Dcucumber.filter.tags="@PRO_178_DetectionScenario_BackOffice_Transactions_ExporttoCSVgiveserror" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_178_DetectionScenario_BackOffice_Transactions_ExporttoCSVgiveserror
@BHFSGEP-5640
@screenshot

Feature: Project Specific - 178 - QC CDD workflow - Back Office > Transactions > Export to CSV gives error

  Background:
    Given I open NetReveal Environment

  Scenario Outline: QC CDD workflow - Back Office > Transactions > Export to CSV gives error
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I enter value: "<date>" to text field: "TRANSACTION_DATE_FROM"
    And I click element by id: "Search"
    Then I see links with text: "TXN-TM"

    Examples:
      | user  | date       |
      | admin | 03/09/2014 |
