#mvn clean verify -Dtags="@EBE000283-312" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@EBE000283-312

Feature: Displaying the transactions search window

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "investigator_ch"
    And I am on Main Menu

  Scenario: Displaying the transactions search window in the intervenant/GSF details by default
    When I open menu item: "Back Office->Intervenants / GSFs->Intervenants / GSFs"
    And I am searching for Counterpart with ID: "CIB-REF-CLT-1_CAI001_2"
    And I open Customer with ID: "CIB-REF-CLT-1_CAI001_2" on counterparts screen
    And I select "Transactions" tab on Counterparts screen
    Then I assert that Search for Transactions section on counterparts screen is maximized
    And I am on Main Menu
    And I am logging out