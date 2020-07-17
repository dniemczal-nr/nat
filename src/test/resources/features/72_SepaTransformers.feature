#mvn clean verify -Dtags="@72" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@72
@NetReveal
@SEPA
@Transformers
@WLM

Feature: 72 SEPA Transformers

  @72-1
  @Positive
  @Functional
  @ignore
  @P2
  Scenario Outline: Verify that SEPA message can be send via MQ and is correctly transformed
    Given I have file "<Filename>" available in SVN
    When I send "<Filename>" file from SVN to queue "<Input Queue>"
    Then I assert that content of message that was send via "<Input Queue>" queue with id "<Message Id>" contains "<Content>"

  @EBE000320-1277
    Examples:
      | Filename            | Message Id                             | Input Queue                   | Content                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | SEPATestMessage.txt | SWIFT_MX_TRANSACTION_WORKLIST_TEST#0#0 | GPE2FACP.SCT.SCREENING.REQ.QL | account_in = GB15NWBK50000219467346, account_out = GB23RBOS16324555467319, agent_bic_in = DEUTDEF0, agent_bic_out = NDEAMTKKVPU, amount = 40, beneficiary_account = GB23RBOS16324555467319, beneficiary_address_line = Mugabe Adrian Robert 1, beneficiary_address_line = Mugabe Adrian Robert 2, beneficiary_address_line_l1 = Mugabe Adrian Robert 1, beneficiary_address_line_l2 = Mugabe Adrian Robert 2, beneficiary_agent_bic = NDEAMTKKVPU, beneficiary_agent_bic_bic6 = NDEAMT, beneficiary_agent_bic_iso2 = MT, beneficiary_name = Miguel BATISTA, channel = DOM_FI_SEPA_IN_USTRD, creditor_account = GB23RBOS16324555467319, creditor_address_line = Mugabe Adrian Robert 1, creditor_address_line = Mugabe Adrian Robert 2, creditor_address_line_l1 = Mugabe Adrian Robert 1, creditor_address_line_l2 = Mugabe Adrian Robert 2, creditor_agent_bic = NDEAMTKKVPU, creditor_agent_bic_bic6 = NDEAMT, creditor_agent_bic_iso2 = MT, creditor_country = CU, creditor_name = Miguel BATISTA, currency = EUR, debtor_account = GB15NWBK50000219467346, debtor_address_line = 8139 GOOD STREET, debtor_address_line = Mugabe Adrian Robert d, debtor_address_line_l1 = 8139 GOOD STREET, debtor_address_line_l2 = Mugabe Adrian Robert d, debtor_agent_bic = DEUTDEF0, debtor_agent_bic_bic6 = DEUTDE, debtor_agent_bic_iso2 = DE, debtor_country = CU, debtor_name = Osama Bin Laden, direction = I, domestic = TRUE, instant = FALSE, interbank_settlement_amount_currency = EUR, kyc_approved = TRUE, mti = FIToFICstmrCdtTrf, ordering_account = GB15NWBK50000219467346, ordering_address_line = 8139 GOOD STREET, ordering_address_line = Mugabe Adrian Robert d, ordering_address_line_l1 = 8139 GOOD STREET, ordering_address_line_l2 = Mugabe Adrian Robert d, ordering_agent_bic = DEUTDEF0, ordering_agent_bic_bic6 = DEUTDE, ordering_agent_bic_iso2 = DE, ordering_name = Osama Bin Laden, organisation_out = DEUTDEF0, organisation_out_bic6 = DEUTDE, organisation_out_iso2 = DE, |


  @72-2
  @Positive
  @Functional
  @ignore
  @P2
  Scenario Outline: Verify that SEPA message can be send via Batchbridge and is correctly transformed
    Given I have file "SEPATestMessage.txt" available in SVN
    When I put "SEPA" batch named "SEPATestMessage.txt" from SVN dir "" with its corresponding flag file
    Then I assert that transaction in batch message named "<Filename>" contains "<Content>"
  @EBE000320-1277
    Examples:
      | Filename            | Content                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | SEPATestMessage.txt | account_in = GB15NWBK50000219467346, account_out = GB23RBOS16324555467319, agent_bic_in = DEUTDEF0, agent_bic_out = NDEAMTKKVPU, amount = 40, beneficiary_account = GB23RBOS16324555467319, beneficiary_address_line = Mugabe Adrian Robert 1, beneficiary_address_line = Mugabe Adrian Robert 2, beneficiary_address_line_l1 = Mugabe Adrian Robert 1, beneficiary_address_line_l2 = Mugabe Adrian Robert 2, beneficiary_agent_bic = NDEAMTKKVPU, beneficiary_agent_bic_bic6 = NDEAMT, beneficiary_agent_bic_iso2 = MT, beneficiary_name = Miguel BATISTA, channel = DOM_FI_SEPA_IN_USTRD, creditor_account = GB23RBOS16324555467319, creditor_address_line = Mugabe Adrian Robert 1, creditor_address_line = Mugabe Adrian Robert 2, creditor_address_line_l1 = Mugabe Adrian Robert 1, creditor_address_line_l2 = Mugabe Adrian Robert 2, creditor_agent_bic = NDEAMTKKVPU, creditor_agent_bic_bic6 = NDEAMT, creditor_agent_bic_iso2 = MT, creditor_country = CU, creditor_name = Miguel BATISTA, currency = EUR, debtor_account = GB15NWBK50000219467346, debtor_address_line = 8139 GOOD STREET, debtor_address_line = Mugabe Adrian Robert d, debtor_address_line_l1 = 8139 GOOD STREET, debtor_address_line_l2 = Mugabe Adrian Robert d, debtor_agent_bic = DEUTDEF0, debtor_agent_bic_bic6 = DEUTDE, debtor_agent_bic_iso2 = DE, debtor_country = CU, debtor_name = Osama Bin Laden, direction = I, domestic = TRUE, instant = FALSE, interbank_settlement_amount_currency = EUR, kyc_approved = TRUE, mti = FIToFICstmrCdtTrf, ordering_account = GB15NWBK50000219467346, ordering_address_line = 8139 GOOD STREET, ordering_address_line = Mugabe Adrian Robert d, ordering_address_line_l1 = 8139 GOOD STREET, ordering_address_line_l2 = Mugabe Adrian Robert d, ordering_agent_bic = DEUTDEF0, ordering_agent_bic_bic6 = DEUTDE, ordering_agent_bic_iso2 = DE, ordering_name = Osama Bin Laden, organisation_out = DEUTDEF0, organisation_out_bic6 = DEUTDE, organisation_out_iso2 = DE, |


  @72-3
  @Positive
  @Functional
  @ignore
  @P2
  Scenario Outline: Verify that SEPA message can be send via Send Test Message and is correctly transformed
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    And I have file "<Filename>" available in SVN
    And I send this "<Filename>" through NetReveal SVN
    Then I assert that The Action completed successfully message is displayed for all files from the SVN directory
    And I assert that content of message that was send via "<Queue>" queue with id "<Message Id>" contains "<Content>"
    And I am on Main Menu
    And I log out

  @EBE000320-1277
    Examples:
      | Filename            | Message Id                             | Queue         | Content                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | SEPATestMessage.txt | SWIFT_MX_TRANSACTION_WORKLIST_TEST#0#0 | RealTimeQueue | account_in = GB15NWBK50000219467346, account_out = GB23RBOS16324555467319, agent_bic_in = DEUTDEF0, agent_bic_out = NDEAMTKKVPU, amount = 40, beneficiary_account = GB23RBOS16324555467319, beneficiary_address_line = Mugabe Adrian Robert 1, beneficiary_address_line = Mugabe Adrian Robert 2, beneficiary_address_line_l1 = Mugabe Adrian Robert 1, beneficiary_address_line_l2 = Mugabe Adrian Robert 2, beneficiary_agent_bic = NDEAMTKKVPU, beneficiary_agent_bic_bic6 = NDEAMT, beneficiary_agent_bic_iso2 = MT, beneficiary_name = Miguel BATISTA, channel = DOM_FI_SEPA_IN_USTRD, creditor_account = GB23RBOS16324555467319, creditor_address_line = Mugabe Adrian Robert 1, creditor_address_line = Mugabe Adrian Robert 2, creditor_address_line_l1 = Mugabe Adrian Robert 1, creditor_address_line_l2 = Mugabe Adrian Robert 2, creditor_agent_bic = NDEAMTKKVPU, creditor_agent_bic_bic6 = NDEAMT, creditor_agent_bic_iso2 = MT, creditor_country = CU, creditor_name = Miguel BATISTA, currency = EUR, debtor_account = GB15NWBK50000219467346, debtor_address_line = 8139 GOOD STREET, debtor_address_line = Mugabe Adrian Robert d, debtor_address_line_l1 = 8139 GOOD STREET, debtor_address_line_l2 = Mugabe Adrian Robert d, debtor_agent_bic = DEUTDEF0, debtor_agent_bic_bic6 = DEUTDE, debtor_agent_bic_iso2 = DE, debtor_country = CU, debtor_name = Osama Bin Laden, direction = I, domestic = TRUE, instant = FALSE, interbank_settlement_amount_currency = EUR, kyc_approved = TRUE, mti = FIToFICstmrCdtTrf, ordering_account = GB15NWBK50000219467346, ordering_address_line = 8139 GOOD STREET, ordering_address_line = Mugabe Adrian Robert d, ordering_address_line_l1 = 8139 GOOD STREET, ordering_address_line_l2 = Mugabe Adrian Robert d, ordering_agent_bic = DEUTDEF0, ordering_agent_bic_bic6 = DEUTDE, ordering_agent_bic_iso2 = DE, ordering_name = Osama Bin Laden, organisation_out = DEUTDEF0, organisation_out_bic6 = DEUTDE, organisation_out_iso2 = DE, |

  @72-4
  @Functional
  @ignore
  @P2
  Scenario Outline: Verify that sending SEPA message on <Input Queue> causes response on <Output Queue>
    Given I have file "<Filename>" available in SVN
    When I send "<Filename>" file from SVN to queue "<Input Queue>"
    Then I read msg from queue: "<Output Queue>" with Id: "<Message Id>" containing text: ""
    Examples:
      | Filename            | Message Id                             | Input Queue                   | Output Queue                  |
      | SEPATestMessage.txt | SWIFT_MX_TRANSACTION_WORKLIST_TEST#0#0 | GPE2FACP.SCT.SCREENING.REQ.QL | FACP2GPE.SCT.SCREENING.REP.QL |
