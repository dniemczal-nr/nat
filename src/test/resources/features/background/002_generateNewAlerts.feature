#mvn clean verify -Dcucumber.filter.tags="@generateNewAlerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@GenerateNewAlerts
@QuickRegressionAlerts


Feature: QA Data - Generate Alerts

  Background:
    Given I open NetReveal Environment

  @GenerateTfAlerts
  Scenario Outline: Generate Single Lookup Transaction Filtering Alert for value: "<values>" that has single match
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Trade Finance Manual Transaction Screening"
    And I select value: "Exportfinanzierung" from dropdown list with name: "DEPARTMENT"
    And I select value: "AVAL" from dropdown list with name: "ORGUNIT_ID"
    And I enter value: "<values>" to text field with Id: "WLMRB_TradeFinanceBOLookup_SL_AGS__WLMRB_ApplicantName_E_MEMO_3"
    And I enter unique number to text field with Id: "WLMRB_TradeFinanceBOLookup_SL_AGS__WLMRB_ReferenceNumber_ManualScreening_E_TEXT_3"
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click element by id: "WLMRB_TradeFinanceBOLookupResult_1tab"
    Then I see at least: "1" rows in section: "WLMRB_TradeFinanceBOLookupResult_1_listTable"

    Examples:
      | users     | values                         |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |
      | rbi-admin | Hans Bring Meflammenwerfer     |


  @GenerateTfAlerts
  Scenario Outline: Generate Single Lookup Transaction Filtering Alert for value: "<values>"
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Trade Finance Manual Transaction Screening"
    And I select value: "Exportfinanzierung" from dropdown list with name: "DEPARTMENT"
    And I select value: "AVAL" from dropdown list with name: "ORGUNIT_ID"
    And I enter value: "<values>" to text field with Id: "WLMRB_TradeFinanceBOLookup_SL_AGS__WLMRB_ApplicantName_E_MEMO_3"
    And I enter unique number to text field with Id: "WLMRB_TradeFinanceBOLookup_SL_AGS__WLMRB_ReferenceNumber_ManualScreening_E_TEXT_3"
    And I click on Worldcheck box
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click element by id: "WLMRB_TradeFinanceBOLookupResult_1tab"
    Then I see at least: "1" rows in section: "WLMRB_TradeFinanceBOLookupResult_1_listTable"

    Examples:
      | users     | values           |
      | rbi-admin | AL MAZIDIH       |
      | rbi-admin | AL MAZIDIH       |
      | rbi-admin | HASSAN ALIYANI   |
      | rbi-admin | HASSAN ALIYANI   |

  @WIP
  @GenerateTsAlerts
  Scenario Outline: Generate RT JMS Transaction Screening Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I send xml RT messages via JMS API from file "./testFiles/templates/template.txt" and return "BAE.TRXSUSPECTACKQUEUE" with "HIT"

    Examples:
      | users     |
      | rbi-admin |
      | rbi-admin |
      | rbi-admin |
      | rbi-admin |
      | rbi-admin |
      | rbi-admin |

  Scenario Outline: Generate RT SOAP Transaction Filtering Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I send messages via SOAP API from file "./testFiles/realTimeMessages/SOAP_message.xml" and return with "HIT"

    Examples:
      | users     |
      | rbi-admin |
      | rbi-admin |

  Scenario Outline: Generate RT Pulsar Transaction Filtering Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I send messages via Pulsar from file "<file>" to "<inputTopic>" and return to "<responseTopic>" with "<HIT/NOHT>"

    Examples:
      | users     | file                                                                                                         | inputTopic                                | responseTopic                              | HIT/NOHT |
      | rbi-admin | ./testFiles/realTimeMessages/Pulsar/bae/internal/nr-wlm-GenericTransaction-in/pulsar-swift-example_msg3.xml  | bae/internal/nr-wlm-GenericTransaction-in | bae/internal/nr-wlm-GenericTransaction-out | NOHIT    |


#  @GenerateEsAlerts
#  @WlmEsAlerts
#
#  Scenario Outline: Generate Single Lookup Entity Screening Alert for value: "<values>"
#    When I log into NetReveal as "<users>"
#    And I am on Main Menu
#    And I open menu item: "WLM->Manual Name Screening"
#    And I select value: "AVAL" from dropdown list with name: "ORGUNIT_CODE"
#    And I enter value: "<values>" to text field with Id: "WLMRB__ManualNameScreening__WLMRB_BankName_E_Text"
#    And I click on Worldcheck box
#    And I click element by text: "Screen"
#    And I wait here for: "2" seconds
#    Then I see at least: "2" rows in section: "WLMRB_ResultsManualNameScreening_EimInt_interactiveListTable"
#
#    Examples:
#      | users     | values                                         |
#      | rbi-admin | FC BELSHINA BOBRUISK                           |
#      | rbi-admin | FC BELSHINA BOBRUISK                           |
#      | rbi-admin | FC BELSHINA BOBRUISK                           |
#      | rbi-admin | FC BELSHINA BOBRUISK                           |
#      | rbi-admin | FC BELSHINA BOBRUISK                           |
#      | rbi-admin | FC BELSHINA BOBRUISK                           |
#      | rbi-admin | CENTRAL BANK OF THE RUSSIAN FEDERATION         |
#      | rbi-admin | VTB BANK PUBLIC JOINT STOCK COMPANY            |
#   #   | rbi-admin | PUBLIC JOINT STOCK COMPANY SBERBANK OF RUSSIA  |
#      | rbi-admin | JOINT STOCK COMPANY RUSSIAN AGRICULTURAL BANK  |
#      | rbi-admin | PROMSVYAZBANK PUBLIC JOINT STOCK COMPANY       |
#      | rbi-admin | NATIONAL WEALTH FUND OF THE RUSSIAN FEDERATION |
#      | rbi-admin | ADVANCED RESEARCH FOUNDATION                   |
#      | rbi-admin | ALPHA TRADING INVESTMENTS LIMITED              |
#      | rbi-admin | TOV TORHOVYI DIM LK-UKRAINA                    |
#      | rbi-admin | ROSSIISKAJA GAZETA                             |
#      | rbi-admin | LIMITED LIABILITY COMPANY RSB-GROUP            |
#      | rbi-admin | FC BELSHINA BOBRUISK                           |


#  Scenario Outline: Generate RT REST Transaction Screening Alert
#    When I log into NetReveal as "<users>"
#    And I am on Main Menu
#    Then I send xml RT MT messages via REST API from file "SWIFT_MT_message.xml" and store Response Info
#
#    Examples:
#      | users     |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |

#  @GenerateSanPepAlerts
#  Scenario Outline: Generate Single Lookup San & PEP Alerts for QA environment
#    When I log into NetReveal as "<users>"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
#    And I select value: "Subject" from dropdown list with name: "DS_ID"
#    And I click button with label: "Change"
#    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
#    And I enter value: "<values>" to text field with Id: "sys_singlelookup_section_DSFields__subject_name_mvf_0"
#    And I click button with label: "Perform"
#    And I wait here for: "2" seconds
#    And I click popup field by id: "popup_WLM_SingleLookupResults_EimInt"
#    And I click element by id: "WLM_SingleLookup_AlertsListPopUprow0"
#    Then I see value: "Assemble and View Alert Information" in text field: "EIM_AssembleViewAlertInformationtab"
#
#    Examples:
#      | users | values                |
#      | rbi-admin | Jose Maria Sison      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Ubi Lipae      |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |
#      | rbi-admin | Kurt Yeansford |

#  @GenerateAMLAlerts
#  Scenario Outline: Generate AML Alerts for QA environment
#    When I log into NetReveal as "<users>"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Alerts->Create Alert"
#    And I am providing and submitting a search criteria on Create Alert:
#      | field             | value  |
#      | Type/Sub-Type     | AML    |
#      | Description       | BEST   |
#      | Organization Unit | Europe |
#      | Score             | 55     |
#    Then I assert that Alert is created on Alert Details Page
#    And I assert that Alert status is "Triage" on Alert Details Page
#
#    Examples:
#      | users |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |
#      | rbi-admin |