@all
@screen
@P2
@Common_SelectedValuesInChangeOfAltinnReport

Feature: [Common][P2][DNBPLATMIG-3434] Screen Common - Previously selected values are not showing as selected by default while Change Altinn Case Reason

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3434_1
  Scenario Outline: [AC S12] SC3434_01 Change Altinn Case Reason
    When I go to Case with alternate identifier: "<altID>"
    And I create Altinn Report with multiple dropdowns
      | FIRST VALUE                | SECOND VALUE        | DROPDOWN NAME                |
      | Annet                      | Dokumentasjon       | MT2_REASON_ID                |
      | Korrupsjon                 | Narkotika           | INTERNAL_CASE_REASON_STRAFF  |
      | Muldyr                     | Kredittmaksimering  | INTERNAL_CASE_REASON_MODUS   |
      | Digitalvaluta Kryptovaluta | DNB Boligkreditt    | INTERNAL_CASE_REASON_PRODUKT |
      | Sendt avvikling            | Sendt anbefaling FO | INTERNAL_CASE_REASON_TILTAK  |
    And I hove over Key Actions
    And I click button with label: "Change Altinn Case Reason"
    Then I see following selected values in dropdown
      | DROPDOWN NAME                | FIRST VALUE         | SECOND VALUE               |
      | MT2_REASON_ID                | Annet               | Dokumentasjon              |
      | INTERNAL_CASE_REASON_STRAFF  | Korrupsjon          | Narkotika                  |
      | INTERNAL_CASE_REASON_MODUS   | Kredittmaksimering  | Muldyr                     |
      | INTERNAL_CASE_REASON_PRODUKT | DNB Boligkreditt    | Digitalvaluta Kryptovaluta |
      | INTERNAL_CASE_REASON_TILTAK  | Sendt anbefaling FO | Sendt avvikling            |
    When I select 2 values from following multichoice dropdown
      | FIRST VALUE                   | SECOND VALUE                                | DROPDOWN NAME                |
      | Destinasjon                   | Meldt tidligere                             | MT2_REASON_ID                |
      | Konkurskriminalitet           | Underslag                                   | INTERNAL_CASE_REASON_STRAFF  |
      | Sosialmanipulering            | Dokumentfalsk                               | INTERNAL_CASE_REASON_MODUS   |
      | Mediemonitorering             | Prepay card Utenlandske betalingsformidlere | INTERNAL_CASE_REASON_PRODUKT |
      | Kontaktet annet finansforetak | Sendt orientering FO and Videre analyse     | INTERNAL_CASE_REASON_TILTAK  |
    And I click button with label: "Save"
    And I hove over Key Actions
    And I click button with label: "Change Altinn Case Reason"
    Then I see following selected values in dropdown
      | DROPDOWN NAME                | FIRST VALUE                   | SECOND VALUE                                |
      | MT2_REASON_ID                | Destinasjon                   | Meldt tidligere                             |
      | INTERNAL_CASE_REASON_STRAFF  | Konkurskriminalitet           | Underslag                                   |
      | INTERNAL_CASE_REASON_MODUS   | Dokumentfalsk                 | Sosialmanipulering                          |
      | INTERNAL_CASE_REASON_PRODUKT | Mediemonitorering             | Prepay card Utenlandske betalingsformidlere |
      | INTERNAL_CASE_REASON_TILTAK  | Kontaktet annet finansforetak | Sendt orientering FO and Videre analyse     |
    And I logout from application

    Examples:
      | altID             |
      | DNBPLATMIG-3434-1 |

  @DNBPLATMIG-3434_2
  Scenario Outline: [AC S12] SC3434_02 Return for Update
    When I go to Case with alternate identifier: "<altID>"
    And I create Altinn Report with multiple dropdowns
      | FIRST VALUE                | SECOND VALUE        | DROPDOWN NAME                |
      | Annet                      | Dokumentasjon       | MT2_REASON_ID                |
      | Korrupsjon                 | Narkotika           | INTERNAL_CASE_REASON_STRAFF  |
      | Muldyr                     | Kredittmaksimering  | INTERNAL_CASE_REASON_MODUS   |
      | Digitalvaluta Kryptovaluta | DNB Boligkreditt    | INTERNAL_CASE_REASON_PRODUKT |
      | Sendt avvikling            | Sendt anbefaling FO | INTERNAL_CASE_REASON_TILTAK  |
    And I perform Return for Update key action
    And I hove over Key Actions
    And I click button with label: "Create Altinn Report"
    Then I see following selected values in dropdown
      | DROPDOWN NAME                | FIRST VALUE         | SECOND VALUE               |
      | MT2_REASON_ID                | Annet               | Dokumentasjon              |
      | INTERNAL_CASE_REASON_STRAFF  | Korrupsjon          | Narkotika                  |
      | INTERNAL_CASE_REASON_MODUS   | Kredittmaksimering  | Muldyr                     |
      | INTERNAL_CASE_REASON_PRODUKT | DNB Boligkreditt    | Digitalvaluta Kryptovaluta |
      | INTERNAL_CASE_REASON_TILTAK  | Sendt anbefaling FO | Sendt avvikling            |
    When I select 2 values from following multichoice dropdown
      | FIRST VALUE                   | SECOND VALUE                                | DROPDOWN NAME                |
      | Destinasjon                   | Meldt tidligere                             | MT2_REASON_ID                |
      | Konkurskriminalitet           | Underslag                                   | INTERNAL_CASE_REASON_STRAFF  |
      | Sosialmanipulering            | Dokumentfalsk                               | INTERNAL_CASE_REASON_MODUS   |
      | Mediemonitorering             | Prepay card Utenlandske betalingsformidlere | INTERNAL_CASE_REASON_PRODUKT |
      | Kontaktet annet finansforetak | Sendt orientering FO and Videre analyse     | INTERNAL_CASE_REASON_TILTAK  |
    And I click button with label: "Save"
    And I perform Return for Update key action
    And I hove over Key Actions
    And I click button with label: "Create Altinn Report"
    Then I see following selected values in dropdown
      | DROPDOWN NAME                | FIRST VALUE                   | SECOND VALUE                                |
      | MT2_REASON_ID                | Destinasjon                   | Meldt tidligere                             |
      | INTERNAL_CASE_REASON_STRAFF  | Konkurskriminalitet           | Underslag                                   |
      | INTERNAL_CASE_REASON_MODUS   | Dokumentfalsk                 | Sosialmanipulering                          |
      | INTERNAL_CASE_REASON_PRODUKT | Mediemonitorering             | Prepay card Utenlandske betalingsformidlere |
      | INTERNAL_CASE_REASON_TILTAK  | Kontaktet annet finansforetak | Sendt orientering FO and Videre analyse     |
    And I logout from application

    Examples:
      | altID             |
      | DNBPLATMIG-3434-2 |




