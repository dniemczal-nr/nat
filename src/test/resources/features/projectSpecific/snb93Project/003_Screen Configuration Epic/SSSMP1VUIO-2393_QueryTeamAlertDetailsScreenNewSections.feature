#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-209 -Dheadless=false
@snb_apps_93
@SSSMP1VUIO-2393
@snb_apps_93_2.04.0
@snb_apps_93_003
@rt2

Feature: SSSMP1VUIO-2393-Verify Message section in Query Team Alert Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Message section and its highlighting in Query Alert Details screen
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <svnFile> |

    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field                           | value         |
      | Date From                       | 01/05/2009    |
    And I filter results by "Data source" column with "<DataSource>" value
    And I search for the remembered transaction ID in the Message Id field on Query Team Alerts Page
    And I open first Alert on Query Team Alerts Page
    And I wait for end of the processing
    And I see section with name: "<SectionType>"
    Then I verify CSS class "platformHighlighted" on field "<HitField>" in container "<sectionType>" is not present
    Then I verify CSS class "platformHighlighted" on field "<noHitField>" in container "<sectionType>" is not present
    Then I am logging out

    Examples:
      | DataSource         | SectionType            | svnFile                          | HitField                                                                                                 | noHitField               | sectionType                       |
      | BankTrade          | Complete GT Message    | 2393_SOAP_BANKTRADE.xml          | account_number                                                                                           | shipping_company1        | SNB_WLM_QueryCompleteGTMessage    |
      | GenericTransaction | Complete GT Message    | 2393_SOAP_GENERICTRANSACTION.xml | creditor_agent_acc_name                                                                                  | creditor_agent_name      | SNB_WLM_QueryCompleteGTMessage    |
      | MoneyGram          | Complete GT Message    | 2393_SOAP_MONEYGRAM.xml          | SENDER_ID                                                                                                | MESSAGE_TO_RECIPIENT     | SNB_WLM_QueryCompleteGTMessage    |
      | QuickPay           | Complete GT Message    | 2393_SOAP_QUICKPAY.xml           | DELIVERY_DETAIL_1                                                                                        | SENDER_IBAN              | SNB_WLM_QueryCompleteGTMessage    |
      | SarieMX            | Complete GT Message    | 2393_SOAP_SARIEMX.xml            | debtor_agent_account                                                                                     | charges_account_acc_name | SNB_WLM_QueryCompleteGTMessage    |
      | NeoIndonesia       | Complete GT Message    | 2393_SOAP_NEOINDONESIA.xml       | recipient_account_number                                                                                 | SENDER_NAME              | SNB_WLM_QueryCompleteGTMessage    |
      | SARIE              | Complete SWIFT Message | 2393_SOAP_SARIEMT.xml            | :23:AMLMCustCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC | :25:SomeDude             | SNB_WLM_QueryCompleteSWIFTMessage |
      | SWIFT              | Complete SWIFT Message | 2393_SOAP_SWIFTMT.xml            | Saddam Hussein                                                                                           | :23B:CRED                | SNB_WLM_QueryCompleteSWIFTMessage |

  Scenario Outline: Verify Message section and its highlighting in Query Alert Details screen - PreScreening via RT2
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
      | <svnFile> |
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field                           | value         |
      | Date From                       | 01/05/2009    |
    And I filter results by "Data source" column with "<DataSource>" value
    And I search for the remembered transaction ID in the Message Id field on Query Team Alerts Page
    And I open first Alert on Query Team Alerts Page
    And I wait for end of the processing
    And I see section with name: "<SectionType>"
    Then I verify CSS class "platformHighlighted" on field "<HitField>" in container "<sectionType>" is not present
    Then I verify CSS class "platformHighlighted" on field "<noHitField>" in container "<sectionType>" is not present
    Then I am logging out

    Examples:
      | DataSource   | SectionType         | svnFile                    | HitField     | noHitField      | sectionType                    |
      | PreScreening | Complete GT Message | 2393_SOAP_PRESCREENING.xml | receiverName | transactionCode | SNB_WLM_QueryCompleteGTMessage |

