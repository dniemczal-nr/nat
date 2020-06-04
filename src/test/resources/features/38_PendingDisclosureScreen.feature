mvn clean verify -Dtags="@38" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0422

@38
@Cases
@PendingDisclosureScreen
@AML
@Screens
@Workflows

Feature: 38 Pending Disclosures Screen

  Background:
    Given I open NetReveal Environment

  @38-7
  @Positive
  @Disclosures
  @DisclosureScreens
  @EBE000320-1901
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: Verify that default sort order is asc by 'CREATE_DATE' on My Pending Disclosures
    When I log into NetReveal as "mlro"
    And I open menu item: "My work->My Disclosures->Pending"
    Then I see that disclosures are in asc order by 'Create Date' column