#mvn clean verify -Dcucumber.filter.tags=@T3_04_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@T3_04_02

Feature: 04 Base platform - 02 - Groups configuration

  Scenario: I check the groups configuration
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 80030 L1 Analyst Group       | AML                       | BIH | AML L1 Analyst             |
      | 00038 CDD AML Function Group | CDD - Customer Acceptance | BIB | CDD AML Function           |
      | 00038 CDD AML Function Group | Sanctions & PEP           | BIB | CDD AML Function           |
      | 00038 CDD AML Function Group | WLM                       | BIB | WLM Watchlists Access Role |
