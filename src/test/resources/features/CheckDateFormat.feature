#mvn clean verify -Dtags="@EBE000283-287" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@P2
@NetReveal
@NetRevealCai
@NetRevealNonSanity
@Format
@EBE000283-287

Feature: Checking correct format date

  Background:
    Given I open NetReveal Environment

  Scenario: Checking if the date format is correct for transactions search
    When I log into NetReveal as "investigator_ch"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
