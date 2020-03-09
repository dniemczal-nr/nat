#mvn clean verify -Dtags="@NetRevealCai" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@CorrectName
#@AllAlerts
#@EBE000283-288

Feature: Checking if the "Intervenant Status" field contains description of a status instead of status code

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "investigator_ch"
    And I am on Main Menu

  Scenario: "Intervenant Status" field contains description of a status instead of status code
    When I open menu item: "Back Office->Intervenants / GSFs->Intervenants / GSFs"
    And I am searching for Counterpart with ID: "CIB-REF-CLT-1_CAI001_1"
    And I open Customer with ID: "CIB-REF-CLT-1_CAI001_1" on counterparts screen
#    Awaiting client's information for correct status:
    Then I assert that Customer status is: "THIS CUSTOMER IS AN ACTIVE CUSTOMER"
    When I select view full details on counterparts screen
    Then I assert that Customer status is: "THIS CUSTOMER IS AN ACTIVE CUSTOMER"
    And I am on Main Menu
    And I am logging out