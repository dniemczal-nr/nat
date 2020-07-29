#mvn clean verify -Dtags="@CreateAssociatedPartyBaseOnAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@CreateAssociatedPartyBaseOnAlert

Feature: Permissions - 008 - Alert - Create Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create Associated Party base on Alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value           |
      | Assigned to   | ISP AML Analyst |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    And I create new Personal Associated Party in Subject tab on Alert Details Page
    And I fill required fields and save to create a new Personal Associated Party on Alert Details Page
    Then I assert that Associated Party is created and contains data entered during creation on Alert Details Page

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |