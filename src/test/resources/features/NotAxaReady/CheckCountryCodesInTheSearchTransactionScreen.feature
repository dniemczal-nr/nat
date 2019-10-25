#mvn clean verify -Dtags="@EBE000283-321" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@EBE000283-321

Feature: Checking if bank country code was added to columns and fields in the search transaction screen

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "investigator_ch"
    And I am on Main Menu

  Scenario: Check country codes for the beneficiary bank and for the issuing bank.
    When I open menu item: "Back Office->Transactions"
    #noinspection NonAsciiCharacters
    Then I check on transactions screen if dropdown fields have values:
      | field                                 | value |
      | Pays de la banque du donneur d'ordre: | FR    |
      | Pays de la banque du donneur d'ordre: | GP    |
      | Pays de la banque du donneur d'ordre: | HK    |
      | Pays de la banque du donneur d'ordre: | NL    |
      | Pays de la banque du donneur d'ordre: | NO    |
      | Pays de la banque du donneur d'ordre: | NP    |
      | Pays de la banque du donneur d'ordre: | NR    |
      | Pays de la banque du donneur d'ordre: | NU    |
      | Pays de la banque du bénéficiaire:    | FR    |
      | Pays de la banque du bénéficiaire:    | GP    |
      | Pays de la banque du bénéficiaire:    | HK    |
      | Pays de la banque du bénéficiaire:    | NL    |
      | Pays de la banque du bénéficiaire:    | NO    |
      | Pays de la banque du bénéficiaire:    | NP    |
      | Pays de la banque du bénéficiaire:    | NR    |
      | Pays de la banque du bénéficiaire:    | NU    |
    When I am providing and submitting a search criteria on Transactions:
      | field                | value      |
      | Accounting Date From | 01/05/2009 |
    Then I assert that on first "6" record pages column "Pays de la banque du donneur d'ordre" contains only values from list ",FR,GP,HK,NL,NO,NP,NR,NU"
    When I proceed to the first list view page on Transactions page
    Then I assert that on first "6" record pages column "Pays de la banque du bénéficiaire" contains only values from list ",FR,GP,HK,NL,NO,NP,NR,NU"
    And I am on Main Menu
    And I am logging out
