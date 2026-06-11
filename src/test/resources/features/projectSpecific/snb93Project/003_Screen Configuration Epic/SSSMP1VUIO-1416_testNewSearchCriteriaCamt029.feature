#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1416 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1416
@snb_apps_93_1.7.0
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-1416-Ensure Camt 029 search criteria are added and mapped correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-1416_Camt029MessageSearchCriteria.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                                                                                                              |
      | Active/Inactive                 | Active                                                                                                             |
      | Status                          | New                                                                                                                |
      | Date From                       | 02/10/2023                                                                                                         |
      | Requester Name                  | Debtor Name                                                                                                        |
      | Receiver Name                   | AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN               |
      | Sender BIC                      | DEBTORBI                                                                                                           |
      | Receiver BIC                    | CREDITOR                                                                                                           |
      | Third Party BIC                 | EFGHUS44                                                                                                           |
      | Alert ID                        | W%                                                                                                                 |
    And I click button with label: "Search"
    And I filter results by "Realtime Message ID" column with "CAMT029_MAP_00109" value
    And I filter results by "Type/Sub-Type" column with "AML" value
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
    Then I am logging out

    Examples:
      | users |
      | admin |


  Scenario Outline: 2-SNB Attributes test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    #Check search criteria fields - SNB Attributes
    And I am providing and submitting a search criteria on My Alerts:
      | field           | value                                                                                                              |
      | Requester Name  | Debtor Name                                                                                                        |
      | Alert ID        | W%                                                                                                                 |
      | Receiver Name   | AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN               |
      | Sender BIC      | DEBTORBI                                                                                                           |
      | Receiver BIC    | CREDITOR                                                                                                           |
      | Third Party BIC | EFGHUS44                                                                                                           |
    And I filter results by "Realtime Message ID" column with "CAMT029_MAP_00109" value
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
    Then I am logging out

    Examples:
      | users |
      | admin |