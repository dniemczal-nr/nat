#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2098 -Dheadless=false

@snb_apps_93
@snb_apps_93_003
@SSSMP1VUIO-2098
@snb_apps_93_2.05.0
@2098-test-evidence

Feature: SSSMP1VUIO-2098-Transaction Secondary Status screen check

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test functionality of screen SNB_WLM_TransactionSecondaryStatus
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    And I clear the message queue "<2nd Response Queue>"
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I see page with title: "Transaction Secondary Status"
    And I click link with title: "No. of Alerts"
    And I see page with title: "Associated Alerts"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I see page with title: "Transaction Secondary Status"
    And I click button with label: "SNB_WLM_TransactionSecondaryStatus_ListSNB_WLM_TransactionSecondaryStatus_ExportToExcel0"
    And I wait for end of the processing
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Completed/Payment Ops Completed" value
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Completed/Payment Ops Pending" value
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Pending/Payment Ops Completed" value
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Pending/Payment Ops Pending" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Rejected Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Released Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Authorization Pending Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Under Investigation Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "New Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Information Pending Alert(s)" value
    Then I am logging out

    Examples:
      | XML SOAP File                                 | 2nd Response Queue   |
      | SWIFT_IN_2ALERTS_TESTDATA_SOAP.xml            | BESS.OUT.2           |
