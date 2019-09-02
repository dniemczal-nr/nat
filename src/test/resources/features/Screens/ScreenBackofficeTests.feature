#mvn clean verify -Dtags="@TC_SCREENS_BACKOFFICE_34" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@NetReveal
#@NetRevealSanity
#@P1
#@NoWLM
#@MainMenu
@Screen


Feature: Screen back office

  Background:
    Given I open NetReveal Environment

  @TC_SCREENS_BACKOFFICE_34
  Scenario: TC_SCREENS_BACKOFFICE_34
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    Then I assert that the title of the page contains: "EIM: Search Accounts"
    When I am providing and submitting a search criteria on Accounts:
    | field          | value |
    | Account Number | ACC%  |
    And I click on "1" account id link on Accounts
    Then I assert that the screen ID of the page contains: "EIM_Case_SubjectAccountDetails"

  @TC_SCREENS_BACKOFFICE_36
  Scenario: TC_SCREENS_BACKOFFICE_36
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    Then I assert that the title of the page contains: "EIM: Search Accounts"
    When I am providing and submitting a search criteria on Accounts:
      | field          | value |
      | Account Number | ACC%  |
    And I click on "1" account id link on Accounts
    Then I assert that the screen ID of the page contains: "EIM_Case_SubjectAccountDetails"
    When I select view full details on Account Details
    Then I assert that the screen ID of the page contains: "EIM_Account_DetailsFullFacts"

  @TC_SCREENS_BACKOFFICE_11
  Scenario: TC_SCREENS_BACKOFFICE_11
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the title of the page contains: "EIM: Search Subjects"
    When I am providing and submitting a search criteria on Customers:
     | field         | value             |
     | Customer Name | %A%               |
     | Customer Type | Personne Physique |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__PersonalCustomerSummary"
    When I select "Exemptions" tab on Personal Customer Summary screen
    Then I assert that the screen ID of the page contains: "EIM_Customer_Exemptions"
    And I assert that the "ListeExemptionPays_S18 (AML - Suspicious Activity)" option is visible on the Customer Exemptions Exempt List
    And I assert that the Country field is visible on the Customer Exemptions screen
    And I assert that the Reason field is not visible on the Customer Exemptions screen