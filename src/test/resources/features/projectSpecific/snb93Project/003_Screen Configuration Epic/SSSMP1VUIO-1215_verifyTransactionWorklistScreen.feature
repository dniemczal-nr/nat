#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1215 -Dheadless=false

@snb_apps_93
@SSSMP1VUIO-1215
@SSSMP1VUIO-2100
@snb_apps_93_1.1.0
@snb_apps_93_2.5.0
@snb_apps_93_003

Feature: SSSMP1VUIO-1215-Verify Fields on Transaction worklist screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Fields on Transaction worklist screen with admin user
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I see page with title: "Transaction Worklist"
    And I click on link with text: "Active Transactions"
    And I assert that I can see any element with the following texts
      | No. of Alerts                    |
      | Transaction Id                   |
      | Transaction Reference            |
      | Related Transaction Reference    |
      | Alert Date/Time                  |
      | Message Type                     |
      | I/O                              |
      | Sender BIC                       |
      | Receiver BIC                     |
      | UETR                             |
      | Value Date                       |
      | Currency                         |
      | Amount                           |
      | Response                         |
      | Origin                           |
      | Organization Unit                |
      | No. of Matches                   |
      | Message Id                       |
      | Linked Flag                      |
      | Currency Cut-Off Time            |
      | Data Source                      |
    And I click on link with text: "All Transactions"
    And I assert that I can see any element with the following texts
      | No. of Alerts                    |
      | Transaction Id                   |
      | Transaction Reference            |
      | Related Transaction Reference    |
      | Alert Date/Time                  |
      | Message Type                     |
      | I/O                              |
      | Sender BIC                       |
      | Receiver BIC                     |
      | UETR                             |
      | Value Date                       |
      | Currency                         |
      | Amount                           |
      | Response                         |
      | Origin                           |
      | Organization Unit                |
      | No. of Matches                   |
      | Message Id                       |
      | Linked Flag                      |
      | Currency Cut-Off Time            |
      | Data Source                      |
    Then I am logging out
    Examples:
      | users |
      | admin |

  Scenario Outline: Verify Fields on Transaction worklist screen with SNB user
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I get Message ID from main content on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I see page with title: "Transaction Worklist"
    And I maximise TRANSACTION WORKLIST PARAMETERS section
    And I apply the following search criteria on Transaction Worklist Page:
      | field           | value               |
      | Date From       | 01/05/2009          |
    And I wait for end of the processing
    And I add the "Message Id" column to the result section on Transaction Worklist if not visible
    And I apply the following filters on Transaction Worklist Page:
    | field               | value                |
    | Message Id          | remembered           |
    And I open first Alert on Transaction Worklist Page
    Then I am logging out

    Examples:
      | users                     | TypeSubType           |
      | aml_investigator          | AML                   |
      | aml_supervisor            | AML                   |
      | payment_ops_investigator  | Payment Operations    |
      | payment_ops_supervisor    | Payment Operations    |
      | compliance_investigator   | Compliance            |
      | compliance_supervisor     | Compliance            |
      | ssu_investigator          | SSU                   |
      | ssu_supervisor            | SSU                   |