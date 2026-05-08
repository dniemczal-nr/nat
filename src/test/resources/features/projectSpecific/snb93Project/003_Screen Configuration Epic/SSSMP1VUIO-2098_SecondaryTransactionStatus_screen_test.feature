#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-209 -Dheadless=false
#@snb_apps_93
#@snb_apps_93_003
#@SSSMP1VUIO-2098
#@snb_apps_93_2.04.0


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
    And I click link with title: "Transaction IDs:"
    And I see page with title: "Associated Alerts"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I see page with title: "Transaction Secondary Status"
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Completed/Payment Ops Completed" value
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Completed/Payment Ops Pending" value
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Pending/Payment Ops Completed" value
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Pending/Payment Ops Pending" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Compliance Escalated Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Rejected Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Released Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Authorization Pending Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Under Investigation Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "New Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Information Pending Alert(s)" value

    Examples:
      | XML SOAP File                                 | 2nd Response Queue   | Output Path                                       | 1st Alert Domain   | 1st Alert Domain Investigator Group   | 1st Alert Domain Supervisor Group   | 2nd Alert Domain | 2nd Alert Domain Investigator Group | 2nd Alert Domain Supervisor Group | Output Path No Response                           |
      | SWIFT_IN_2ALERTS_TESTDATA_SOAP.xml            | BESS.OUT.2           | testFiles/MxMessages/SWIFTINMessage.xml.out       | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/SWIFTINMessage.xml.out       |