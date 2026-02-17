#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1412 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1412
@snb_apps_93_1.7.0
@snb_apps_93_003
@sanity_check

Feature: SSSMP1VUIO-1412-Ensure Pain 001 search criteria are added and mapped correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-1411_Pain001MessageSearchCriteria.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                                                                                                          |
      | Transaction Reference 20        | PAIN00100109                                                                                                   |
      | Active/Inactive                 | Active                                                                                                         |
      | Status                          | New                                                                                                            |
      | Requester Account Number - IBAN | DE21500105170123456789                                                                                         |
      | Receiver Account Number - IBAN  | CR89370400440532013000                                                                                         |
      | Requester Name                  | Debtor Name                                                                                                    |
      | Receiver Name                   | AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN           |
      | Sender BIC                      | DEBTBICX                                                                                                       |
      | Receiver BIC                    | CREDTICX                                                                                                       |
      | Alert ID                        | W%                                                                                                             |
    And I filter results by "Realtime Message ID" column with "PAIN001_MAP_00109" value
    And I filter results by "Status" column with "New" value
#    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    #SNB Attributes CHECK
    And I assert that I can see any element with text "SNB Attributes"
    And I assert that I can see any element with the following texts
      | Transaction Reference 20          |
      | Value Date                        |
      | Amount Between                    |
      | Currency                          |
      | Requester Account Number - IBAN   |
      | Receiver Account Number - IBAN    |
      | Requester Name                    |
      | Receiver Name                     |
      | Requester BIC                     |
      | Receiver BIC                      |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | users |
      | admin |

  Scenario Outline: 2-SNB Attributes test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximise SEARCH MY ALERTS section
    And I am providing and submitting a search criteria on My Alerts:
    #SNB Attributes CHECK
      | field                           | value                                                                                                          |
      | Transaction Reference 20        | PAIN00100109                                                                                                   |
      | Requester Account Number - IBAN | DE21500105170123456789                                                                                         |
      | Receiver Account Number - IBAN  | CR89370400440532013000                                                                                         |
      | Requester Name                  | Debtor Name                                                                                                    |
      | Receiver Name                   | AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN           |
      | Sender BIC                      | DEBTBICX                                                                                                       |
      | Receiver BIC                    | CREDTICX                                                                                                       |
      | Alert ID                        | W%                                                                                                             |
    And I filter results by "Realtime Message ID" column with "PAIN001_MAP_00109" value
    And I assert that I can see any element with text "SNB Attributes"
    And I assert that I can see any element with the following texts
      | Transaction Reference 20          |
      | Value Date                        |
      | Amount Between                    |
      | Currency                          |
      | Requester Account Number - IBAN   |
      | Receiver Account Number - IBAN    |
      | Requester Name                    |
      | Receiver Name                     |
      | Requester BIC                     |
      | Receiver BIC                      |

    Examples:
      | users |
      | admin |