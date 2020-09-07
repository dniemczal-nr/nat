#mvn clean verify -Dtags="@100" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@100
@NetReveal

Feature: 100 Integration Testing

  @ignore
  @100-1
  Scenario: 100-1 Verify that alerts from International Units are available only in 'L3' statuses
    Then I assert that alerts from following Units are available only in 'L3' statuses
      | London   |
      | Shanghai |
