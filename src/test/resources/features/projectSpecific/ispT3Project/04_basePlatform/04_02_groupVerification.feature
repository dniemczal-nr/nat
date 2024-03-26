#mvn clean verify -Dcucumber.filter.tags=@T3_04_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@T3_04_02

Feature: 04 Base platform - 02 - Groups configuration

#  Scenario: I check the groups configuration for chapter 4.2 BP specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 03069 NM L1 Analyst Maker Group               | WLM S&P | 03069 | NM L1 Analyst Maker              |
#      | 03069 NM L1 Analyst Maker Group               | WLM     | 03069 | WLM Global Watchlist Access Role |
#      | 03069 NM L1 Analyst Checker Group             | WLM S&P | 03069 | NM L1 Analyst Checker            |
#      | 03069 NM L1 Analyst Checker Group             | WLM     | 03069 | WLM Global Watchlist Access Role |
#      | 03069 NM L1 Local Analyst Maker Local Group   | WLM S&P | 03069 | NM L1 Local Analyst Maker        |
#      | 03069 NM L1 Local Analyst Maker Local Group   | WLM     | 03069 | WLM Global Watchlist Access Role |
#      | 03069 NM L1 Local Analyst Checker Local Group | WLM S&P | 03069 | NM L1 Local Analyst Checker      |
#      | 03069 NM L1 Local Analyst Checker Local Group | WLM     | 03069 | WLM Global Watchlist Access Role |
#      | 03069 NM L1 Supervisor Group                  | WLM S&P | 03069 | NM L1 Supervisor                 |
#      | 03069 NM L1 Supervisor Group                  | WLM     | 03069 | WLM Global Watchlist Access Role |
#      | 03069 NM L2 FIUAC HO Group                    | WLM S&P | 03069 | NM L2 FIUAC HO                   |
#      | 03069 NM L2 FIUAC HO Group                    | WLM     | 03069 | WLM Global Watchlist Access Role |
#      | 03069 AML Compliance Audit Group              | WLM S&P | 03069 | AML Compliance Audit             |
#      | 03069 AML Compliance Audit Group              | WLM     | 03069 | WLM Global Watchlist Access Role |
#      | 03069 NM QA Team Group                        | WLM S&P | 03069 | NM QA Team                       |
#      | 03069 NM QA Team Group                        | WLM     | 03069 | WLM Global Watchlist Access Role |
#      | 03069 NM Exclusion Approver Group             | WLM S&P | 03069 | NM Exclusion Approver            |
#      | 03296 NM L1 Analyst Maker Group               | WLM S&P | 03296 | NM L1 Analyst Maker              |
#      | 03296 NM L1 Analyst Maker Group               | WLM     | 03296 | WLM Global Watchlist Access Role |
#      | 03296 NM L1 Analyst Checker Group             | WLM S&P | 03296 | NM L1 Analyst Checker            |
#      | 03296 NM L1 Analyst Checker Group             | WLM     | 03296 | WLM Global Watchlist Access Role |
#      | 03296 NM L1 Local Analyst Maker Local Group   | WLM S&P | 03296 | NM L1 Local Analyst Maker        |
#      | 03296 NM L1 Local Analyst Maker Local Group   | WLM     | 03296 | WLM Global Watchlist Access Role |
#      | 03296 NM L1 Local Analyst Checker Local Group | WLM S&P | 03296 | NM L1 Local Analyst Checker      |
#      | 03296 NM L1 Local Analyst Checker Local Group | WLM     | 03296 | WLM Global Watchlist Access Role |
#      | 03296 NM L1 Supervisor Group                  | WLM S&P | 03296 | NM L1 Supervisor                 |
#      | 03296 NM L1 Supervisor Group                  | WLM     | 03296 | WLM Global Watchlist Access Role |
#      | 03296 NM L2 FIUAC HO Group                    | WLM S&P | 03296 | NM L2 FIUAC HO                   |
#      | 03296 NM L2 FIUAC HO Group                    | WLM     | 03296 | WLM Global Watchlist Access Role |
#      | 03296 AML Compliance Audit Group              | WLM S&P | 03296 | AML Compliance Audit             |
#      | 03296 AML Compliance Audit Group              | WLM     | 03296 | WLM Global Watchlist Access Role |
#      | 03296 NM QA Team Group                        | WLM S&P | 03296 | NM QA Team                       |
#      | 03296 NM QA Team Group                        | WLM     | 03296 | WLM Global Watchlist Access Role |
#      | 03296 NM Exclusion Approver Group             | WLM S&P | 03296 | NM Exclusion Approver            |
#      | 03239 NM L1 Analyst Maker Group               | WLM S&P | 03239 | NM L1 Analyst Maker              |
#      | 03239 NM L1 Analyst Maker Group               | WLM     | 03239 | WLM Global Watchlist Access Role |
#      | 03239 NM L1 Analyst Checker Group             | WLM S&P | 03239 | NM L1 Analyst Checker            |
#      | 03239 NM L1 Analyst Checker Group             | WLM     | 03239 | WLM Global Watchlist Access Role |
#      | 03239 NM L1 Local Analyst Maker Local Group   | WLM S&P | 03239 | NM L1 Local Analyst Maker        |
#      | 03239 NM L1 Local Analyst Maker Local Group   | WLM     | 03239 | WLM Global Watchlist Access Role |
#      | 03239 NM L1 Local Analyst Checker Local Group | WLM S&P | 03239 | NM L1 Local Analyst Checker      |
#      | 03239 NM L1 Local Analyst Checker Local Group | WLM     | 03239 | WLM Global Watchlist Access Role |
#      | 03239 NM L1 Supervisor Group                  | WLM S&P | 03239 | NM L1 Supervisor                 |
#      | 03239 NM L1 Supervisor Group                  | WLM     | 03239 | WLM Global Watchlist Access Role |
#      | 03239 NM L2 FIUAC HO Group                    | WLM S&P | 03239 | NM L2 FIUAC HO                   |
#      | 03239 NM L2 FIUAC HO Group                    | WLM     | 03239 | WLM Global Watchlist Access Role |
#      | 03239 AML Compliance Audit Group              | WLM S&P | 03239 | AML Compliance Audit             |
#      | 03239 AML Compliance Audit Group              | WLM     | 03239 | WLM Global Watchlist Access Role |
#      | 03239 NM QA Team Group                        | WLM S&P | 03239 | NM QA Team                       |
#      | 03239 NM QA Team Group                        | WLM     | 03239 | WLM Global Watchlist Access Role |
#      | 03239 NM Exclusion Approver Group             | WLM S&P | 03239 | NM Exclusion Approver            |
#      | 03385 NM L1 Analyst Maker Group               | WLM S&P | 03385 | NM L1 Analyst Maker              |
#      | 03385 NM L1 Analyst Maker Group               | WLM     | 03385 | WLM Global Watchlist Access Role |
#      | 03385 NM L1 Analyst Checker Group             | WLM S&P | 03385 | NM L1 Analyst Checker            |
#      | 03385 NM L1 Analyst Checker Group             | WLM     | 03385 | WLM Global Watchlist Access Role |
#      | 03385 NM L1 Local Analyst Maker Local Group   | WLM S&P | 03385 | NM L1 Local Analyst Maker        |
#      | 03385 NM L1 Local Analyst Maker Local Group   | WLM     | 03385 | WLM Global Watchlist Access Role |
#      | 03385 NM L1 Local Analyst Checker Local Group | WLM S&P | 03385 | NM L1 Local Analyst Checker      |
#      | 03385 NM L1 Local Analyst Checker Local Group | WLM     | 03385 | WLM Global Watchlist Access Role |
#      | 03385 NM L1 Supervisor Group                  | WLM S&P | 03385 | NM L1 Supervisor                 |
#      | 03385 NM L1 Supervisor Group                  | WLM     | 03385 | WLM Global Watchlist Access Role |
#      | 03385 NM L2 FIUAC HO Group                    | WLM S&P | 03385 | NM L2 FIUAC HO                   |
#      | 03385 NM L2 FIUAC HO Group                    | WLM     | 03385 | WLM Global Watchlist Access Role |
#      | 03385 AML Compliance Audit Group              | WLM S&P | 03385 | AML Compliance Audit             |
#      | 03385 AML Compliance Audit Group              | WLM     | 03385 | WLM Global Watchlist Access Role |
#      | 03385 NM QA Team Group                        | WLM S&P | 03385 | NM QA Team                       |
#      | 03385 NM QA Team Group                        | WLM     | 03385 | WLM Global Watchlist Access Role |
#      | 03385 NM Exclusion Approver Group             | WLM S&P | 03385 | NM Exclusion Approver            |
#      | 32334 NM L1 Analyst Maker Group               | WLM S&P | 32334 | NM L1 Analyst Maker              |
#      | 32334 NM L1 Analyst Maker Group               | WLM     | 32334 | WLM Global Watchlist Access Role |
#      | 32334 NM L1 Analyst Checker Group             | WLM S&P | 32334 | NM L1 Analyst Checker            |
#      | 32334 NM L1 Analyst Checker Group             | WLM     | 32334 | WLM Global Watchlist Access Role |
#      | 32334 NM L1 Local Analyst Maker Local Group   | WLM S&P | 32334 | NM L1 Local Analyst Maker        |
#      | 32334 NM L1 Local Analyst Maker Local Group   | WLM     | 32334 | WLM Global Watchlist Access Role |
#      | 32334 NM L1 Local Analyst Checker Local Group | WLM S&P | 32334 | NM L1 Local Analyst Checker      |
#      | 32334 NM L1 Local Analyst Checker Local Group | WLM     | 32334 | WLM Global Watchlist Access Role |
#      | 32334 NM L1 Supervisor Group                  | WLM S&P | 32334 | NM L1 Supervisor                 |
#      | 32334 NM L1 Supervisor Group                  | WLM     | 32334 | WLM Global Watchlist Access Role |
#      | 32334 NM L2 FIUAC HO Group                    | WLM S&P | 32334 | NM L2 FIUAC HO                   |
#      | 32334 NM L2 FIUAC HO Group                    | WLM     | 32334 | WLM Global Watchlist Access Role |
#      | 32334 AML Compliance Audit Group              | WLM S&P | 32334 | AML Compliance Audit             |
#      | 32334 AML Compliance Audit Group              | WLM     | 32334 | WLM Global Watchlist Access Role |
#      | 32334 NM QA Team Group                        | WLM S&P | 32334 | NM QA Team                       |
#      | 32334 NM QA Team Group                        | WLM     | 32334 | WLM Global Watchlist Access Role |
#      | 32334 NM Exclusion Approver Group             | WLM S&P | 32334 | NM Exclusion Approver            |
#      | 70020 NM L1 Analyst Maker Group               | WLM S&P | 70020 | NM L1 Analyst Maker              |
#      | 70020 NM L1 Analyst Maker Group               | WLM     | 70020 | WLM Global Watchlist Access Role |
#      | 70020 NM L1 Analyst Checker Group             | WLM S&P | 70020 | NM L1 Analyst Checker            |
#      | 70020 NM L1 Analyst Checker Group             | WLM     | 70020 | WLM Global Watchlist Access Role |
#      | 70020 NM L1 Local Analyst Maker Local Group   | WLM S&P | 70020 | NM L1 Local Analyst Maker        |
#      | 70020 NM L1 Local Analyst Maker Local Group   | WLM     | 70020 | WLM Global Watchlist Access Role |
#      | 70020 NM L1 Local Analyst Checker Local Group | WLM S&P | 70020 | NM L1 Local Analyst Checker      |
#      | 70020 NM L1 Local Analyst Checker Local Group | WLM     | 70020 | WLM Global Watchlist Access Role |
#      | 70020 NM L1 Supervisor Group                  | WLM S&P | 70020 | NM L1 Supervisor                 |
#      | 70020 NM L1 Supervisor Group                  | WLM     | 70020 | WLM Global Watchlist Access Role |
#      | 70020 NM L2 FIUAC HO Group                    | WLM S&P | 70020 | NM L2 FIUAC HO                   |
#      | 70020 NM L2 FIUAC HO Group                    | WLM     | 70020 | WLM Global Watchlist Access Role |
#      | 70020 AML Compliance Audit Group              | WLM S&P | 70020 | AML Compliance Audit             |
#      | 70020 AML Compliance Audit Group              | WLM     | 70020 | WLM Global Watchlist Access Role |
#      | 70020 NM QA Team Group                        | WLM S&P | 70020 | NM QA Team                       |
#      | 70020 NM QA Team Group                        | WLM     | 70020 | WLM Global Watchlist Access Role |
#      | 70020 NM Exclusion Approver Group             | WLM S&P | 70020 | NM Exclusion Approver            |
#      | 08685 NM L1 Analyst Maker Group               | WLM S&P | 08685 | NM L1 Analyst Maker              |
#      | 08685 NM L1 Analyst Maker Group               | WLM     | 08685 | WLM Global Watchlist Access Role |
#      | 08685 NM L1 Analyst Checker Group             | WLM S&P | 08685 | NM L1 Analyst Checker            |
#      | 08685 NM L1 Analyst Checker Group             | WLM     | 08685 | WLM Global Watchlist Access Role |
#      | 08685 NM L1 Local Analyst Maker Local Group   | WLM S&P | 08685 | NM L1 Local Analyst Maker        |
#      | 08685 NM L1 Local Analyst Maker Local Group   | WLM     | 08685 | WLM Global Watchlist Access Role |
#      | 08685 NM L1 Local Analyst Checker Local Group | WLM S&P | 08685 | NM L1 Local Analyst Checker      |
#      | 08685 NM L1 Local Analyst Checker Local Group | WLM     | 08685 | WLM Global Watchlist Access Role |
#      | 08685 NM L1 Supervisor Group                  | WLM S&P | 08685 | NM L1 Supervisor                 |
#      | 08685 NM L1 Supervisor Group                  | WLM     | 08685 | WLM Global Watchlist Access Role |
#      | 08685 NM L3 AML Officer Group                 | WLM S&P | 08685 | NM L3 AML Officer                |
#      | 08685 NM L3 AML Officer Group                 | WLM     | 08685 | WLM Global Watchlist Access Role |
#      | 08685 AML Compliance Audit Group              | WLM S&P | 08685 | AML Compliance Audit             |
#      | 08685 AML Compliance Audit Group              | WLM     | 08685 | WLM Global Watchlist Access Role |
#      | 08685 NM QA Team Group                        | WLM S&P | 08685 | NM QA Team                       |
#      | 08685 NM QA Team Group                        | WLM     | 08685 | WLM Global Watchlist Access Role |
#      | 08685 NM Exclusion Approver Group             | WLM S&P | 08685 | NM Exclusion Approver            |
#      | 09034 NM L1 Analyst Maker Group               | WLM S&P | 09034 | NM L1 Analyst Maker              |
#      | 09034 NM L1 Analyst Maker Group               | WLM     | 09034 | WLM Global Watchlist Access Role |
#      | 09034 NM L1 Analyst Checker Group             | WLM S&P | 09034 | NM L1 Analyst Checker            |
#      | 09034 NM L1 Analyst Checker Group             | WLM     | 09034 | WLM Global Watchlist Access Role |
#      | 09034 NM L1 Local Analyst Maker Local Group   | WLM S&P | 09034 | NM L1 Local Analyst Maker        |
#      | 09034 NM L1 Local Analyst Maker Local Group   | WLM     | 09034 | WLM Global Watchlist Access Role |
#      | 09034 NM L1 Local Analyst Checker Local Group | WLM S&P | 09034 | NM L1 Local Analyst Checker      |
#      | 09034 NM L1 Local Analyst Checker Local Group | WLM     | 09034 | WLM Global Watchlist Access Role |
#      | 09034 NM L1 Supervisor Group                  | WLM S&P | 09034 | NM L1 Supervisor                 |
#      | 09034 NM L1 Supervisor Group                  | WLM     | 09034 | WLM Global Watchlist Access Role |
#      | 09034 NM L3 AML Officer Group                 | WLM S&P | 09034 | NM L3 AML Officer                |
#      | 09034 NM L3 AML Officer Group                 | WLM     | 09034 | WLM Global Watchlist Access Role |
#      | 09034 AML Compliance Audit Group              | WLM S&P | 09034 | AML Compliance Audit             |
#      | 09034 AML Compliance Audit Group              | WLM     | 09034 | WLM Global Watchlist Access Role |
#      | 09034 NM QA Team Group                        | WLM S&P | 09034 | NM QA Team                       |
#      | 09034 NM QA Team Group                        | WLM     | 09034 | WLM Global Watchlist Access Role |
#      | 09034 NM Exclusion Approver Group             | WLM S&P | 09034 | NM Exclusion Approver            |
#      | 00791 NM L1 Analyst Maker Group               | WLM S&P | 00791 | NM L1 Analyst Maker              |
#      | 00791 NM L1 Analyst Maker Group               | WLM     | 00791 | WLM Global Watchlist Access Role |
#      | 00791 NM L1 Analyst Checker Group             | WLM S&P | 00791 | NM L1 Analyst Checker            |
#      | 00791 NM L1 Analyst Checker Group             | WLM     | 00791 | WLM Global Watchlist Access Role |
#      | 00791 NM L1 Local Analyst Maker Local Group   | WLM S&P | 00791 | NM L1 Local Analyst Maker        |
#      | 00791 NM L1 Local Analyst Maker Local Group   | WLM     | 00791 | WLM Global Watchlist Access Role |
#      | 00791 NM L1 Local Analyst Checker Local Group | WLM S&P | 00791 | NM L1 Local Analyst Checker      |
#      | 00791 NM L1 Local Analyst Checker Local Group | WLM     | 00791 | WLM Global Watchlist Access Role |
#      | 00791 NM L1 Supervisor Group                  | WLM S&P | 00791 | NM L1 Supervisor                 |
#      | 00791 NM L1 Supervisor Group                  | WLM     | 00791 | WLM Global Watchlist Access Role |
#      | 00791 NM L3 AML Officer Group                 | WLM S&P | 00791 | NM L3 AML Officer                |
#      | 00791 NM L3 AML Officer Group                 | WLM     | 00791 | WLM Global Watchlist Access Role |
#      | 00791 AML Compliance Audit Group              | WLM S&P | 00791 | AML Compliance Audit             |
#      | 00791 AML Compliance Audit Group              | WLM     | 00791 | WLM Global Watchlist Access Role |
#      | 00791 NM QA Team Group                        | WLM S&P | 00791 | NM QA Team                       |
#      | 00791 NM QA Team Group                        | WLM     | 00791 | WLM Global Watchlist Access Role |
#      | 00791 NM Exclusion Approver Group             | WLM S&P | 00791 | NM Exclusion Approver            |
#      | 00788 NM L1 Analyst Maker Group               | WLM S&P | 00788 | NM L1 Analyst Maker              |
#      | 00788 NM L1 Analyst Maker Group               | WLM     | 00788 | WLM Global Watchlist Access Role |
#      | 00788 NM L1 Analyst Checker Group             | WLM S&P | 00788 | NM L1 Analyst Checker            |
#      | 00788 NM L1 Analyst Checker Group             | WLM     | 00788 | WLM Global Watchlist Access Role |
#      | 00788 NM L1 Local Analyst Maker Local Group   | WLM S&P | 00788 | NM L1 Local Analyst Maker        |
#      | 00788 NM L1 Local Analyst Maker Local Group   | WLM     | 00788 | WLM Global Watchlist Access Role |
#      | 00788 NM L1 Local Analyst Checker Local Group | WLM S&P | 00788 | NM L1 Local Analyst Checker      |
#      | 00788 NM L1 Local Analyst Checker Local Group | WLM     | 00788 | WLM Global Watchlist Access Role |
#      | 00788 NM L1 Supervisor Group                  | WLM S&P | 00788 | NM L1 Supervisor                 |
#      | 00788 NM L1 Supervisor Group                  | WLM     | 00788 | WLM Global Watchlist Access Role |
#      | 00788 NM L2 AML Officer Group                 | WLM S&P | 00788 | NM L2 AML Officer                |
#      | 00788 NM L2 AML Officer Group                 | WLM     | 00788 | WLM Global Watchlist Access Role |
#      | 00788 NM L3 AML Officer Group                 | WLM S&P | 00788 | NM L3 AML Officer                |
#      | 00788 NM L3 AML Officer Group                 | WLM     | 00788 | WLM Global Watchlist Access Role |
#      | 00788 AML Compliance Audit Group              | WLM S&P | 00788 | AML Compliance Audit             |
#      | 00788 AML Compliance Audit Group              | WLM     | 00788 | WLM Global Watchlist Access Role |
#      | 00788 NM QA Team Group                        | WLM S&P | 00788 | NM QA Team                       |
#      | 00788 NM QA Team Group                        | WLM     | 00788 | WLM Global Watchlist Access Role |
#      | 00788 NM Exclusion Approver Group             | WLM S&P | 00788 | NM Exclusion Approver            |
#      | 03706 NM L1 Analyst Maker Group               | WLM S&P | 03706 | NM L1 Analyst Maker              |
#      | 03706 NM L1 Analyst Maker Group               | WLM     | 03706 | WLM Global Watchlist Access Role |
#      | 03706 NM L1 Analyst Checker Group             | WLM S&P | 03706 | NM L1 Analyst Checker            |
#      | 03706 NM L1 Analyst Checker Group             | WLM     | 03706 | WLM Global Watchlist Access Role |
#      | 03706 NM L1 Local Analyst Maker Local Group   | WLM S&P | 03706 | NM L1 Local Analyst Maker        |
#      | 03706 NM L1 Local Analyst Maker Local Group   | WLM     | 03706 | WLM Global Watchlist Access Role |
#      | 03706 NM L1 Local Analyst Checker Local Group | WLM S&P | 03706 | NM L1 Local Analyst Checker      |
#      | 03706 NM L1 Local Analyst Checker Local Group | WLM     | 03706 | WLM Global Watchlist Access Role |
#      | 03706 NM L1 Supervisor Group                  | WLM S&P | 03706 | NM L1 Supervisor                 |
#      | 03706 NM L1 Supervisor Group                  | WLM     | 03706 | WLM Global Watchlist Access Role |
#      | 03706 NM L3 AML Officer Group                 | WLM S&P | 03706 | NM L3 AML Officer                |
#      | 03706 NM L3 AML Officer Group                 | WLM     | 03706 | WLM Global Watchlist Access Role |
#      | 03706 AML Compliance Audit Group              | WLM S&P | 03706 | AML Compliance Audit             |
#      | 03706 AML Compliance Audit Group              | WLM     | 03706 | WLM Global Watchlist Access Role |
#      | 03706 NM QA Team Group                        | WLM S&P | 03706 | NM QA Team                       |
#      | 03706 NM QA Team Group                        | WLM     | 03706 | WLM Global Watchlist Access Role |
#      | 03706 NM Exclusion Approver Group             | WLM S&P | 03706 | NM Exclusion Approver            |
#      | 80013 NM L1 Analyst Maker Group               | WLM S&P | 80013 | NM L1 Analyst Maker              |
#      | 80013 NM L1 Analyst Maker Group               | WLM     | 80013 | WLM Global Watchlist Access Role |
#      | 80013 NM L1 Analyst Checker Group             | WLM S&P | 80013 | NM L1 Analyst Checker            |
#      | 80013 NM L1 Analyst Checker Group             | WLM     | 80013 | WLM Global Watchlist Access Role |
#      | 80013 NM L1 Local Analyst Maker Local Group   | WLM S&P | 80013 | NM L1 Local Analyst Maker        |
#      | 80013 NM L1 Local Analyst Maker Local Group   | WLM     | 80013 | WLM Global Watchlist Access Role |
#      | 80013 NM L1 Local Analyst Checker Local Group | WLM S&P | 80013 | NM L1 Local Analyst Checker      |
#      | 80013 NM L1 Local Analyst Checker Local Group | WLM     | 80013 | WLM Global Watchlist Access Role |
#      | 80013 NM L1 Supervisor Group                  | WLM S&P | 80013 | NM L1 Supervisor                 |
#      | 80013 NM L1 Supervisor Group                  | WLM     | 80013 | WLM Global Watchlist Access Role |
#      | 80013 NM L3 AML Officer Group                 | WLM S&P | 80013 | NM L3 AML Officer                |
#      | 80013 NM L3 AML Officer Group                 | WLM     | 80013 | WLM Global Watchlist Access Role |
#      | 80013 AML Compliance Audit Group              | WLM S&P | 80013 | AML Compliance Audit             |
#      | 80013 AML Compliance Audit Group              | WLM     | 80013 | WLM Global Watchlist Access Role |
#      | 80013 NM QA Team Group                        | WLM S&P | 80013 | NM QA Team                       |
#      | 80013 NM QA Team Group                        | WLM     | 80013 | WLM Global Watchlist Access Role |
#      | 80013 NM Exclusion Approver Group             | WLM S&P | 80013 | NM Exclusion Approver            |
#      | 14336 NM L1 Analyst Maker Group               | WLM S&P | 14336 | NM L1 Analyst Maker              |
#      | 14336 NM L1 Analyst Maker Group               | WLM     | 14336 | WLM Global Watchlist Access Role |
#      | 14336 NM L1 Analyst Checker Group             | WLM S&P | 14336 | NM L1 Analyst Checker            |
#      | 14336 NM L1 Analyst Checker Group             | WLM     | 14336 | WLM Global Watchlist Access Role |
#      | 14336 NM L1 Local Analyst Maker Local Group   | WLM S&P | 14336 | NM L1 Local Analyst Maker        |
#      | 14336 NM L1 Local Analyst Maker Local Group   | WLM     | 14336 | WLM Global Watchlist Access Role |
#      | 14336 NM L1 Local Analyst Checker Local Group | WLM S&P | 14336 | NM L1 Local Analyst Checker      |
#      | 14336 NM L1 Local Analyst Checker Local Group | WLM     | 14336 | WLM Global Watchlist Access Role |
#      | 14336 NM L1 Supervisor Group                  | WLM S&P | 14336 | NM L1 Supervisor                 |
#      | 14336 NM L1 Supervisor Group                  | WLM     | 14336 | WLM Global Watchlist Access Role |
#      | 14336 NM L3 AML Officer Group                 | WLM S&P | 14336 | NM L3 AML Officer                |
#      | 14336 NM L3 AML Officer Group                 | WLM     | 14336 | WLM Global Watchlist Access Role |
#      | 14336 AML Compliance Audit Group              | WLM S&P | 14336 | AML Compliance Audit             |
#      | 14336 AML Compliance Audit Group              | WLM     | 14336 | WLM Global Watchlist Access Role |
#      | 14336 NM QA Team Group                        | WLM S&P | 14336 | NM QA Team                       |
#      | 14336 NM QA Team Group                        | WLM     | 14336 | WLM Global Watchlist Access Role |
#      | 14336 NM Exclusion Approver Group             | WLM S&P | 14336 | NM Exclusion Approver            |
#      | 09035 NM L1 Analyst Maker Group               | WLM S&P | 09035 | NM L1 Analyst Maker              |
#      | 09035 NM L1 Analyst Maker Group               | WLM     | 09035 | WLM Global Watchlist Access Role |
#      | 09035 NM L1 Analyst Checker Group             | WLM S&P | 09035 | NM L1 Analyst Checker            |
#      | 09035 NM L1 Analyst Checker Group             | WLM     | 09035 | WLM Global Watchlist Access Role |
#      | 09035 NM L1 Local Analyst Maker Local Group   | WLM S&P | 09035 | NM L1 Local Analyst Maker        |
#      | 09035 NM L1 Local Analyst Maker Local Group   | WLM     | 09035 | WLM Global Watchlist Access Role |
#      | 09035 NM L1 Local Analyst Checker Local Group | WLM S&P | 09035 | NM L1 Local Analyst Checker      |
#      | 09035 NM L1 Local Analyst Checker Local Group | WLM     | 09035 | WLM Global Watchlist Access Role |
#      | 09035 NM L1 Supervisor Group                  | WLM S&P | 09035 | NM L1 Supervisor                 |
#      | 09035 NM L1 Supervisor Group                  | WLM     | 09035 | WLM Global Watchlist Access Role |
#      | 09035 NM L3 AML Officer Group                 | WLM S&P | 09035 | NM L3 AML Officer                |
#      | 09035 NM L3 AML Officer Group                 | WLM     | 09035 | WLM Global Watchlist Access Role |
#      | 09035 AML Compliance Audit Group              | WLM S&P | 09035 | AML Compliance Audit             |
#      | 09035 AML Compliance Audit Group              | WLM     | 09035 | WLM Global Watchlist Access Role |
#      | 09035 NM QA Team Group                        | WLM S&P | 09035 | NM QA Team                       |
#      | 09035 NM QA Team Group                        | WLM     | 09035 | WLM Global Watchlist Access Role |
#      | 09035 NM Exclusion Approver Group             | WLM S&P | 09035 | NM Exclusion Approver            |
#      | 14334 NM L1 Analyst Maker Group               | WLM S&P | 14334 | NM L1 Analyst Maker              |
#      | 14334 NM L1 Analyst Maker Group               | WLM     | 14334 | WLM Global Watchlist Access Role |
#      | 14334 NM L1 Analyst Checker Group             | WLM S&P | 14334 | NM L1 Analyst Checker            |
#      | 14334 NM L1 Analyst Checker Group             | WLM     | 14334 | WLM Global Watchlist Access Role |
#      | 14334 NM L1 Local Analyst Maker Local Group   | WLM S&P | 14334 | NM L1 Local Analyst Maker        |
#      | 14334 NM L1 Local Analyst Maker Local Group   | WLM     | 14334 | WLM Global Watchlist Access Role |
#      | 14334 NM L1 Local Analyst Checker Local Group | WLM S&P | 14334 | NM L1 Local Analyst Checker      |
#      | 14334 NM L1 Local Analyst Checker Local Group | WLM     | 14334 | WLM Global Watchlist Access Role |
#      | 14334 NM L1 Supervisor Group                  | WLM S&P | 14334 | NM L1 Supervisor                 |
#      | 14334 NM L1 Supervisor Group                  | WLM     | 14334 | WLM Global Watchlist Access Role |
#      | 14334 NM L3 AML Officer Group                 | WLM S&P | 14334 | NM L3 AML Officer                |
#      | 14334 NM L3 AML Officer Group                 | WLM     | 14334 | WLM Global Watchlist Access Role |
#      | 14334 AML Compliance Audit Group              | WLM S&P | 14334 | AML Compliance Audit             |
#      | 14334 AML Compliance Audit Group              | WLM     | 14334 | WLM Global Watchlist Access Role |
#      | 14334 NM QA Team Group                        | WLM S&P | 14334 | NM QA Team                       |
#      | 14334 NM QA Team Group                        | WLM     | 14334 | WLM Global Watchlist Access Role |
#      | 14334 NM Exclusion Approver Group             | WLM S&P | 14334 | NM Exclusion Approver            |
#      | 05913 NM L1 Analyst Maker Group               | WLM S&P | 05913 | NM L1 Analyst Maker              |
#      | 05913 NM L1 Analyst Maker Group               | WLM     | 05913 | WLM Global Watchlist Access Role |
#      | 05913 NM L1 Analyst Checker Group             | WLM S&P | 05913 | NM L1 Analyst Checker            |
#      | 05913 NM L1 Analyst Checker Group             | WLM     | 05913 | WLM Global Watchlist Access Role |
#      | 05913 NM L1 Local Analyst Maker Local Group   | WLM S&P | 05913 | NM L1 Local Analyst Maker        |
#      | 05913 NM L1 Local Analyst Maker Local Group   | WLM     | 05913 | WLM Global Watchlist Access Role |
#      | 05913 NM L1 Local Analyst Checker Local Group | WLM S&P | 05913 | NM L1 Local Analyst Checker      |
#      | 05913 NM L1 Local Analyst Checker Local Group | WLM     | 05913 | WLM Global Watchlist Access Role |
#      | 05913 NM L1 Supervisor Group                  | WLM S&P | 05913 | NM L1 Supervisor                 |
#      | 05913 NM L1 Supervisor Group                  | WLM     | 05913 | WLM Global Watchlist Access Role |
#      | 05913 NM L2 AML Officer Group                 | WLM S&P | 05913 | NM L2 AML Officer                |
#      | 05913 NM L2 AML Officer Group                 | WLM     | 05913 | WLM Global Watchlist Access Role |
#      | 05913 NM L3 AML Officer Group                 | WLM S&P | 05913 | NM L3 AML Officer                |
#      | 05913 NM L3 AML Officer Group                 | WLM     | 05913 | WLM Global Watchlist Access Role |
#      | 05913 AML Compliance Audit Group              | WLM S&P | 05913 | AML Compliance Audit             |
#      | 05913 AML Compliance Audit Group              | WLM     | 05913 | WLM Global Watchlist Access Role |
#      | 05913 NM QA Team Group                        | WLM S&P | 05913 | NM QA Team                       |
#      | 05913 NM QA Team Group                        | WLM     | 05913 | WLM Global Watchlist Access Role |
#      | 05913 NM Exclusion Approver Group             | WLM S&P | 05913 | NM Exclusion Approver            |
#      | 08684 NM L1 Analyst Maker Group               | WLM S&P | 08684 | NM L1 Analyst Maker              |
#      | 08684 NM L1 Analyst Maker Group               | WLM     | 08684 | WLM Global Watchlist Access Role |
#      | 08684 NM L1 Analyst Checker Group             | WLM S&P | 08684 | NM L1 Analyst Checker            |
#      | 08684 NM L1 Analyst Checker Group             | WLM     | 08684 | WLM Global Watchlist Access Role |
#      | 08684 NM L1 Local Analyst Maker Local Group   | WLM S&P | 08684 | NM L1 Local Analyst Maker        |
#      | 08684 NM L1 Local Analyst Maker Local Group   | WLM     | 08684 | WLM Global Watchlist Access Role |
#      | 08684 NM L1 Local Analyst Checker Local Group | WLM S&P | 08684 | NM L1 Local Analyst Checker      |
#      | 08684 NM L1 Local Analyst Checker Local Group | WLM     | 08684 | WLM Global Watchlist Access Role |
#      | 08684 NM L1 Supervisor Group                  | WLM S&P | 08684 | NM L1 Supervisor                 |
#      | 08684 NM L1 Supervisor Group                  | WLM     | 08684 | WLM Global Watchlist Access Role |
#      | 08684 NM L2 AML Officer Group                 | WLM S&P | 08684 | NM L2 AML Officer                |
#      | 08684 NM L2 AML Officer Group                 | WLM     | 08684 | WLM Global Watchlist Access Role |
#      | 08684 NM L3 AML Officer Group                 | WLM S&P | 08684 | NM L3 AML Officer                |
#      | 08684 NM L3 AML Officer Group                 | WLM     | 08684 | WLM Global Watchlist Access Role |
#      | 08684 AML Compliance Audit Group              | WLM S&P | 08684 | AML Compliance Audit             |
#      | 08684 AML Compliance Audit Group              | WLM     | 08684 | WLM Global Watchlist Access Role |
#      | 08684 NM QA Team Group                        | WLM S&P | 08684 | NM QA Team                       |
#      | 08684 NM QA Team Group                        | WLM     | 08684 | WLM Global Watchlist Access Role |
#      | 08684 NM Exclusion Approver Group             | WLM S&P | 08684 | NM Exclusion Approver            |
#      | 08681 NM L1 Analyst Maker Group               | WLM S&P | 08681 | NM L1 Analyst Maker              |
#      | 08681 NM L1 Analyst Maker Group               | WLM     | 08681 | WLM Global Watchlist Access Role |
#      | 08681 NM L1 Analyst Checker Group             | WLM S&P | 08681 | NM L1 Analyst Checker            |
#      | 08681 NM L1 Analyst Checker Group             | WLM     | 08681 | WLM Global Watchlist Access Role |
#      | 08681 NM L1 Local Analyst Maker Local Group   | WLM S&P | 08681 | NM L1 Local Analyst Maker        |
#      | 08681 NM L1 Local Analyst Maker Local Group   | WLM     | 08681 | WLM Global Watchlist Access Role |
#      | 08681 NM L1 Local Analyst Checker Local Group | WLM S&P | 08681 | NM L1 Local Analyst Checker      |
#      | 08681 NM L1 Local Analyst Checker Local Group | WLM     | 08681 | WLM Global Watchlist Access Role |
#      | 08681 NM L1 Supervisor Group                  | WLM S&P | 08681 | NM L1 Supervisor                 |
#      | 08681 NM L1 Supervisor Group                  | WLM     | 08681 | WLM Global Watchlist Access Role |
#      | 08681 NM L2 AML Officer Group                 | WLM S&P | 08681 | NM L2 AML Officer                |
#      | 08681 NM L2 AML Officer Group                 | WLM     | 08681 | WLM Global Watchlist Access Role |
#      | 08681 NM L3 AML Officer Group                 | WLM S&P | 08681 | NM L3 AML Officer                |
#      | 08681 NM L3 AML Officer Group                 | WLM     | 08681 | WLM Global Watchlist Access Role |
#      | 08681 AML Compliance Audit Group              | WLM S&P | 08681 | AML Compliance Audit             |
#      | 08681 AML Compliance Audit Group              | WLM     | 08681 | WLM Global Watchlist Access Role |
#      | 08681 NM QA Team Group                        | WLM S&P | 08681 | NM QA Team                       |
#      | 08681 NM QA Team Group                        | WLM     | 08681 | WLM Global Watchlist Access Role |
#      | 08681 NM Exclusion Approver Group             | WLM S&P | 08681 | NM Exclusion Approver            |
#      | 21644 NM L1 Analyst Maker Group               | WLM S&P | 21644 | NM L1 Analyst Maker              |
#      | 21644 NM L1 Analyst Maker Group               | WLM     | 21644 | WLM Global Watchlist Access Role |
#      | 21644 NM L1 Analyst Checker Group             | WLM S&P | 21644 | NM L1 Analyst Checker            |
#      | 21644 NM L1 Analyst Checker Group             | WLM     | 21644 | WLM Global Watchlist Access Role |
#      | 21644 NM L1 Local Analyst Maker Local Group   | WLM S&P | 21644 | NM L1 Local Analyst Maker        |
#      | 21644 NM L1 Local Analyst Maker Local Group   | WLM     | 21644 | WLM Global Watchlist Access Role |
#      | 21644 NM L1 Local Analyst Checker Local Group | WLM S&P | 21644 | NM L1 Local Analyst Checker      |
#      | 21644 NM L1 Local Analyst Checker Local Group | WLM     | 21644 | WLM Global Watchlist Access Role |
#      | 21644 NM L1 Supervisor Group                  | WLM S&P | 21644 | NM L1 Supervisor                 |
#      | 21644 NM L1 Supervisor Group                  | WLM     | 21644 | WLM Global Watchlist Access Role |
#      | 21644 NM L2 AML Officer Group                 | WLM S&P | 21644 | NM L2 AML Officer                |
#      | 21644 NM L2 AML Officer Group                 | WLM     | 21644 | WLM Global Watchlist Access Role |
#      | 21644 NM L3 AML Officer Group                 | WLM S&P | 21644 | NM L3 AML Officer                |
#      | 21644 NM L3 AML Officer Group                 | WLM     | 21644 | WLM Global Watchlist Access Role |
#      | 21644 AML Compliance Audit Group              | WLM S&P | 21644 | AML Compliance Audit             |
#      | 21644 AML Compliance Audit Group              | WLM     | 21644 | WLM Global Watchlist Access Role |
#      | 21644 NM QA Team Group                        | WLM S&P | 21644 | NM QA Team                       |
#      | 21644 NM QA Team Group                        | WLM     | 21644 | WLM Global Watchlist Access Role |
#      | 21644 NM Exclusion Approver Group             | WLM S&P | 21644 | NM Exclusion Approver            |
#      | 08683 NM L1 Analyst Maker Group               | WLM S&P | 08683 | NM L1 Analyst Maker              |
#      | 08683 NM L1 Analyst Maker Group               | WLM     | 08683 | WLM Global Watchlist Access Role |
#      | 08683 NM L1 Analyst Checker Group             | WLM S&P | 08683 | NM L1 Analyst Checker            |
#      | 08683 NM L1 Analyst Checker Group             | WLM     | 08683 | WLM Global Watchlist Access Role |
#      | 08683 NM L1 Local Analyst Maker Local Group   | WLM S&P | 08683 | NM L1 Local Analyst Maker        |
#      | 08683 NM L1 Local Analyst Maker Local Group   | WLM     | 08683 | WLM Global Watchlist Access Role |
#      | 08683 NM L1 Local Analyst Checker Local Group | WLM S&P | 08683 | NM L1 Local Analyst Checker      |
#      | 08683 NM L1 Local Analyst Checker Local Group | WLM     | 08683 | WLM Global Watchlist Access Role |
#      | 08683 NM L1 Supervisor Group                  | WLM S&P | 08683 | NM L1 Supervisor                 |
#      | 08683 NM L1 Supervisor Group                  | WLM     | 08683 | WLM Global Watchlist Access Role |
#      | 08683 NM L2 AML Officer Group                 | WLM S&P | 08683 | NM L2 AML Officer                |
#      | 08683 NM L2 AML Officer Group                 | WLM     | 08683 | WLM Global Watchlist Access Role |
#      | 08683 NM L3 AML Officer Group                 | WLM S&P | 08683 | NM L3 AML Officer                |
#      | 08683 NM L3 AML Officer Group                 | WLM     | 08683 | WLM Global Watchlist Access Role |
#      | 08683 AML Compliance Audit Group              | WLM S&P | 08683 | AML Compliance Audit             |
#      | 08683 AML Compliance Audit Group              | WLM     | 08683 | WLM Global Watchlist Access Role |
#      | 08683 NM QA Team Group                        | WLM S&P | 08683 | NM QA Team                       |
#      | 08683 NM QA Team Group                        | WLM     | 08683 | WLM Global Watchlist Access Role |
#      | 08683 NM Exclusion Approver Group             | WLM S&P | 08683 | NM Exclusion Approver            |
#      | 36865 NM L1 Analyst Maker Group               | WLM S&P | 36865 | NM L1 Analyst Maker              |
#      | 36865 NM L1 Analyst Maker Group               | WLM     | 36865 | WLM Global Watchlist Access Role |
#      | 36865 NM L1 Analyst Checker Group             | WLM S&P | 36865 | NM L1 Analyst Checker            |
#      | 36865 NM L1 Analyst Checker Group             | WLM     | 36865 | WLM Global Watchlist Access Role |
#      | 36865 NM L1 Local Analyst Maker Local Group   | WLM S&P | 36865 | NM L1 Local Analyst Maker        |
#      | 36865 NM L1 Local Analyst Maker Local Group   | WLM     | 36865 | WLM Global Watchlist Access Role |
#      | 36865 NM L1 Local Analyst Checker Local Group | WLM S&P | 36865 | NM L1 Local Analyst Checker      |
#      | 36865 NM L1 Local Analyst Checker Local Group | WLM     | 36865 | WLM Global Watchlist Access Role |
#      | 36865 NM L1 Supervisor Group                  | WLM S&P | 36865 | NM L1 Supervisor                 |
#      | 36865 NM L1 Supervisor Group                  | WLM     | 36865 | WLM Global Watchlist Access Role |
#      | 36865 NM L3 AML Officer Group                 | WLM S&P | 36865 | NM L3 AML Officer                |
#      | 36865 NM L3 AML Officer Group                 | WLM     | 36865 | WLM Global Watchlist Access Role |
#      | 36865 AML Compliance Audit Group              | WLM S&P | 36865 | AML Compliance Audit             |
#      | 36865 AML Compliance Audit Group              | WLM     | 36865 | WLM Global Watchlist Access Role |
#      | 36865 NM QA Team Group                        | WLM S&P | 36865 | NM QA Team                       |
#      | 36865 NM QA Team Group                        | WLM     | 36865 | WLM Global Watchlist Access Role |
#      | 36865 NM Exclusion Approver Group             | WLM S&P | 36865 | NM Exclusion Approver            |
#      | 80094 NM L1 Analyst Maker Group               | WLM S&P | 80094 | NM L1 Analyst Maker              |
#      | 80094 NM L1 Analyst Maker Group               | WLM     | 80094 | WLM Global Watchlist Access Role |
#      | 80094 NM L1 Analyst Checker Group             | WLM S&P | 80094 | NM L1 Analyst Checker            |
#      | 80094 NM L1 Analyst Checker Group             | WLM     | 80094 | WLM Global Watchlist Access Role |
#      | 80094 NM L1 Local Analyst Maker Local Group   | WLM S&P | 80094 | NM L1 Local Analyst Maker        |
#      | 80094 NM L1 Local Analyst Maker Local Group   | WLM     | 80094 | WLM Global Watchlist Access Role |
#      | 80094 NM L1 Local Analyst Checker Local Group | WLM S&P | 80094 | NM L1 Local Analyst Checker      |
#      | 80094 NM L1 Local Analyst Checker Local Group | WLM     | 80094 | WLM Global Watchlist Access Role |
#      | 80094 NM L1 Supervisor Group                  | WLM S&P | 80094 | NM L1 Supervisor                 |
#      | 80094 NM L1 Supervisor Group                  | WLM     | 80094 | WLM Global Watchlist Access Role |
#      | 80094 NM L3 AML Officer Group                 | WLM S&P | 80094 | NM L3 AML Officer                |
#      | 80094 NM L3 AML Officer Group                 | WLM     | 80094 | WLM Global Watchlist Access Role |
#      | 80094 AML Compliance Audit Group              | WLM S&P | 80094 | AML Compliance Audit             |
#      | 80094 AML Compliance Audit Group              | WLM     | 80094 | WLM Global Watchlist Access Role |
#      | 80094 NM QA Team Group                        | WLM S&P | 80094 | NM QA Team                       |
#      | 80094 NM QA Team Group                        | WLM     | 80094 | WLM Global Watchlist Access Role |
#      | 80094 NM Exclusion Approver Group             | WLM S&P | 80094 | NM Exclusion Approver            |
#      | 00038 NM L1 Analyst Maker Group               | WLM S&P | 00038 | NM L1 Analyst Maker              |
#      | 00038 NM L1 Analyst Maker Group               | WLM     | 00038 | WLM Global Watchlist Access Role |
#      | 00038 NM L1 Analyst Checker Group             | WLM S&P | 00038 | NM L1 Analyst Checker            |
#      | 00038 NM L1 Analyst Checker Group             | WLM     | 00038 | WLM Global Watchlist Access Role |
#      | 00038 NM L1 Local Analyst Maker Local Group   | WLM S&P | 00038 | NM L1 Local Analyst Maker        |
#      | 00038 NM L1 Local Analyst Maker Local Group   | WLM     | 00038 | WLM Global Watchlist Access Role |
#      | 00038 NM L1 Local Analyst Checker Local Group | WLM S&P | 00038 | NM L1 Local Analyst Checker      |
#      | 00038 NM L1 Local Analyst Checker Local Group | WLM     | 00038 | WLM Global Watchlist Access Role |
#      | 00038 NM L1 Supervisor Group                  | WLM S&P | 00038 | NM L1 Supervisor                 |
#      | 00038 NM L1 Supervisor Group                  | WLM     | 00038 | WLM Global Watchlist Access Role |
#      | 00038 AML Compliance Audit Group              | WLM S&P | 00038 | AML Compliance Audit             |
#      | 00038 AML Compliance Audit Group              | WLM     | 00038 | WLM Global Watchlist Access Role |
#      | 00038 NM QA Team Group                        | WLM S&P | 00038 | NM QA Team                       |
#      | 00038 NM QA Team Group                        | WLM     | 00038 | WLM Global Watchlist Access Role |
#      | 00038 NM Exclusion Approver Group             | WLM S&P | 00038 | NM Exclusion Approver            |
#      | 80030 NM L1 Analyst Maker Group               | WLM S&P | 80030 | NM L1 Analyst Maker              |
#      | 80030 NM L1 Analyst Maker Group               | WLM     | 80030 | WLM Global Watchlist Access Role |
#      | 80030 NM L1 Analyst Checker Group             | WLM S&P | 80030 | NM L1 Analyst Checker            |
#      | 80030 NM L1 Analyst Checker Group             | WLM     | 80030 | WLM Global Watchlist Access Role |
#      | 80030 NM L1 Local Analyst Maker Local Group   | WLM S&P | 80030 | NM L1 Local Analyst Maker        |
#      | 80030 NM L1 Local Analyst Maker Local Group   | WLM     | 80030 | WLM Global Watchlist Access Role |
#      | 80030 NM L1 Local Analyst Checker Local Group | WLM S&P | 80030 | NM L1 Local Analyst Checker      |
#      | 80030 NM L1 Local Analyst Checker Local Group | WLM     | 80030 | WLM Global Watchlist Access Role |
#      | 80030 NM L1 Supervisor Group                  | WLM S&P | 80030 | NM L1 Supervisor                 |
#      | 80030 NM L1 Supervisor Group                  | WLM     | 80030 | WLM Global Watchlist Access Role |
#      | 80030 AML Compliance Audit Group              | WLM S&P | 80030 | AML Compliance Audit             |
#      | 80030 AML Compliance Audit Group              | WLM     | 80030 | WLM Global Watchlist Access Role |
#      | 80030 NM QA Team Group                        | WLM S&P | 80030 | NM QA Team                       |
#      | 80030 NM QA Team Group                        | WLM     | 80030 | WLM Global Watchlist Access Role |
#      | 80030 NM Exclusion Approver Group             | WLM S&P | 80030 | NM Exclusion Approver            |
#      | 80031 NM L1 Analyst Maker Group               | WLM S&P | 80031 | NM L1 Analyst Maker              |
#      | 80031 NM L1 Analyst Maker Group               | WLM     | 80031 | WLM Global Watchlist Access Role |
#      | 80031 NM L1 Analyst Checker Group             | WLM S&P | 80031 | NM L1 Analyst Checker            |
#      | 80031 NM L1 Analyst Checker Group             | WLM     | 80031 | WLM Global Watchlist Access Role |
#      | 80031 NM L1 Local Analyst Maker Local Group   | WLM S&P | 80031 | NM L1 Local Analyst Maker        |
#      | 80031 NM L1 Local Analyst Maker Local Group   | WLM     | 80031 | WLM Global Watchlist Access Role |
#      | 80031 NM L1 Local Analyst Checker Local Group | WLM S&P | 80031 | NM L1 Local Analyst Checker      |
#      | 80031 NM L1 Local Analyst Checker Local Group | WLM     | 80031 | WLM Global Watchlist Access Role |
#      | 80031 NM L1 Supervisor Group                  | WLM S&P | 80031 | NM L1 Supervisor                 |
#      | 80031 NM L1 Supervisor Group                  | WLM     | 80031 | WLM Global Watchlist Access Role |
#      | 80031 AML Compliance Audit Group              | WLM S&P | 80031 | AML Compliance Audit             |
#      | 80031 AML Compliance Audit Group              | WLM     | 80031 | WLM Global Watchlist Access Role |
#      | 80031 NM QA Team Group                        | WLM S&P | 80031 | NM QA Team                       |
#      | 80031 NM QA Team Group                        | WLM     | 80031 | WLM Global Watchlist Access Role |
#      | 80031 NM Exclusion Approver Group             | WLM S&P | 80031 | NM Exclusion Approver            |
#      | 80023 NM L1 Analyst Maker Group               | WLM S&P | 80023 | NM L1 Analyst Maker              |
#      | 80023 NM L1 Analyst Maker Group               | WLM     | 80023 | WLM Global Watchlist Access Role |
#      | 80023 NM L1 Analyst Checker Group             | WLM S&P | 80023 | NM L1 Analyst Checker            |
#      | 80023 NM L1 Analyst Checker Group             | WLM     | 80023 | WLM Global Watchlist Access Role |
#      | 80023 NM L1 Local Analyst Maker Local Group   | WLM S&P | 80023 | NM L1 Local Analyst Maker        |
#      | 80023 NM L1 Local Analyst Maker Local Group   | WLM     | 80023 | WLM Global Watchlist Access Role |
#      | 80023 NM L1 Local Analyst Checker Local Group | WLM S&P | 80023 | NM L1 Local Analyst Checker      |
#      | 80023 NM L1 Local Analyst Checker Local Group | WLM     | 80023 | WLM Global Watchlist Access Role |
#      | 80023 NM L1 Supervisor Group                  | WLM S&P | 80023 | NM L1 Supervisor                 |
#      | 80023 NM L1 Supervisor Group                  | WLM     | 80023 | WLM Global Watchlist Access Role |
#      | 80023 AML Compliance Audit Group              | WLM S&P | 80023 | AML Compliance Audit             |
#      | 80023 AML Compliance Audit Group              | WLM     | 80023 | WLM Global Watchlist Access Role |
#      | 80023 NM QA Team Group                        | WLM S&P | 80023 | NM QA Team                       |
#      | 80023 NM QA Team Group                        | WLM     | 80023 | WLM Global Watchlist Access Role |
#      | 80023 NM Exclusion Approver Group             | WLM S&P | 80023 | NM Exclusion Approver            |
#      | 80007 NM L1 Analyst Maker Group               | WLM S&P | 80007 | NM L1 Analyst Maker              |
#      | 80007 NM L1 Analyst Maker Group               | WLM     | 80007 | WLM Global Watchlist Access Role |
#      | 80007 NM L1 Analyst Checker Group             | WLM S&P | 80007 | NM L1 Analyst Checker            |
#      | 80007 NM L1 Analyst Checker Group             | WLM     | 80007 | WLM Global Watchlist Access Role |
#      | 80007 NM L1 Local Analyst Maker Local Group   | WLM S&P | 80007 | NM L1 Local Analyst Maker        |
#      | 80007 NM L1 Local Analyst Maker Local Group   | WLM     | 80007 | WLM Global Watchlist Access Role |
#      | 80007 NM L1 Local Analyst Checker Local Group | WLM S&P | 80007 | NM L1 Local Analyst Checker      |
#      | 80007 NM L1 Local Analyst Checker Local Group | WLM     | 80007 | WLM Global Watchlist Access Role |
#      | 80007 NM L1 Supervisor Group                  | WLM S&P | 80007 | NM L1 Supervisor                 |
#      | 80007 NM L1 Supervisor Group                  | WLM     | 80007 | WLM Global Watchlist Access Role |
#      | 80007 AML Compliance Audit Group              | WLM S&P | 80007 | AML Compliance Audit             |
#      | 80007 AML Compliance Audit Group              | WLM     | 80007 | WLM Global Watchlist Access Role |
#      | 80007 NM QA Team Group                        | WLM S&P | 80007 | NM QA Team                       |
#      | 80007 NM QA Team Group                        | WLM     | 80007 | WLM Global Watchlist Access Role |
#      | 80007 NM Exclusion Approver Group             | WLM S&P | 80007 | NM Exclusion Approver            |
#      | 80026 NM L1 Analyst Maker Group               | WLM S&P | 80026 | NM L1 Analyst Maker              |
#      | 80026 NM L1 Analyst Maker Group               | WLM     | 80026 | WLM Global Watchlist Access Role |
#      | 80026 NM L1 Analyst Checker Group             | WLM S&P | 80026 | NM L1 Analyst Checker            |
#      | 80026 NM L1 Analyst Checker Group             | WLM     | 80026 | WLM Global Watchlist Access Role |
#      | 80026 NM L1 Local Analyst Maker Local Group   | WLM S&P | 80026 | NM L1 Local Analyst Maker        |
#      | 80026 NM L1 Local Analyst Maker Local Group   | WLM     | 80026 | WLM Global Watchlist Access Role |
#      | 80026 NM L1 Local Analyst Checker Local Group | WLM S&P | 80026 | NM L1 Local Analyst Checker      |
#      | 80026 NM L1 Local Analyst Checker Local Group | WLM     | 80026 | WLM Global Watchlist Access Role |
#      | 80026 NM L1 Supervisor Group                  | WLM S&P | 80026 | NM L1 Supervisor                 |
#      | 80026 NM L1 Supervisor Group                  | WLM     | 80026 | WLM Global Watchlist Access Role |
#      | 80026 AML Compliance Audit Group              | WLM S&P | 80026 | AML Compliance Audit             |
#      | 80026 AML Compliance Audit Group              | WLM     | 80026 | WLM Global Watchlist Access Role |
#      | 80026 NM QA Team Group                        | WLM S&P | 80026 | NM QA Team                       |
#      | 80026 NM QA Team Group                        | WLM     | 80026 | WLM Global Watchlist Access Role |
#      | 80026 NM Exclusion Approver Group             | WLM S&P | 80026 | NM Exclusion Approver            |
#      | 00037 NM L1 Analyst Maker Group               | WLM S&P | 00037 | NM L1 Analyst Maker              |
#      | 00037 NM L1 Analyst Maker Group               | WLM     | 00037 | WLM Global Watchlist Access Role |
#      | 00037 NM L1 Analyst Checker Group             | WLM S&P | 00037 | NM L1 Analyst Checker            |
#      | 00037 NM L1 Analyst Checker Group             | WLM     | 00037 | WLM Global Watchlist Access Role |
#      | 00037 NM L1 Local Analyst Maker Local Group   | WLM S&P | 00037 | NM L1 Local Analyst Maker        |
#      | 00037 NM L1 Local Analyst Maker Local Group   | WLM     | 00037 | WLM Global Watchlist Access Role |
#      | 00037 NM L1 Local Analyst Checker Local Group | WLM S&P | 00037 | NM L1 Local Analyst Checker      |
#      | 00037 NM L1 Local Analyst Checker Local Group | WLM     | 00037 | WLM Global Watchlist Access Role |
#      | 00037 NM L1 Supervisor Group                  | WLM S&P | 00037 | NM L1 Supervisor                 |
#      | 00037 NM L1 Supervisor Group                  | WLM     | 00037 | WLM Global Watchlist Access Role |
#      | 00037 AML Compliance Audit Group              | WLM S&P | 00037 | AML Compliance Audit             |
#      | 00037 AML Compliance Audit Group              | WLM     | 00037 | WLM Global Watchlist Access Role |
#      | 00037 NM QA Team Group                        | WLM S&P | 00037 | NM QA Team                       |
#      | 00037 NM QA Team Group                        | WLM     | 00037 | WLM Global Watchlist Access Role |
#      | 00037 NM Exclusion Approver Group             | WLM S&P | 00037 | NM Exclusion Approver            |
#      | 80032 NM L1 Analyst Maker Group               | WLM S&P | 80032 | NM L1 Analyst Maker              |
#      | 80032 NM L1 Analyst Maker Group               | WLM     | 80032 | WLM Global Watchlist Access Role |
#      | 80032 NM L1 Analyst Checker Group             | WLM S&P | 80032 | NM L1 Analyst Checker            |
#      | 80032 NM L1 Analyst Checker Group             | WLM     | 80032 | WLM Global Watchlist Access Role |
#      | 80032 NM L1 Local Analyst Maker Local Group   | WLM S&P | 80032 | NM L1 Local Analyst Maker        |
#      | 80032 NM L1 Local Analyst Maker Local Group   | WLM     | 80032 | WLM Global Watchlist Access Role |
#      | 80032 NM L1 Local Analyst Checker Local Group | WLM S&P | 80032 | NM L1 Local Analyst Checker      |
#      | 80032 NM L1 Local Analyst Checker Local Group | WLM     | 80032 | WLM Global Watchlist Access Role |
#      | 80032 NM L1 Supervisor Group                  | WLM S&P | 80032 | NM L1 Supervisor                 |
#      | 80032 NM L1 Supervisor Group                  | WLM     | 80032 | WLM Global Watchlist Access Role |
#      | 80032 AML Compliance Audit Group              | WLM S&P | 80032 | AML Compliance Audit             |
#      | 80032 AML Compliance Audit Group              | WLM     | 80032 | WLM Global Watchlist Access Role |
#      | 80032 NM QA Team Group                        | WLM S&P | 80032 | NM QA Team                       |
#      | 80032 NM QA Team Group                        | WLM     | 80032 | WLM Global Watchlist Access Role |
#      | 80032 NM Exclusion Approver Group             | WLM S&P | 80032 | NM Exclusion Approver            |
#      | 80061 NM L1 Analyst Maker Group               | WLM S&P | 80061 | NM L1 Analyst Maker              |
#      | 80061 NM L1 Analyst Maker Group               | WLM     | 80061 | WLM Global Watchlist Access Role |
#      | 80061 NM L1 Analyst Checker Group             | WLM S&P | 80061 | NM L1 Analyst Checker            |
#      | 80061 NM L1 Analyst Checker Group             | WLM     | 80061 | WLM Global Watchlist Access Role |
#      | 80061 NM L1 Local Analyst Maker Local Group   | WLM S&P | 80061 | NM L1 Local Analyst Maker        |
#      | 80061 NM L1 Local Analyst Maker Local Group   | WLM     | 80061 | WLM Global Watchlist Access Role |
#      | 80061 NM L1 Local Analyst Checker Local Group | WLM S&P | 80061 | NM L1 Local Analyst Checker      |
#      | 80061 NM L1 Local Analyst Checker Local Group | WLM     | 80061 | WLM Global Watchlist Access Role |
#      | 80061 NM L1 Supervisor Group                  | WLM S&P | 80061 | NM L1 Supervisor                 |
#      | 80061 NM L1 Supervisor Group                  | WLM     | 80061 | WLM Global Watchlist Access Role |
#      | 80061 AML Compliance Audit Group              | WLM S&P | 80061 | AML Compliance Audit             |
#      | 80061 AML Compliance Audit Group              | WLM     | 80061 | WLM Global Watchlist Access Role |
#      | 80061 NM QA Team Group                        | WLM S&P | 80061 | NM QA Team                       |
#      | 80061 NM QA Team Group                        | WLM     | 80061 | WLM Global Watchlist Access Role |
#      | 80061 NM Exclusion Approver Group             | WLM S&P | 80061 | NM Exclusion Approver            |
#      | 00035 NM L1 Analyst Maker Group               | WLM S&P | 00035 | NM L1 Analyst Maker              |
#      | 00035 NM L1 Analyst Maker Group               | WLM     | 00035 | WLM Global Watchlist Access Role |
#      | 00035 NM L1 Analyst Checker Group             | WLM S&P | 00035 | NM L1 Analyst Checker            |
#      | 00035 NM L1 Analyst Checker Group             | WLM     | 00035 | WLM Global Watchlist Access Role |
#      | 00035 NM L1 Local Analyst Maker Local Group   | WLM S&P | 00035 | NM L1 Local Analyst Maker        |
#      | 00035 NM L1 Local Analyst Maker Local Group   | WLM     | 00035 | WLM Global Watchlist Access Role |
#      | 00035 NM L1 Local Analyst Checker Local Group | WLM S&P | 00035 | NM L1 Local Analyst Checker      |
#      | 00035 NM L1 Local Analyst Checker Local Group | WLM     | 00035 | WLM Global Watchlist Access Role |
#      | 00035 NM L1 Supervisor Group                  | WLM S&P | 00035 | NM L1 Supervisor                 |
#      | 00035 NM L1 Supervisor Group                  | WLM     | 00035 | WLM Global Watchlist Access Role |
#      | 00035 AML Compliance Audit Group              | WLM S&P | 00035 | AML Compliance Audit             |
#      | 00035 AML Compliance Audit Group              | WLM     | 00035 | WLM Global Watchlist Access Role |
#      | 00035 NM QA Team Group                        | WLM S&P | 00035 | NM QA Team                       |
#      | 00035 NM QA Team Group                        | WLM     | 00035 | WLM Global Watchlist Access Role |
#      | 00035 NM Exclusion Approver Group             | WLM S&P | 00035 | NM Exclusion Approver            |
#      | NM Exclusion Approver Group                   | WLM S&P | Group | NM Exclusion Approver            |
#      | NM Governance 2 Group                         | WLM S&P | Group | NM Governance 2                  |
#      | NM Governance 2 Group                         | WLM     | Group | WLM Global Watchlist Access Role |
#      | AML Compliance Audit Group                    | WLM S&P | Group | AML Compliance Audit             |
#      | AML Compliance Audit Group                    | WLM     | Group | WLM Global Watchlist Access Role |

  Scenario: I check the groups configuration for chapter 5.2 BP specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 03069 NM L1 Analyst Maker Group               | WLM S&P | 00035 | NM L1 Analyst Maker              |