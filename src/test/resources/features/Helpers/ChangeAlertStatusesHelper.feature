#mvn clean verify -Dtags="@ChangeAlertStatuses" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
#mvn clean verify -Dtags="@ChangeAlertStatuses" -Dbrowser=edge -Dmaximise=true -Dapplication.hostname=10.222.21.64

Feature: Change Alert Statuses

  @ChangeAlertStatuses
  Scenario: Convert alerts to alerts in different statuses
    When I change alert statuses with at_txn_identifier value like ""