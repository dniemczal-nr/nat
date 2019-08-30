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