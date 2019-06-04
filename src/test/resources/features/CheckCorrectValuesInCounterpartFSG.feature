#mvn clean verify -Dtags="@Translation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCai
@NetRevealNonSanity
@P2
@Translation
@EBE000283-293

Feature: Checking if a transaction in Counterpart / FSG has correct values for "Amount", "Currency" and "Amount in Operation Currency"

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "amlinvestigator"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Back Office->Transactions"
    And I am providing and submitting a search criteria on Transactions:
      | field                | value      |
      | Accounting Date From | 01/05/2009 |
    And I am on Main Menu
    And I am logging out