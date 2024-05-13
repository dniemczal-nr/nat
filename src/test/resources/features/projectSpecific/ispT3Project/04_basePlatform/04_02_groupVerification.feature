#mvn clean verify -Dcucumber.filter.tags=@T3_04_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@T3_04_02

Feature: 04 Base platform - 02 - Groups configuration

  Scenario: I check the groups configuration for 0306900000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306900000 TF L1 Analyst Maker Group               | WLM TF    | 0306900000 | TF L1 Analyst Maker              |
      | 0306900000 TF L1 Analyst Maker Group               | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 TF L1 Analyst Checker Group             | WLM TF    | 0306900000 | TF L1 Analyst Checker            |
      | 0306900000 TF L1 Analyst Checker Group             | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 TF L1 Supervisor Group                  | WLM TF    | 0306900000 | TF L1 Supervisor                 |
      | 0306900000 TF L1 Supervisor Group                  | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 TF L2 FIUAC HO Maker Group              | WLM TF    | 0306900000 | TF L2 FIUAC HO Maker             |
      | 0306900000 TF L2 FIUAC HO Maker Group              | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 TF L2 FIUAC HO Checker Group            | WLM TF    | 0306900000 | TF L2 FIUAC HO Checker           |
      | 0306900000 TF L2 FIUAC HO Checker Group            | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 TF Compliance Audit Group               | WLM TF    | 0306900000 | TF Compliance Audit              |
      | 0306900000 TF Compliance Audit Group               | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 TF QA Team                              | WLM TF    | 0306900000 | TF QA Team                       |
      | 0306900000 TF QA Team                              | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 TF Competence Center Manager            | WLM TF    | 0306900000 | TF Competence Center Manager     |
      | 0306900000 NM L1 Analyst Maker Group               | WLM S & P | 0306900000 | NM L1 Analyst Maker              |
      | 0306900000 NM L1 Analyst Maker Group               | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 NM L1 Analyst Checker Group             | WLM S & P | 0306900000 | NM L1 Analyst Checker            |
      | 0306900000 NM L1 Analyst Checker Group             | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 NM L1 Local Analyst Maker Local Group   | WLM S & P | 0306900000 | NM L1 Local Analyst Maker        |
      | 0306900000 NM L1 Local Analyst Maker Local Group   | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 NM L1 Local Analyst Checker Local Group | WLM S & P | 0306900000 | NM L1 Local Analyst Checker      |
      | 0306900000 NM L1 Local Analyst Checker Local Group | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 NM L1 Supervisor Group                  | WLM S & P | 0306900000 | NM L1 Supervisor                 |
      | 0306900000 NM L1 Supervisor Group                  | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 NM L2 FIUAC HO Group                    | WLM S & P | 0306900000 | NM L2 FIUAC HO                   |
      | 0306900000 NM L2 FIUAC HO Group                    | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 AML Compliance Audit Group              | WLM S & P | 0306900000 | AML Compliance Audit             |
      | 0306900000 AML Compliance Audit Group              | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 NM QA Team Group                        | WLM S & P | 0306900000 | NM QA Team                       |
      | 0306900000 NM QA Team Group                        | WLM       | 0306900000 | WLM Global Watchlist Access Role |
      | 0306900000 NM Exclusion Approver Group             | WLM S & P | 0306900000 | NM Exclusion Approver            |


  Scenario: I check the groups configuration for 0329600000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0329600000 TF L1 Analyst Maker Group               | WLM TF    | 0329600000 | TF L1 Analyst Maker              |
      | 0329600000 TF L1 Analyst Maker Group               | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 TF L1 Analyst Checker Group             | WLM TF    | 0329600000 | TF L1 Analyst Checker            |
      | 0329600000 TF L1 Analyst Checker Group             | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 TF L1 Supervisor Group                  | WLM TF    | 0329600000 | TF L1 Supervisor                 |
      | 0329600000 TF L1 Supervisor Group                  | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 TF L2 FIUAC HO Maker Group              | WLM TF    | 0329600000 | TF L2 FIUAC HO Maker             |
      | 0329600000 TF L2 FIUAC HO Maker Group              | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 TF L2 FIUAC HO Checker Group            | WLM TF    | 0329600000 | TF L2 FIUAC HO Checker           |
      | 0329600000 TF L2 FIUAC HO Checker Group            | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 TF Compliance Audit Group               | WLM TF    | 0329600000 | TF Compliance Audit              |
      | 0329600000 TF Compliance Audit Group               | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 TF QA Team                              | WLM TF    | 0329600000 | TF QA Team                       |
      | 0329600000 TF QA Team                              | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 TF Competence Center Manager            | WLM TF    | 0329600000 | TF Competence Center Manager     |
      | 0329600000 NM L1 Analyst Maker Group               | WLM S & P | 0329600000 | NM L1 Analyst Maker              |
      | 0329600000 NM L1 Analyst Maker Group               | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 NM L1 Analyst Checker Group             | WLM S & P | 0329600000 | NM L1 Analyst Checker            |
      | 0329600000 NM L1 Analyst Checker Group             | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 NM L1 Local Analyst Maker Local Group   | WLM S & P | 0329600000 | NM L1 Local Analyst Maker        |
      | 0329600000 NM L1 Local Analyst Maker Local Group   | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 NM L1 Local Analyst Checker Local Group | WLM S & P | 0329600000 | NM L1 Local Analyst Checker      |
      | 0329600000 NM L1 Local Analyst Checker Local Group | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 NM L1 Supervisor Group                  | WLM S & P | 0329600000 | NM L1 Supervisor                 |
      | 0329600000 NM L1 Supervisor Group                  | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 NM L2 FIUAC HO Group                    | WLM S & P | 0329600000 | NM L2 FIUAC HO                   |
      | 0329600000 NM L2 FIUAC HO Group                    | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 AML Compliance Audit Group              | WLM S & P | 0329600000 | AML Compliance Audit             |
      | 0329600000 AML Compliance Audit Group              | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 NM QA Team Group                        | WLM S & P | 0329600000 | NM QA Team                       |
      | 0329600000 NM QA Team Group                        | WLM       | 0329600000 | WLM Global Watchlist Access Role |
      | 0329600000 NM Exclusion Approver Group             | WLM S & P | 0329600000 | NM Exclusion Approver            |


  Scenario: I check the groups configuration for 0323900000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0323900000 TF L1 Analyst Maker Group               | WLM TF    | 0323900000 | TF L1 Analyst Maker              |
      | 0323900000 TF L1 Analyst Maker Group               | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 TF L1 Analyst Checker Group             | WLM TF    | 0323900000 | TF L1 Analyst Checker            |
      | 0323900000 TF L1 Analyst Checker Group             | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 TF L1 Supervisor Group                  | WLM TF    | 0323900000 | TF L1 Supervisor                 |
      | 0323900000 TF L1 Supervisor Group                  | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 TF L2 FIUAC HO Maker Group              | WLM TF    | 0323900000 | TF L2 FIUAC HO Maker             |
      | 0323900000 TF L2 FIUAC HO Maker Group              | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 TF L2 FIUAC HO Checker Group            | WLM TF    | 0323900000 | TF L2 FIUAC HO Checker           |
      | 0323900000 TF L2 FIUAC HO Checker Group            | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 TF Compliance Audit Group               | WLM TF    | 0323900000 | TF Compliance Audit              |
      | 0323900000 TF Compliance Audit Group               | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 TF QA Team                              | WLM TF    | 0323900000 | TF QA Team                       |
      | 0323900000 TF QA Team                              | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 TF Competence Center Manager            | WLM TF    | 0323900000 | TF Competence Center Manager     |
      | 0323900000 NM L1 Analyst Maker Group               | WLM S & P | 0323900000 | NM L1 Analyst Maker              |
      | 0323900000 NM L1 Analyst Maker Group               | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 NM L1 Analyst Checker Group             | WLM S & P | 0323900000 | NM L1 Analyst Checker            |
      | 0323900000 NM L1 Analyst Checker Group             | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 NM L1 Local Analyst Maker Local Group   | WLM S & P | 0323900000 | NM L1 Local Analyst Maker        |
      | 0323900000 NM L1 Local Analyst Maker Local Group   | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 NM L1 Local Analyst Checker Local Group | WLM S & P | 0323900000 | NM L1 Local Analyst Checker      |
      | 0323900000 NM L1 Local Analyst Checker Local Group | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 NM L1 Supervisor Group                  | WLM S & P | 0323900000 | NM L1 Supervisor                 |
      | 0323900000 NM L1 Supervisor Group                  | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 NM L2 FIUAC HO Group                    | WLM S & P | 0323900000 | NM L2 FIUAC HO                   |
      | 0323900000 NM L2 FIUAC HO Group                    | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 AML Compliance Audit Group              | WLM S & P | 0323900000 | AML Compliance Audit             |
      | 0323900000 AML Compliance Audit Group              | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 NM QA Team Group                        | WLM S & P | 0323900000 | NM QA Team                       |
      | 0323900000 NM QA Team Group                        | WLM       | 0323900000 | WLM Global Watchlist Access Role |
      | 0323900000 NM Exclusion Approver Group             | WLM S & P | 0323900000 | NM Exclusion Approver            |


  Scenario: I check the groups configuration for 0338500000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0338500000 TF L1 Analyst Maker Group               | WLM TF    | 0338500000 | TF L1 Analyst Maker              |
      | 0338500000 TF L1 Analyst Maker Group               | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 TF L1 Analyst Checker Group             | WLM TF    | 0338500000 | TF L1 Analyst Checker            |
      | 0338500000 TF L1 Analyst Checker Group             | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 TF L1 Supervisor Group                  | WLM TF    | 0338500000 | TF L1 Supervisor                 |
      | 0338500000 TF L1 Supervisor Group                  | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 TF L2 FIUAC HO Maker Group              | WLM TF    | 0338500000 | TF L2 FIUAC HO Maker             |
      | 0338500000 TF L2 FIUAC HO Maker Group              | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 TF L2 FIUAC HO Checker Group            | WLM TF    | 0338500000 | TF L2 FIUAC HO Checker           |
      | 0338500000 TF L2 FIUAC HO Checker Group            | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 TF Compliance Audit Group               | WLM TF    | 0338500000 | TF Compliance Audit              |
      | 0338500000 TF Compliance Audit Group               | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 TF QA Team                              | WLM TF    | 0338500000 | TF QA Team                       |
      | 0338500000 TF QA Team                              | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 TF Competence Center Manager            | WLM TF    | 0338500000 | TF Competence Center Manager     |
      | 0338500000 NM L1 Analyst Maker Group               | WLM S & P | 0338500000 | NM L1 Analyst Maker              |
      | 0338500000 NM L1 Analyst Maker Group               | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 NM L1 Analyst Checker Group             | WLM S & P | 0338500000 | NM L1 Analyst Checker            |
      | 0338500000 NM L1 Analyst Checker Group             | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 NM L1 Local Analyst Maker Local Group   | WLM S & P | 0338500000 | NM L1 Local Analyst Maker        |
      | 0338500000 NM L1 Local Analyst Maker Local Group   | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 NM L1 Local Analyst Checker Local Group | WLM S & P | 0338500000 | NM L1 Local Analyst Checker      |
      | 0338500000 NM L1 Local Analyst Checker Local Group | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 NM L1 Supervisor Group                  | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 NM L1 Supervisor Group                  | WLM S & P | 0338500000 | NM L1 Supervisor                 |
      | 0338500000 NM L2 FIUAC HO Group                    | WLM S & P | 0338500000 | NM L2 FIUAC HO                   |
      | 0338500000 NM L2 FIUAC HO Group                    | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 AML Compliance Audit Group              | WLM S & P | 0338500000 | AML Compliance Audit             |
      | 0338500000 AML Compliance Audit Group              | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 NM QA Team Group                        | WLM S & P | 0338500000 | NM QA Team                       |
      | 0338500000 NM QA Team Group                        | WLM       | 0338500000 | WLM Global Watchlist Access Role |
      | 0338500000 NM Exclusion Approver Group             | WLM S & P | 0338500000 | NM Exclusion Approver            |


  Scenario: I check the groups configuration for 3233400000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 3233400000 NM L1 Analyst Maker Group               | WLM S & P | 3233400000 | NM L1 Analyst Maker              |
      | 3233400000 NM L1 Analyst Maker Group               | WLM       | 3233400000 | WLM Global Watchlist Access Role |
      | 3233400000 NM L1 Analyst Checker Group             | WLM S & P | 3233400000 | NM L1 Analyst Checker            |
      | 3233400000 NM L1 Analyst Checker Group             | WLM       | 3233400000 | WLM Global Watchlist Access Role |
      | 3233400000 NM L1 Local Analyst Maker Local Group   | WLM S & P | 3233400000 | NM L1 Local Analyst Maker        |
      | 3233400000 NM L1 Local Analyst Maker Local Group   | WLM       | 3233400000 | WLM Global Watchlist Access Role |
      | 3233400000 NM L1 Local Analyst Checker Local Group | WLM S & P | 3233400000 | NM L1 Local Analyst Checker      |
      | 3233400000 NM L1 Local Analyst Checker Local Group | WLM       | 3233400000 | WLM Global Watchlist Access Role |
      | 3233400000 NM L1 Supervisor Group                  | WLM S & P | 3233400000 | NM L1 Supervisor                 |
      | 3233400000 NM L1 Supervisor Group                  | WLM       | 3233400000 | WLM Global Watchlist Access Role |
      | 3233400000 NM L2 FIUAC HO Group                    | WLM S & P | 3233400000 | NM L2 FIUAC HO                   |
      | 3233400000 NM L2 FIUAC HO Group                    | WLM       | 3233400000 | WLM Global Watchlist Access Role |
      | 3233400000 AML Compliance Audit Group              | WLM S & P | 3233400000 | AML Compliance Audit             |
      | 3233400000 AML Compliance Audit Group              | WLM       | 3233400000 | WLM Global Watchlist Access Role |
      | 3233400000 NM QA Team Group                        | WLM S & P | 3233400000 | NM QA Team                       |
      | 3233400000 NM QA Team Group                        | WLM       | 3233400000 | WLM Global Watchlist Access Role |
      | 3233400000 NM Exclusion Approver Group             | WLM S & P | 3233400000 | NM Exclusion Approver            |


  Scenario: I check the groups configuration for 7002000000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 7002000000 NM L1 Analyst Maker Group               | WLM S & P | 7002000000 | NM L1 Analyst Maker              |
      | 7002000000 NM L1 Analyst Maker Group               | WLM       | 7002000000 | WLM Global Watchlist Access Role |
      | 7002000000 NM L1 Analyst Checker Group             | WLM S & P | 7002000000 | NM L1 Analyst Checker            |
      | 7002000000 NM L1 Analyst Checker Group             | WLM       | 7002000000 | WLM Global Watchlist Access Role |
      | 7002000000 NM L1 Local Analyst Maker Local Group   | WLM S & P | 7002000000 | NM L1 Local Analyst Maker        |
      | 7002000000 NM L1 Local Analyst Maker Local Group   | WLM       | 7002000000 | WLM Global Watchlist Access Role |
      | 7002000000 NM L1 Local Analyst Checker Local Group | WLM S & P | 7002000000 | NM L1 Local Analyst Checker      |
      | 7002000000 NM L1 Local Analyst Checker Local Group | WLM       | 7002000000 | WLM Global Watchlist Access Role |
      | 7002000000 NM L1 Supervisor Group                  | WLM S & P | 7002000000 | NM L1 Supervisor                 |
      | 7002000000 NM L1 Supervisor Group                  | WLM       | 7002000000 | WLM Global Watchlist Access Role |
      | 7002000000 NM L2 FIUAC HO Group                    | WLM S & P | 7002000000 | NM L2 FIUAC HO                   |
      | 7002000000 NM L2 FIUAC HO Group                    | WLM       | 7002000000 | WLM Global Watchlist Access Role |
      | 7002000000 AML Compliance Audit Group              | WLM S & P | 7002000000 | AML Compliance Audit             |
      | 7002000000 AML Compliance Audit Group              | WLM       | 7002000000 | WLM Global Watchlist Access Role |
      | 7002000000 NM QA Team Group                        | WLM S & P | 7002000000 | NM QA Team                       |
      | 7002000000 NM QA Team Group                        | WLM       | 7002000000 | WLM Global Watchlist Access Role |
      | 7002000000 NM Exclusion Approver Group             | WLM S & P | 7002000000 | NM Exclusion Approver            |


  Scenario: I check the groups configuration for 0306908685 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306908685 TF L1 Analyst Maker Group               | WLM TF    | 0306908685 | TF L1 Analyst Maker              |
      | 0306908685 TF L1 Analyst Maker Group               | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 TF L1 Analyst Checker Group             | WLM TF    | 0306908685 | TF L1 Analyst Checker            |
      | 0306908685 TF L1 Analyst Checker Group             | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 TF L1 Supervisor Group                  | WLM TF    | 0306908685 | TF L1 Supervisor                 |
      | 0306908685 TF L1 Supervisor Group                  | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 TF L2 FIUAC HO Maker Group              | WLM TF    | 0306908685 | TF L2 FIUAC HO Maker             |
      | 0306908685 TF L2 FIUAC HO Maker Group              | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 TF L2 FIUAC HO Checker Group            | WLM TF    | 0306908685 | TF L2 FIUAC HO Checker           |
      | 0306908685 TF L2 FIUAC HO Checker Group            | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 TF L1 Local AML Officer Maker Group     | WLM TF    | 0306908685 | TF L1 Local AML Officer Checker  |
      | 0306908685 TF L1 Local AML Officer Maker Group     | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 TF L1 Local AML Officer Checker Group   | WLM TF    | 0306908685 | TF L1 Local AML Officer Checker  |
      | 0306908685 TF L1 Local AML Officer Checker Group   | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 TF L3 AML Function Group                | WLM TF    | 0306908685 | TF L3 AML Function               |
      | 0306908685 TF L3 AML Function Group                | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 TF Compliance Audit Group               | WLM TF    | 0306908685 | TF Compliance Audit              |
      | 0306908685 TF Compliance Audit Group               | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 TF QA Team                              | WLM TF    | 0306908685 | TF QA Team                       |
      | 0306908685 TF QA Team                              | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 TF Competence Center Manager            | WLM TF    | 0306908685 | TF Competence Center Manager     |
      | 0306908685 NM L1 Analyst Maker Group               | WLM S & P | 0306908685 | NM L1 Analyst Maker              |
      | 0306908685 NM L1 Analyst Maker Group               | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 NM L1 Analyst Checker Group             | WLM S & P | 0306908685 | NM L1 Analyst Checker            |
      | 0306908685 NM L1 Analyst Checker Group             | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 NM L1 Local Analyst Maker Local Group   | WLM S & P | 0306908685 | NM L1 Local Analyst Maker        |
      | 0306908685 NM L1 Local Analyst Maker Local Group   | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 NM L1 Local Analyst Checker Local Group | WLM S & P | 0306908685 | NM L1 Local Analyst Checker      |
      | 0306908685 NM L1 Local Analyst Checker Local Group | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 NM L1 Supervisor Group                  | WLM S & P | 0306908685 | NM L1 Supervisor                 |
      | 0306908685 NM L1 Supervisor Group                  | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 NM L2 FIUAC HO Group                    | WLM S & P | 0306908685 | NM L2 FIUAC HO                   |
      | 0306908685 NM L2 FIUAC HO Group                    | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 NM L3 AML Officer Group                 | WLM S & P | 0306908685 | NM L3 AML Officer                |
      | 0306908685 NM L3 AML Officer Group                 | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 AML Compliance Audit Group              | WLM S & P | 0306908685 | AML Compliance Audit             |
      | 0306908685 AML Compliance Audit Group              | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 NM QA Team Group                        | WLM S & P | 0306908685 | NM QA Team                       |
      | 0306908685 NM QA Team Group                        | WLM       | 0306908685 | WLM Global Watchlist Access Role |
      | 0306908685 NM Exclusion Approver Group             | WLM S & P | 0306908685 | NM Exclusion Approver            |


  Scenario: I check the groups configuration for 0306909034 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306909034 TF L1 Analyst Maker Group               | WLM TF    | 0306909034 | TF L1 Analyst Maker              |
      | 0306909034 TF L1 Analyst Maker Group               | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 TF L1 Analyst Checker Group             | WLM TF    | 0306909034 | TF L1 Analyst Checker            |
      | 0306909034 TF L1 Analyst Checker Group             | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 TF L1 Supervisor Group                  | WLM TF    | 0306909034 | TF L1 Supervisor                 |
      | 0306909034 TF L1 Supervisor Group                  | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 TF L2 FIUAC HO Maker Group              | WLM TF    | 0306909034 | TF L2 FIUAC HO Maker             |
      | 0306909034 TF L2 FIUAC HO Maker Group              | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 TF L2 FIUAC HO Checker Group            | WLM TF    | 0306909034 | TF L2 FIUAC HO Checker           |
      | 0306909034 TF L2 FIUAC HO Checker Group            | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 TF L1 Local AML Officer Maker Group     | WLM TF    | 0306909034 | TF L1 Local AML Officer Maker    |
      | 0306909034 TF L1 Local AML Officer Maker Group     | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 TF L1 Local AML Officer Checker Group   | WLM TF    | 0306909034 | TF L1 Local AML Officer Checker  |
      | 0306909034 TF L1 Local AML Officer Checker Group   | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 TF L3 AML Function Group                | WLM TF    | 0306909034 | TF L3 AML Function               |
      | 0306909034 TF L3 AML Function Group                | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 TF Compliance Audit Group               | WLM TF    | 0306909034 | TF Compliance Audit              |
      | 0306909034 TF Compliance Audit Group               | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 TF QA Team                              | WLM TF    | 0306909034 | TF QA Team                       |
      | 0306909034 TF QA Team                              | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 TF Competence Center Manager            | WLM TF    | 0306909034 | TF Competence Center Manager     |
      | 0306909034 NM L1 Analyst Maker Group               | WLM S & P | 0306909034 | NM L1 Analyst Maker              |
      | 0306909034 NM L1 Analyst Maker Group               | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 NM L1 Analyst Checker Group             | WLM S & P | 0306909034 | NM L1 Analyst Checker            |
      | 0306909034 NM L1 Analyst Checker Group             | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 NM L1 Local Analyst Maker Local Group   | WLM S & P | 0306909034 | NM L1 Local Analyst Maker        |
      | 0306909034 NM L1 Local Analyst Maker Local Group   | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 NM L1 Local Analyst Checker Local Group | WLM S & P | 0306909034 | NM L1 Local Analyst Checker      |
      | 0306909034 NM L1 Local Analyst Checker Local Group | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 NM L1 Supervisor Group                  | WLM S & P | 0306909034 | NM L1 Supervisor                 |
      | 0306909034 NM L1 Supervisor Group                  | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 NM L2 FIUAC HO Group                    | WLM S & P | 0306909034 | NM L2 FIUAC HO                   |
      | 0306909034 NM L2 FIUAC HO Group                    | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 NM L3 AML Officer Group                 | WLM S & P | 0306909034 | NM L3 AML Officer                |
      | 0306909034 NM L3 AML Officer Group                 | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 AML Compliance Audit Group              | WLM S & P | 0306909034 | AML Compliance Audit             |
      | 0306909034 AML Compliance Audit Group              | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 NM QA Team Group                        | WLM S & P | 0306909034 | NM QA Team                       |
      | 0306909034 NM QA Team Group                        | WLM       | 0306909034 | WLM Global Watchlist Access Role |
      | 0306909034 NM Exclusion Approver Group             | WLM S & P | 0306909034 | NM Exclusion Approver            |


  Scenario: I check the groups configuration for 0306900791 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306900791 TF L1 Analyst Maker Group               | WLM TF    | 0306900791 | TF L1 Analyst Maker              |
      | 0306900791 TF L1 Analyst Maker Group               | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 TF L1 Analyst Checker Group             | WLM TF    | 0306900791 | TF L1 Analyst Checker            |
      | 0306900791 TF L1 Analyst Checker Group             | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 TF L1 Supervisor Group                  | WLM TF    | 0306900791 | TF L1 Supervisor                 |
      | 0306900791 TF L1 Supervisor Group                  | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 TF L2 FIUAC HO Maker Group              | WLM TF    | 0306900791 | TF L2 FIUAC HO Maker             |
      | 0306900791 TF L2 FIUAC HO Maker Group              | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 TF L2 FIUAC HO Checker Group            | WLM TF    | 0306900791 | TF L2 FIUAC HO Checker           |
      | 0306900791 TF L2 FIUAC HO Checker Group            | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 TF L1 Local AML Officer Maker Group     | WLM TF    | 0306900791 | TF L1 Local AML Officer Maker    |
      | 0306900791 TF L1 Local AML Officer Maker Group     | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 TF L1 Local AML Officer Checker Group   | WLM TF    | 0306900791 | TF L1 Local AML Officer Checker  |
      | 0306900791 TF L1 Local AML Officer Checker Group   | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 TF L3 AML Function Group                | WLM TF    | 0306900791 | TF L3 AML Function               |
      | 0306900791 TF L3 AML Function Group                | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 TF Compliance Audit Group               | WLM TF    | 0306900791 | TF Compliance Audit              |
      | 0306900791 TF Compliance Audit Group               | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 TF QA Team                              | WLM TF    | 0306900791 | TF QA Team                       |
      | 0306900791 TF QA Team                              | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 TF Competence Center Manager            | WLM TF    | 0306900791 | TF Competence Center Manager     |
      | 0306900791 NM L1 Analyst Maker Group               | WLM S & P | 0306900791 | NM L1 Analyst Maker              |
      | 0306900791 NM L1 Analyst Maker Group               | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 NM L1 Analyst Checker Group             | WLM S & P | 0306900791 | NM L1 Analyst Checker            |
      | 0306900791 NM L1 Analyst Checker Group             | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 NM L1 Local Analyst Maker Local Group   | WLM S & P | 0306900791 | NM L1 Local Analyst Maker        |
      | 0306900791 NM L1 Local Analyst Maker Local Group   | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 NM L1 Local Analyst Checker Local Group | WLM S & P | 0306900791 | NM L1 Local Analyst Checker      |
      | 0306900791 NM L1 Local Analyst Checker Local Group | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 NM L1 Supervisor Group                  | WLM S & P | 0306900791 | NM L1 Supervisor                 |
      | 0306900791 NM L1 Supervisor Group                  | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 NM L2 FIUAC HO Group                    | WLM S & P | 0306900791 | NM L2 FIUAC HO                   |
      | 0306900791 NM L2 FIUAC HO Group                    | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 NM L3 AML Officer Group                 | WLM S & P | 0306900791 | NM L3 AML Officer                |
      | 0306900791 NM L3 AML Officer Group                 | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 AML Compliance Audit Group              | WLM S & P | 0306900791 | AML Compliance Audit             |
      | 0306900791 AML Compliance Audit Group              | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 NM QA Team Group                        | WLM S & P | 0306900791 | NM QA Team                       |
      | 0306900791 NM QA Team Group                        | WLM       | 0306900791 | WLM Global Watchlist Access Role |
      | 0306900791 NM Exclusion Approver Group             | WLM S & P | 0306900791 | NM Exclusion Approver            |


  Scenario: I check the groups configuration for 0306900871 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306900871 TF L1 Analyst Maker Group               | WLM TF    | 0306900871 | TF L1 Analyst Maker              |
      | 0306900871 TF L1 Analyst Maker Group               | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 TF L1 Analyst Checker Group             | WLM TF    | 0306900871 | TF L1 Analyst Checker            |
      | 0306900871 TF L1 Analyst Checker Group             | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 TF L1 Supervisor Group                  | WLM TF    | 0306900871 | TF L1 Supervisor                 |
      | 0306900871 TF L1 Supervisor Group                  | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 TF L2 FIUAC HO Maker Group              | WLM TF    | 0306900871 | TF L2 FIUAC HO Maker             |
      | 0306900871 TF L2 FIUAC HO Maker Group              | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 TF L2 FIUAC HO Checker Group            | WLM TF    | 0306900871 | TF L2 FIUAC HO Checker           |
      | 0306900871 TF L2 FIUAC HO Checker Group            | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 TF L1 Local AML Officer Maker Group     | WLM TF    | 0306900871 | TF L1 Local AML Officer Maker    |
      | 0306900871 TF L1 Local AML Officer Maker Group     | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 TF L1 Local AML Officer Checker Group   | WLM TF    | 0306900871 | TF L1 Local AML Officer Checker  |
      | 0306900871 TF L1 Local AML Officer Checker Group   | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 TF L3 AML Function Group                | WLM TF    | 0306900871 | TF L3 AML Function               |
      | 0306900871 TF L3 AML Function Group                | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 TF Compliance Audit Group               | WLM TF    | 0306900871 | TF Compliance Audit              |
      | 0306900871 TF Compliance Audit Group               | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 TF QA Team                              | WLM TF    | 0306900871 | TF QA Team                       |
      | 0306900871 TF QA Team                              | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 TF Competence Center Manager            | WLM TF    | 0306900871 | TF Competence Center Manager     |
      | 0306900871 NM L1 Analyst Maker Group               | WLM S & P | 0306900871 | NM L1 Analyst Maker              |
      | 0306900871 NM L1 Analyst Maker Group               | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 NM L1 Analyst Checker Group             | WLM S & P | 0306900871 | NM L1 Analyst Checker            |
      | 0306900871 NM L1 Analyst Checker Group             | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 NM L1 Local Analyst Maker Local Group   | WLM S & P | 0306900871 | NM L1 Local Analyst Maker        |
      | 0306900871 NM L1 Local Analyst Maker Local Group   | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 NM L1 Local Analyst Checker Local Group | WLM S & P | 0306900871 | NM L1 Local Analyst Checker      |
      | 0306900871 NM L1 Local Analyst Checker Local Group | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 NM L1 Supervisor Group                  | WLM S & P | 0306900871 | NM L1 Supervisor                 |
      | 0306900871 NM L1 Supervisor Group                  | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 NM L2 FIUAC HO Group                    | WLM S & P | 0306900871 | NM L2 FIUAC HO                   |
      | 0306900871 NM L2 FIUAC HO Group                    | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 NM L3 AML Officer Group                 | WLM S & P | 0306900871 | NM L3 AML Officer                |
      | 0306900871 NM L3 AML Officer Group                 | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 AML Compliance Audit Group              | WLM S & P | 0306900871 | AML Compliance Audit             |
      | 0306900871 AML Compliance Audit Group              | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 NM QA Team Group                        | WLM S & P | 0306900871 | NM QA Team                       |
      | 0306900871 NM QA Team Group                        | WLM       | 0306900871 | WLM Global Watchlist Access Role |
      | 0306900871 NM Exclusion Approver Group             | WLM S & P | 0306900871 | NM Exclusion Approver            |


  Scenario: I check the groups configuration for 0306900797 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306900797 TF L1 Analyst Maker Group               | WLM TF    | 0306900797 | TF L1 Analyst Maker               |
      | 0306900797 TF L1 Analyst Maker Group               | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 TF L1 Analyst Checker Group             | WLM TF    | 0306900797 | TF L1 Analyst Checker             |
      | 0306900797 TF L1 Analyst Checker Group             | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 TF L1 Supervisor Group                  | WLM TF    | 0306900797 | TF L1 Supervisor                  |
      | 0306900797 TF L1 Supervisor Group                  | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 TF L1 Local Analyst Maker Group         | WLM TF    | 0306900797 | TF L1 Local Analyst Maker         |
      | 0306900797 TF L1 Local Analyst Maker Group         | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 TF L1 Local Analyst Checker Group       | WLM TF    | 0306900797 | TF L1 Local Analyst Checker       |
      | 0306900797 TF L1 Local Analyst Checker Group       | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 TF L1 Local Supervisor Group            | WLM TF    | 0306900797 | TF L1 Local Supervisor            |
      | 0306900797 TF L1 Local Supervisor Group            | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 TF L2 Local Analyst (Maker) Group       | WLM TF    | 0306900797 | TF L2 Local Analyst (Maker)       |
      | 0306900797 TF L2 Local Analyst (Maker) Group       | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 TF L2 Local AML Officer (Checker) Group | WLM TF    | 0306900797 | TF L2 Local AML Officer (Checker) |
      | 0306900797 TF L2 Local AML Officer (Checker) Group | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 TF Compliance Audit Group               | WLM TF    | 0306900797 | TF Compliance Audit               |
      | 0306900797 TF Compliance Audit Group               | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 TF QA Team                              | WLM TF    | 0306900797 | TF QA Team                        |
      | 0306900797 TF QA Team                              | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 TF Competence Center Manager            | WLM TF    | 0306900797 | TF Competence Center Manager      |
      | 0306900797 NM L1 Analyst Maker Group               | WLM S & P | 0306900797 | NM L1 Analyst Maker               |
      | 0306900797 NM L1 Analyst Maker Group               | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 NM L1 Analyst Checker Group             | WLM S & P | 0306900797 | NM L1 Analyst Checker             |
      | 0306900797 NM L1 Analyst Checker Group             | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 NM L1 Local Analyst Maker Local Group   | WLM S & P | 0306900797 | NM L1 Local Analyst Maker         |
      | 0306900797 NM L1 Local Analyst Maker Local Group   | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 NM L1 Local Analyst Checker Local Group | WLM S & P | 0306900797 | NM L1 Local Analyst Checker       |
      | 0306900797 NM L1 Local Analyst Checker Local Group | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 NM L1 Supervisor Group                  | WLM S & P | 0306900797 | NM L1 Supervisor                  |
      | 0306900797 NM L1 Supervisor Group                  | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 NM L1 Local Supervisor Group            | WLM S & P | 0306900797 | NM L1 Supervisor                  |
      | 0306900797 NM L1 Local Supervisor Group            | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 NM L2 FIUAC HO Group                    | WLM S & P | 0306900797 | NM L2 FIUAC HO                    |
      | 0306900797 NM L2 FIUAC HO Group                    | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 NM L2 AML Officer Group                 | WLM S & P | 0306900797 | NM L2 AML Officer                 |
      | 0306900797 NM L2 AML Officer Group                 | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 NM L3 AML Officer Group                 | WLM S & P | 0306900797 | NM L3 AML Officer                 |
      | 0306900797 NM L3 AML Officer Group                 | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 AML Compliance Audit Group              | WLM S & P | 0306900797 | AML Compliance Audit              |
      | 0306900797 AML Compliance Audit Group              | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 NM QA Team Group                        | WLM S & P | 0306900797 | NM QA Team                        |
      | 0306900797 NM QA Team Group                        | WLM       | 0306900797 | WLM Global Watchlist Access Role  |
      | 0306900797 NM Exclusion Approver Group             | WLM S & P | 0306900797 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306900788 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306900788 TF L1 Analyst Maker Group               | WLM TF    | 0306900788 | TF L1 Analyst Maker               |
      | 0306900788 TF L1 Analyst Maker Group               | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 TF L1 Analyst Checker Group             | WLM TF    | 0306900788 | TF L1 Analyst Checker             |
      | 0306900788 TF L1 Analyst Checker Group             | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 TF L1 Supervisor Group                  | WLM TF    | 0306900788 | TF L1 Supervisor                  |
      | 0306900788 TF L1 Supervisor Group                  | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 TF L1 Local Analyst Maker Group         | WLM TF    | 0306900788 | TF L1 Local Analyst Maker         |
      | 0306900788 TF L1 Local Analyst Maker Group         | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 TF L1 Local Analyst Checker Group       | WLM TF    | 0306900788 | TF L1 Local Analyst Checker       |
      | 0306900788 TF L1 Local Analyst Checker Group       | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 TF L1 Local Supervisor Group            | WLM TF    | 0306900788 | TF L1 Local Supervisor            |
      | 0306900788 TF L1 Local Supervisor Group            | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 TF L2 Local Analyst (Maker) Group       | WLM TF    | 0306900788 | TF L2 Local Analyst (Maker)       |
      | 0306900788 TF L2 Local Analyst (Maker) Group       | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 TF L2 Local AML Officer (Checker) Group | WLM TF    | 0306900788 | TF L2 Local AML Officer (Checker) |
      | 0306900788 TF L2 Local AML Officer (Checker) Group | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 TF Compliance Audit Group               | WLM TF    | 0306900788 | TF Compliance Audit               |
      | 0306900788 TF Compliance Audit Group               | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 TF QA Team                              | WLM TF    | 0306900788 | TF QA Team                        |
      | 0306900788 TF QA Team                              | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 TF Competence Center Manager            | WLM TF    | 0306900788 | TF Competence Center Manager      |
      | 0306900788 NM L1 Analyst Maker Group               | WLM S & P | 0306900788 | NM L1 Analyst Maker               |
      | 0306900788 NM L1 Analyst Maker Group               | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 NM L1 Analyst Checker Group             | WLM S & P | 0306900788 | NM L1 Analyst Checker             |
      | 0306900788 NM L1 Analyst Checker Group             | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 NM L1 Local Analyst Maker Local Group   | WLM S & P | 0306900788 | NM L1 Local Analyst Maker         |
      | 0306900788 NM L1 Local Analyst Maker Local Group   | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 NM L1 Local Analyst Checker Local Group | WLM S & P | 0306900788 | NM L1 Local Analyst Checker       |
      | 0306900788 NM L1 Local Analyst Checker Local Group | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 NM L1 Supervisor Group                  | WLM S & P | 0306900788 | NM L1 Supervisor                  |
      | 0306900788 NM L1 Supervisor Group                  | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 NM L1 Local Supervisor Group            | WLM S & P | 0306900788 | NM L1 Supervisor                  |
      | 0306900788 NM L1 Local Supervisor Group            | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 NM L2 FIUAC HO Group                    | WLM S & P | 0306900788 | NM L2 FIUAC HO                    |
      | 0306900788 NM L2 FIUAC HO Group                    | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 NM L2 AML Officer Group                 | WLM S & P | 0306900788 | NM L2 AML Officer                 |
      | 0306900788 NM L2 AML Officer Group                 | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 NM L3 AML Officer Group                 | WLM S & P | 0306900788 | NM L3 AML Officer                 |
      | 0306900788 NM L3 AML Officer Group                 | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 AML Compliance Audit Group              | WLM S & P | 0306900788 | AML Compliance Audit              |
      | 0306900788 AML Compliance Audit Group              | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 NM QA Team Group                        | WLM S & P | 0306900788 | NM QA Team                        |
      | 0306900788 NM QA Team Group                        | WLM       | 0306900788 | WLM Global Watchlist Access Role  |
      | 0306900788 NM Exclusion Approver Group             | WLM S & P | 0306900788 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 03706 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 03706 NM L1 Analyst Maker Group               | WLM S & P | 03706 | NM L1 Analyst Maker              |
      | 03706 NM L1 Analyst Maker Group               | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 NM L1 Analyst Checker Group             | WLM S & P | 03706 | NM L1 Analyst Checker            |
      | 03706 NM L1 Analyst Checker Group             | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 NM L1 Local Analyst Maker Local Group   | WLM S & P | 03706 | NM L1 Local Analyst Maker        |
      | 03706 NM L1 Local Analyst Maker Local Group   | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 NM L1 Local Analyst Checker Local Group | WLM S & P | 03706 | NM L1 Local Analyst Checker      |
      | 03706 NM L1 Local Analyst Checker Local Group | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 NM L1 Supervisor Group                  | WLM S & P | 03706 | NM L1 Supervisor                 |
      | 03706 NM L1 Supervisor Group                  | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 NM L1 Local Supervisor Group            | WLM S & P | 03706 | NM L1 Supervisor                 |
      | 03706 NM L1 Local Supervisor Group            | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 AML Compliance Audit Group              | WLM S & P | 03706 | AML Compliance Audit             |
      | 03706 AML Compliance Audit Group              | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 NM QA Team Group                        | WLM S & P | 03706 | NM QA Team                       |
      | 03706 NM QA Team Group                        | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 NM Exclusion Approver Group             | WLM S & P | 03706 | NM Exclusion Approver            |
      | 03706 TF L1 Analyst Maker Group               | WLM TF    | 03706 | TF L1 Analyst Maker              |
      | 03706 TF L1 Analyst Maker Group               | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 TF L1 Analyst Checker Group             | WLM TF    | 03706 | TF L1 Analyst Checker            |
      | 03706 TF L1 Analyst Checker Group             | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 TF L1 Supervisor Group                  | WLM TF    | 03706 | TF L1 Supervisor                 |
      | 03706 TF L1 Supervisor Group                  | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 TF Compliance Audit Group               | WLM TF    | 03706 | TF Compliance Audit              |
      | 03706 TF Compliance Audit Group               | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 TF QA Team                              | WLM TF    | 03706 | TF QA Team                       |
      | 03706 TF QA Team                              | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 TF Competence Center Manager            | WLM TF    | 03706 | TF Competence Center Manager     |
      | 03706 NM L2 FIUAC HO Group                    | WLM S & P | 03706 | NM L2 FIUAC HO                   |
      | 03706 NM L2 FIUAC HO Group                    | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 NM L3 AML Officer Group                 | WLM S & P | 03706 | NM L3 AML Officer                |
      | 03706 NM L3 AML Officer Group                 | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 TF L2 FIUAC HO Maker Group              | WLM TF    | 03706 | TF L2 FIUAC HO Maker             |
      | 03706 TF L2 FIUAC HO Maker Group              | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 TF L2 FIUAC HO Checker Group            | WLM TF    | 03706 | TF L2 FIUAC HO Checker           |
      | 03706 TF L2 FIUAC HO Checker Group            | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 TF L1 Local AML Officer Maker Group     | WLM TF    | 03706 | TF L1 Local AML Officer Maker    |
      | 03706 TF L1 Local AML Officer Maker Group     | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 TF L1 Local AML Officer Checker Group   | WLM TF    | 03706 | TF L1 Local AML Officer Checker  |
      | 03706 TF L1 Local AML Officer Checker Group   | WLM       | 03706 | WLM Global Watchlist Access Role |
      | 03706 TF L3 AML Function Group                | WLM TF    | 03706 | TF L3 AML Function               |
      | 03706 TF L3 AML Function Group                | WLM       | 03706 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 80013 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 80013 NM L1 Analyst Maker Group               | WLM S & P | 80013 | NM L1 Analyst Maker              |
      | 80013 NM L1 Analyst Maker Group               | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 NM L1 Analyst Checker Group             | WLM S & P | 80013 | NM L1 Analyst Checker            |
      | 80013 NM L1 Analyst Checker Group             | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 NM L1 Local Analyst Maker Local Group   | WLM S & P | 80013 | NM L1 Local Analyst Maker        |
      | 80013 NM L1 Local Analyst Maker Local Group   | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 NM L1 Local Analyst Checker Local Group | WLM S & P | 80013 | NM L1 Local Analyst Checker      |
      | 80013 NM L1 Local Analyst Checker Local Group | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 NM L1 Supervisor Group                  | WLM S & P | 80013 | NM L1 Supervisor                 |
      | 80013 NM L1 Supervisor Group                  | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 NM L1 Local Supervisor Group            | WLM S & P | 80013 | NM L1 Supervisor                 |
      | 80013 NM L1 Local Supervisor Group            | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 AML Compliance Audit Group              | WLM S & P | 80013 | AML Compliance Audit             |
      | 80013 AML Compliance Audit Group              | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 NM QA Team Group                        | WLM S & P | 80013 | NM QA Team                       |
      | 80013 NM QA Team Group                        | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 NM Exclusion Approver Group             | WLM S & P | 80013 | NM Exclusion Approver            |
      | 80013 TF L1 Analyst Maker Group               | WLM TF    | 80013 | TF L1 Analyst Maker              |
      | 80013 TF L1 Analyst Maker Group               | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 TF L1 Analyst Checker Group             | WLM TF    | 80013 | TF L1 Analyst Checker            |
      | 80013 TF L1 Analyst Checker Group             | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 TF L1 Supervisor Group                  | WLM TF    | 80013 | TF L1 Supervisor                 |
      | 80013 TF L1 Supervisor Group                  | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 TF Compliance Audit Group               | WLM TF    | 80013 | TF Compliance Audit              |
      | 80013 TF Compliance Audit Group               | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 TF QA Team                              | WLM TF    | 80013 | TF QA Team                       |
      | 80013 TF QA Team                              | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 TF Competence Center Manager            | WLM TF    | 80013 | TF Competence Center Manager     |
      | 80013 NM L2 FIUAC HO Group                    | WLM S & P | 80013 | NM L2 FIUAC HO                   |
      | 80013 NM L2 FIUAC HO Group                    | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 NM L3 AML Officer Group                 | WLM S & P | 80013 | NM L3 AML Officer                |
      | 80013 NM L3 AML Officer Group                 | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 TF L2 FIUAC HO Maker Group              | WLM TF    | 80013 | TF L2 FIUAC HO Maker             |
      | 80013 TF L2 FIUAC HO Maker Group              | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 TF L2 FIUAC HO Checker Group            | WLM TF    | 80013 | TF L2 FIUAC HO Checker           |
      | 80013 TF L2 FIUAC HO Checker Group            | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 TF L1 Local AML Officer Maker Group     | WLM TF    | 80013 | TF L1 Local AML Officer Maker    |
      | 80013 TF L1 Local AML Officer Maker Group     | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 TF L1 Local AML Officer Checker Group   | WLM TF    | 80013 | TF L1 Local AML Officer Checker  |
      | 80013 TF L1 Local AML Officer Checker Group   | WLM       | 80013 | WLM Global Watchlist Access Role |
      | 80013 TF L3 AML Function Group                | WLM TF    | 80013 | TF L3 AML Function               |
      | 80013 TF L3 AML Function Group                | WLM       | 80013 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 14336 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 14336 NM L1 Analyst Maker Group               | WLM S & P | 14336 | NM L1 Analyst Maker              |
      | 14336 NM L1 Analyst Maker Group               | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 NM L1 Analyst Checker Group             | WLM S & P | 14336 | NM L1 Analyst Checker            |
      | 14336 NM L1 Analyst Checker Group             | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 NM L1 Local Analyst Maker Local Group   | WLM S & P | 14336 | NM L1 Local Analyst Maker        |
      | 14336 NM L1 Local Analyst Maker Local Group   | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 NM L1 Local Analyst Checker Local Group | WLM S & P | 14336 | NM L1 Local Analyst Checker      |
      | 14336 NM L1 Local Analyst Checker Local Group | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 NM L1 Supervisor Group                  | WLM S & P | 14336 | NM L1 Supervisor                 |
      | 14336 NM L1 Supervisor Group                  | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 NM L1 Local Supervisor Group            | WLM S & P | 14336 | NM L1 Supervisor                 |
      | 14336 NM L1 Local Supervisor Group            | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 AML Compliance Audit Group              | WLM S & P | 14336 | AML Compliance Audit             |
      | 14336 AML Compliance Audit Group              | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 NM QA Team Group                        | WLM S & P | 14336 | NM QA Team                       |
      | 14336 NM QA Team Group                        | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 NM Exclusion Approver Group             | WLM S & P | 14336 | NM Exclusion Approver            |
      | 14336 TF L1 Analyst Maker Group               | WLM TF    | 14336 | TF L1 Analyst Maker              |
      | 14336 TF L1 Analyst Maker Group               | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 TF L1 Analyst Checker Group             | WLM TF    | 14336 | TF L1 Analyst Checker            |
      | 14336 TF L1 Analyst Checker Group             | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 TF L1 Supervisor Group                  | WLM TF    | 14336 | TF L1 Supervisor                 |
      | 14336 TF L1 Supervisor Group                  | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 TF Compliance Audit Group               | WLM TF    | 14336 | TF Compliance Audit              |
      | 14336 TF Compliance Audit Group               | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 TF QA Team                              | WLM TF    | 14336 | TF QA Team                       |
      | 14336 TF QA Team                              | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 TF Competence Center Manager            | WLM TF    | 14336 | TF Competence Center Manager     |
      | 14336 NM L2 FIUAC HO Group                    | WLM S & P | 14336 | NM L2 FIUAC HO                   |
      | 14336 NM L2 FIUAC HO Group                    | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 NM L3 AML Officer Group                 | WLM S & P | 14336 | NM L3 AML Officer                |
      | 14336 NM L3 AML Officer Group                 | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 TF L2 FIUAC HO Maker Group              | WLM TF    | 14336 | TF L2 FIUAC HO Maker             |
      | 14336 TF L2 FIUAC HO Maker Group              | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 TF L2 FIUAC HO Checker Group            | WLM TF    | 14336 | TF L2 FIUAC HO Checker           |
      | 14336 TF L2 FIUAC HO Checker Group            | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 TF L1 Local AML Officer Maker Group     | WLM TF    | 14336 | TF L1 Local AML Officer Maker    |
      | 14336 TF L1 Local AML Officer Maker Group     | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 TF L1 Local AML Officer Checker Group   | WLM TF    | 14336 | TF L1 Local AML Officer Checker  |
      | 14336 TF L1 Local AML Officer Checker Group   | WLM       | 14336 | WLM Global Watchlist Access Role |
      | 14336 TF L3 AML Function Group                | WLM TF    | 14336 | TF L3 AML Function               |
      | 14336 TF L3 AML Function Group                | WLM       | 14336 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 09035 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 09035 NM L1 Analyst Maker Group               | WLM S & P | 09035 | NM L1 Analyst Maker              |
      | 09035 NM L1 Analyst Maker Group               | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 NM L1 Analyst Checker Group             | WLM S & P | 09035 | NM L1 Analyst Checker            |
      | 09035 NM L1 Analyst Checker Group             | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 NM L1 Local Analyst Maker Local Group   | WLM S & P | 09035 | NM L1 Local Analyst Maker        |
      | 09035 NM L1 Local Analyst Maker Local Group   | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 NM L1 Local Analyst Checker Local Group | WLM S & P | 09035 | NM L1 Local Analyst Checker      |
      | 09035 NM L1 Local Analyst Checker Local Group | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 NM L1 Supervisor Group                  | WLM S & P | 09035 | NM L1 Supervisor                 |
      | 09035 NM L1 Supervisor Group                  | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 NM L1 Local Supervisor Group            | WLM S & P | 09035 | NM L1 Supervisor                 |
      | 09035 NM L1 Local Supervisor Group            | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 AML Compliance Audit Group              | WLM S & P | 09035 | AML Compliance Audit             |
      | 09035 AML Compliance Audit Group              | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 NM QA Team Group                        | WLM S & P | 09035 | NM QA Team                       |
      | 09035 NM QA Team Group                        | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 NM Exclusion Approver Group             | WLM S & P | 09035 | NM Exclusion Approver            |
      | 09035 TF L1 Analyst Maker Group               | WLM TF    | 09035 | TF L1 Analyst Maker              |
      | 09035 TF L1 Analyst Maker Group               | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 TF L1 Analyst Checker Group             | WLM TF    | 09035 | TF L1 Analyst Checker            |
      | 09035 TF L1 Analyst Checker Group             | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 TF L1 Supervisor Group                  | WLM TF    | 09035 | TF L1 Supervisor                 |
      | 09035 TF L1 Supervisor Group                  | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 TF Compliance Audit Group               | WLM TF    | 09035 | TF Compliance Audit              |
      | 09035 TF Compliance Audit Group               | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 TF QA Team                              | WLM TF    | 09035 | TF QA Team                       |
      | 09035 TF QA Team                              | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 TF Competence Center Manager            | WLM TF    | 09035 | TF Competence Center Manager     |
      | 09035 NM L2 FIUAC HO Group                    | WLM S & P | 09035 | NM L2 FIUAC HO                   |
      | 09035 NM L2 FIUAC HO Group                    | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 NM L3 AML Officer Group                 | WLM S & P | 09035 | NM L3 AML Officer                |
      | 09035 NM L3 AML Officer Group                 | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 TF L2 FIUAC HO Maker Group              | WLM TF    | 09035 | TF L2 FIUAC HO Maker             |
      | 09035 TF L2 FIUAC HO Maker Group              | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 TF L2 FIUAC HO Checker Group            | WLM TF    | 09035 | TF L2 FIUAC HO Checker           |
      | 09035 TF L2 FIUAC HO Checker Group            | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 TF L1 Local AML Officer Maker Group     | WLM TF    | 09035 | TF L1 Local AML Officer Maker    |
      | 09035 TF L1 Local AML Officer Maker Group     | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 TF L1 Local AML Officer Checker Group   | WLM TF    | 09035 | TF L1 Local AML Officer Checker  |
      | 09035 TF L1 Local AML Officer Checker Group   | WLM       | 09035 | WLM Global Watchlist Access Role |
      | 09035 TF L3 AML Function Group                | WLM TF    | 09035 | TF L3 AML Function               |
      | 09035 TF L3 AML Function Group                | WLM       | 09035 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 14334 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 14334 NM L1 Analyst Maker Group               | WLM S & P | 14334 | NM L1 Analyst Maker              |
      | 14334 NM L1 Analyst Maker Group               | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 NM L1 Analyst Checker Group             | WLM S & P | 14334 | NM L1 Analyst Checker            |
      | 14334 NM L1 Analyst Checker Group             | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 NM L1 Local Analyst Maker Local Group   | WLM S & P | 14334 | NM L1 Local Analyst Maker        |
      | 14334 NM L1 Local Analyst Maker Local Group   | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 NM L1 Local Analyst Checker Local Group | WLM S & P | 14334 | NM L1 Local Analyst Checker      |
      | 14334 NM L1 Local Analyst Checker Local Group | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 NM L1 Supervisor Group                  | WLM S & P | 14334 | NM L1 Supervisor                 |
      | 14334 NM L1 Supervisor Group                  | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 NM L1 Local Supervisor Group            | WLM S & P | 14334 | NM L1 Supervisor                 |
      | 14334 NM L1 Local Supervisor Group            | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 AML Compliance Audit Group              | WLM S & P | 14334 | AML Compliance Audit             |
      | 14334 AML Compliance Audit Group              | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 NM QA Team Group                        | WLM S & P | 14334 | NM QA Team                       |
      | 14334 NM QA Team Group                        | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 NM Exclusion Approver Group             | WLM S & P | 14334 | NM Exclusion Approver            |
      | 14334 TF L1 Analyst Maker Group               | WLM TF    | 14334 | TF L1 Analyst Maker              |
      | 14334 TF L1 Analyst Maker Group               | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 TF L1 Analyst Checker Group             | WLM TF    | 14334 | TF L1 Analyst Checker            |
      | 14334 TF L1 Analyst Checker Group             | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 TF L1 Supervisor Group                  | WLM TF    | 14334 | TF L1 Supervisor                 |
      | 14334 TF L1 Supervisor Group                  | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 TF Compliance Audit Group               | WLM TF    | 14334 | TF Compliance Audit              |
      | 14334 TF Compliance Audit Group               | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 TF QA Team                              | WLM TF    | 14334 | TF QA Team                       |
      | 14334 TF QA Team                              | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 TF Competence Center Manager            | WLM TF    | 14334 | TF Competence Center Manager     |
      | 14334 NM L2 FIUAC HO Group                    | WLM S & P | 14334 | NM L2 FIUAC HO                   |
      | 14334 NM L2 FIUAC HO Group                    | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 NM L3 AML Officer Group                 | WLM S & P | 14334 | NM L3 AML Officer                |
      | 14334 NM L3 AML Officer Group                 | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 TF L2 FIUAC HO Maker Group              | WLM TF    | 14334 | TF L2 FIUAC HO Maker             |
      | 14334 TF L2 FIUAC HO Maker Group              | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 TF L2 FIUAC HO Checker Group            | WLM TF    | 14334 | TF L2 FIUAC HO Checker           |
      | 14334 TF L2 FIUAC HO Checker Group            | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 TF L1 Local AML Officer Maker Group     | WLM TF    | 14334 | TF L1 Local AML Officer Maker    |
      | 14334 TF L1 Local AML Officer Maker Group     | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 TF L1 Local AML Officer Checker Group   | WLM TF    | 14334 | TF L1 Local AML Officer Checker  |
      | 14334 TF L1 Local AML Officer Checker Group   | WLM       | 14334 | WLM Global Watchlist Access Role |
      | 14334 TF L3 AML Function Group                | WLM TF    | 14334 | TF L3 AML Function               |
      | 14334 TF L3 AML Function Group                | WLM       | 14334 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 05913 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 05913 NM L1 Analyst Maker Group               | WLM S & P | 05913 | NM L1 Analyst Maker               |
      | 05913 NM L1 Analyst Maker Group               | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 NM L1 Analyst Checker Group             | WLM S & P | 05913 | NM L1 Analyst Checker             |
      | 05913 NM L1 Analyst Checker Group             | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 NM L1 Local Analyst Maker Local Group   | WLM S & P | 05913 | NM L1 Local Analyst Maker         |
      | 05913 NM L1 Local Analyst Maker Local Group   | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 NM L1 Local Analyst Checker Local Group | WLM S & P | 05913 | NM L1 Local Analyst Checker       |
      | 05913 NM L1 Local Analyst Checker Local Group | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 NM L1 Supervisor Group                  | WLM S & P | 05913 | NM L1 Supervisor                  |
      | 05913 NM L1 Supervisor Group                  | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 NM L1 Local Supervisor Group            | WLM S & P | 05913 | NM L1 Supervisor                 |
      | 05913 NM L1 Local Supervisor Group            | WLM       | 05913 | WLM Global Watchlist Access Role |
      | 05913 AML Compliance Audit Group              | WLM S & P | 05913 | AML Compliance Audit              |
      | 05913 AML Compliance Audit Group              | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 NM QA Team Group                        | WLM S & P | 05913 | NM QA Team                        |
      | 05913 NM QA Team Group                        | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 NM Exclusion Approver Group             | WLM S & P | 05913 | NM Exclusion Approver             |
      | 05913 TF L1 Analyst Maker Group               | WLM TF    | 05913 | TF L1 Analyst Maker               |
      | 05913 TF L1 Analyst Maker Group               | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 TF L1 Analyst Checker Group             | WLM TF    | 05913 | TF L1 Analyst Checker             |
      | 05913 TF L1 Analyst Checker Group             | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 TF L1 Supervisor Group                  | WLM TF    | 05913 | TF L1 Supervisor                  |
      | 05913 TF L1 Supervisor Group                  | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 TF Compliance Audit Group               | WLM TF    | 05913 | TF Compliance Audit               |
      | 05913 TF Compliance Audit Group               | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 TF QA Team                              | WLM TF    | 05913 | TF QA Team                        |
      | 05913 TF QA Team                              | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 TF Competence Center Manager            | WLM TF    | 05913 | TF Competence Center Manager      |
      | 05913 NM L2 FIUAC HO Group                    | WLM S & P | 05913 | NM L2 FIUAC HO                    |
      | 05913 NM L2 FIUAC HO Group                    | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 NM L2 AML Officer Group                 | WLM S & P | 05913 | NM L2 AML Officer                 |
      | 05913 NM L2 AML Officer Group                 | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 NM L3 AML Officer Group                 | WLM S & P | 05913 | NM L3 AML Officer                 |
      | 05913 NM L3 AML Officer Group                 | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 TF L1 Local Analyst Maker Group         | WLM TF    | 05913 | TF L1 Local Analyst Maker         |
      | 05913 TF L1 Local Analyst Maker Group         | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 TF L1 Local Analyst Checker Group       | WLM TF    | 05913 | TF L1 Local Analyst Checker       |
      | 05913 TF L1 Local Analyst Checker Group       | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 TF L1 Local Supervisor Group            | WLM TF    | 05913 | TF L1 Local Supervisor            |
      | 05913 TF L1 Local Supervisor Group            | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 TF L2 Local Analyst (Maker) Group       | WLM TF    | 05913 | TF L2 Local Analyst (Maker)       |
      | 05913 TF L2 Local Analyst (Maker) Group       | WLM       | 05913 | WLM Global Watchlist Access Role  |
      | 05913 TF L2 Local AML Officer (Checker) Group | WLM TF    | 05913 | TF L2 Local AML Officer (Checker) |
      | 05913 TF L2 Local AML Officer (Checker) Group | WLM       | 05913 | WLM Global Watchlist Access Role  |


  Scenario: I check the groups configuration for 08684 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 08684 NM L1 Analyst Maker Group               | WLM S & P | 08684 | NM L1 Analyst Maker               |
      | 08684 NM L1 Analyst Maker Group               | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 NM L1 Analyst Checker Group             | WLM S & P | 08684 | NM L1 Analyst Checker             |
      | 08684 NM L1 Analyst Checker Group             | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 NM L1 Local Analyst Maker Local Group   | WLM S & P | 08684 | NM L1 Local Analyst Maker         |
      | 08684 NM L1 Local Analyst Maker Local Group   | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 NM L1 Local Analyst Checker Local Group | WLM S & P | 08684 | NM L1 Local Analyst Checker       |
      | 08684 NM L1 Local Analyst Checker Local Group | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 NM L1 Supervisor Group                  | WLM S & P | 08684 | NM L1 Supervisor                  |
      | 08684 NM L1 Supervisor Group                  | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 NM L1 Local Supervisor Group            | WLM S & P | 08684 | NM L1 Supervisor                 |
      | 08684 NM L1 Local Supervisor Group            | WLM       | 08684 | WLM Global Watchlist Access Role |
      | 08684 AML Compliance Audit Group              | WLM S & P | 08684 | AML Compliance Audit              |
      | 08684 AML Compliance Audit Group              | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 NM QA Team Group                        | WLM S & P | 08684 | NM QA Team                        |
      | 08684 NM QA Team Group                        | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 NM Exclusion Approver Group             | WLM S & P | 08684 | NM Exclusion Approver             |
      | 08684 TF L1 Analyst Maker Group               | WLM TF    | 08684 | TF L1 Analyst Maker               |
      | 08684 TF L1 Analyst Maker Group               | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 TF L1 Analyst Checker Group             | WLM TF    | 08684 | TF L1 Analyst Checker             |
      | 08684 TF L1 Analyst Checker Group             | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 TF L1 Supervisor Group                  | WLM TF    | 08684 | TF L1 Supervisor                  |
      | 08684 TF L1 Supervisor Group                  | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 TF Compliance Audit Group               | WLM TF    | 08684 | TF Compliance Audit               |
      | 08684 TF Compliance Audit Group               | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 TF QA Team                              | WLM TF    | 08684 | TF QA Team                        |
      | 08684 TF QA Team                              | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 TF Competence Center Manager            | WLM TF    | 08684 | TF Competence Center Manager      |
      | 08684 NM L2 FIUAC HO Group                    | WLM S & P | 08684 | NM L2 FIUAC HO                    |
      | 08684 NM L2 FIUAC HO Group                    | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 NM L2 AML Officer Group                 | WLM S & P | 08684 | NM L2 AML Officer                 |
      | 08684 NM L2 AML Officer Group                 | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 NM L3 AML Officer Group                 | WLM S & P | 08684 | NM L3 AML Officer                 |
      | 08684 NM L3 AML Officer Group                 | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 TF L1 Local Analyst Maker Group         | WLM TF    | 08684 | TF L1 Local Analyst Maker         |
      | 08684 TF L1 Local Analyst Maker Group         | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 TF L1 Local Analyst Checker Group       | WLM TF    | 08684 | TF L1 Local Analyst Checker       |
      | 08684 TF L1 Local Analyst Checker Group       | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 TF L1 Local Supervisor Group            | WLM TF    | 08684 | TF L1 Local Supervisor            |
      | 08684 TF L1 Local Supervisor Group            | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 TF L2 Local Analyst (Maker) Group       | WLM TF    | 08684 | TF L2 Local Analyst (Maker)       |
      | 08684 TF L2 Local Analyst (Maker) Group       | WLM       | 08684 | WLM Global Watchlist Access Role  |
      | 08684 TF L2 Local AML Officer (Checker) Group | WLM TF    | 08684 | TF L2 Local AML Officer (Checker) |
      | 08684 TF L2 Local AML Officer (Checker) Group | WLM       | 08684 | WLM Global Watchlist Access Role  |


  Scenario: I check the groups configuration for 08681 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 08681 NM L1 Analyst Maker Group               | WLM S & P | 08681 | NM L1 Analyst Maker               |
      | 08681 NM L1 Analyst Maker Group               | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 NM L1 Analyst Checker Group             | WLM S & P | 08681 | NM L1 Analyst Checker             |
      | 08681 NM L1 Analyst Checker Group             | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 NM L1 Local Analyst Maker Local Group   | WLM S & P | 08681 | NM L1 Local Analyst Maker         |
      | 08681 NM L1 Local Analyst Maker Local Group   | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 NM L1 Local Analyst Checker Local Group | WLM S & P | 08681 | NM L1 Local Analyst Checker       |
      | 08681 NM L1 Local Analyst Checker Local Group | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 NM L1 Supervisor Group                  | WLM S & P | 08681 | NM L1 Supervisor                  |
      | 08681 NM L1 Supervisor Group                  | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 NM L1 Local Supervisor Group            | WLM S & P | 08681 | NM L1 Supervisor                 |
      | 08681 NM L1 Local Supervisor Group            | WLM       | 08681 | WLM Global Watchlist Access Role |
      | 08681 AML Compliance Audit Group              | WLM S & P | 08681 | AML Compliance Audit              |
      | 08681 AML Compliance Audit Group              | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 NM QA Team Group                        | WLM S & P | 08681 | NM QA Team                        |
      | 08681 NM QA Team Group                        | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 NM Exclusion Approver Group             | WLM S & P | 08681 | NM Exclusion Approver             |
      | 08681 TF L1 Analyst Maker Group               | WLM TF    | 08681 | TF L1 Analyst Maker               |
      | 08681 TF L1 Analyst Maker Group               | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 TF L1 Analyst Checker Group             | WLM TF    | 08681 | TF L1 Analyst Checker             |
      | 08681 TF L1 Analyst Checker Group             | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 TF L1 Supervisor Group                  | WLM TF    | 08681 | TF L1 Supervisor                  |
      | 08681 TF L1 Supervisor Group                  | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 TF Compliance Audit Group               | WLM TF    | 08681 | TF Compliance Audit               |
      | 08681 TF Compliance Audit Group               | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 TF QA Team                              | WLM TF    | 08681 | TF QA Team                        |
      | 08681 TF QA Team                              | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 TF Competence Center Manager            | WLM TF    | 08681 | TF Competence Center Manager      |
      | 08681 NM L2 FIUAC HO Group                    | WLM S & P | 08681 | NM L2 FIUAC HO                    |
      | 08681 NM L2 FIUAC HO Group                    | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 NM L2 AML Officer Group                 | WLM S & P | 08681 | NM L2 AML Officer                 |
      | 08681 NM L2 AML Officer Group                 | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 NM L3 AML Officer Group                 | WLM S & P | 08681 | NM L3 AML Officer                 |
      | 08681 NM L3 AML Officer Group                 | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 TF L1 Local Analyst Maker Group         | WLM TF    | 08681 | TF L1 Local Analyst Maker         |
      | 08681 TF L1 Local Analyst Maker Group         | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 TF L1 Local Analyst Checker Group       | WLM TF    | 08681 | TF L1 Local Analyst Checker       |
      | 08681 TF L1 Local Analyst Checker Group       | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 TF L1 Local Supervisor Group            | WLM TF    | 08681 | TF L1 Local Supervisor            |
      | 08681 TF L1 Local Supervisor Group            | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 TF L2 Local Analyst (Maker) Group       | WLM TF    | 08681 | TF L2 Local Analyst (Maker)       |
      | 08681 TF L2 Local Analyst (Maker) Group       | WLM       | 08681 | WLM Global Watchlist Access Role  |
      | 08681 TF L2 Local AML Officer (Checker) Group | WLM TF    | 08681 | TF L2 Local AML Officer (Checker) |
      | 08681 TF L2 Local AML Officer (Checker) Group | WLM       | 08681 | WLM Global Watchlist Access Role  |


  Scenario: I check the groups configuration for 21644 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 21644 NM L1 Analyst Maker Group               | WLM S & P | 21644 | NM L1 Analyst Maker               |
      | 21644 NM L1 Analyst Maker Group               | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 NM L1 Analyst Checker Group             | WLM S & P | 21644 | NM L1 Analyst Checker             |
      | 21644 NM L1 Analyst Checker Group             | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 NM L1 Local Analyst Maker Local Group   | WLM S & P | 21644 | NM L1 Local Analyst Maker         |
      | 21644 NM L1 Local Analyst Maker Local Group   | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 NM L1 Local Analyst Checker Local Group | WLM S & P | 21644 | NM L1 Local Analyst Checker       |
      | 21644 NM L1 Local Analyst Checker Local Group | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 NM L1 Supervisor Group                  | WLM S & P | 21644 | NM L1 Supervisor                  |
      | 21644 NM L1 Supervisor Group                  | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 NM L1 Local Supervisor Group            | WLM S & P | 21644 | NM L1 Supervisor                 |
      | 21644 NM L1 Local Supervisor Group            | WLM       | 21644 | WLM Global Watchlist Access Role |
      | 21644 AML Compliance Audit Group              | WLM S & P | 21644 | AML Compliance Audit              |
      | 21644 AML Compliance Audit Group              | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 NM QA Team Group                        | WLM S & P | 21644 | NM QA Team                        |
      | 21644 NM QA Team Group                        | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 NM Exclusion Approver Group             | WLM S & P | 21644 | NM Exclusion Approver             |
      | 21644 TF L1 Analyst Maker Group               | WLM TF    | 21644 | TF L1 Analyst Maker               |
      | 21644 TF L1 Analyst Maker Group               | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 TF L1 Analyst Checker Group             | WLM TF    | 21644 | TF L1 Analyst Checker             |
      | 21644 TF L1 Analyst Checker Group             | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 TF L1 Supervisor Group                  | WLM TF    | 21644 | TF L1 Supervisor                  |
      | 21644 TF L1 Supervisor Group                  | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 TF Compliance Audit Group               | WLM TF    | 21644 | TF Compliance Audit               |
      | 21644 TF Compliance Audit Group               | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 TF QA Team                              | WLM TF    | 21644 | TF QA Team                        |
      | 21644 TF QA Team                              | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 TF Competence Center Manager            | WLM TF    | 21644 | TF Competence Center Manager      |
      | 21644 NM L2 FIUAC HO Group                    | WLM S & P | 21644 | NM L2 FIUAC HO                    |
      | 21644 NM L2 FIUAC HO Group                    | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 NM L2 AML Officer Group                 | WLM S & P | 21644 | NM L2 AML Officer                 |
      | 21644 NM L2 AML Officer Group                 | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 NM L3 AML Officer Group                 | WLM S & P | 21644 | NM L3 AML Officer                 |
      | 21644 NM L3 AML Officer Group                 | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 TF L1 Local Analyst Maker Group         | WLM TF    | 21644 | TF L1 Local Analyst Maker         |
      | 21644 TF L1 Local Analyst Maker Group         | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 TF L1 Local Analyst Checker Group       | WLM TF    | 21644 | TF L1 Local Analyst Checker       |
      | 21644 TF L1 Local Analyst Checker Group       | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 TF L1 Local Supervisor Group            | WLM TF    | 21644 | TF L1 Local Supervisor            |
      | 21644 TF L1 Local Supervisor Group            | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 TF L2 Local Analyst (Maker) Group       | WLM TF    | 21644 | TF L2 Local Analyst (Maker)       |
      | 21644 TF L2 Local Analyst (Maker) Group       | WLM       | 21644 | WLM Global Watchlist Access Role  |
      | 21644 TF L2 Local AML Officer (Checker) Group | WLM TF    | 21644 | TF L2 Local AML Officer (Checker) |
      | 21644 TF L2 Local AML Officer (Checker) Group | WLM       | 21644 | WLM Global Watchlist Access Role  |


  Scenario: I check the groups configuration for 08683 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 08683 NM L1 Analyst Maker Group               | WLM S & P | 08683 | NM L1 Analyst Maker               |
      | 08683 NM L1 Analyst Maker Group               | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 NM L1 Analyst Checker Group             | WLM S & P | 08683 | NM L1 Analyst Checker             |
      | 08683 NM L1 Analyst Checker Group             | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 NM L1 Local Analyst Maker Local Group   | WLM S & P | 08683 | NM L1 Local Analyst Maker         |
      | 08683 NM L1 Local Analyst Maker Local Group   | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 NM L1 Local Analyst Checker Local Group | WLM S & P | 08683 | NM L1 Local Analyst Checker       |
      | 08683 NM L1 Local Analyst Checker Local Group | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 NM L1 Supervisor Group                  | WLM S & P | 08683 | NM L1 Supervisor                  |
      | 08683 NM L1 Supervisor Group                  | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 NM L1 Local Supervisor Group            | WLM S & P | 08683 | NM L1 Supervisor                 |
      | 08683 NM L1 Local Supervisor Group            | WLM       | 08683 | WLM Global Watchlist Access Role |
      | 08683 AML Compliance Audit Group              | WLM S & P | 08683 | AML Compliance Audit              |
      | 08683 AML Compliance Audit Group              | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 NM QA Team Group                        | WLM S & P | 08683 | NM QA Team                        |
      | 08683 NM QA Team Group                        | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 NM Exclusion Approver Group             | WLM S & P | 08683 | NM Exclusion Approver             |
      | 08683 TF L1 Analyst Maker Group               | WLM TF    | 08683 | TF L1 Analyst Maker               |
      | 08683 TF L1 Analyst Maker Group               | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 TF L1 Analyst Checker Group             | WLM TF    | 08683 | TF L1 Analyst Checker             |
      | 08683 TF L1 Analyst Checker Group             | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 TF L1 Supervisor Group                  | WLM TF    | 08683 | TF L1 Supervisor                  |
      | 08683 TF L1 Supervisor Group                  | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 TF Compliance Audit Group               | WLM TF    | 08683 | TF Compliance Audit               |
      | 08683 TF Compliance Audit Group               | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 TF QA Team                              | WLM TF    | 08683 | TF QA Team                        |
      | 08683 TF QA Team                              | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 TF Competence Center Manager            | WLM TF    | 08683 | TF Competence Center Manager      |
      | 08683 NM L2 FIUAC HO Group                    | WLM S & P | 08683 | NM L2 FIUAC HO                    |
      | 08683 NM L2 FIUAC HO Group                    | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 NM L2 AML Officer Group                 | WLM S & P | 08683 | NM L2 AML Officer                 |
      | 08683 NM L2 AML Officer Group                 | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 NM L3 AML Officer Group                 | WLM S & P | 08683 | NM L3 AML Officer                 |
      | 08683 NM L3 AML Officer Group                 | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 TF L1 Local Analyst Maker Group         | WLM TF    | 08683 | TF L1 Local Analyst Maker         |
      | 08683 TF L1 Local Analyst Maker Group         | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 TF L1 Local Analyst Checker Group       | WLM TF    | 08683 | TF L1 Local Analyst Checker       |
      | 08683 TF L1 Local Analyst Checker Group       | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 TF L1 Local Supervisor Group            | WLM TF    | 08683 | TF L1 Local Supervisor            |
      | 08683 TF L1 Local Supervisor Group            | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 TF L2 Local Analyst (Maker) Group       | WLM TF    | 08683 | TF L2 Local Analyst (Maker)       |
      | 08683 TF L2 Local Analyst (Maker) Group       | WLM       | 08683 | WLM Global Watchlist Access Role  |
      | 08683 TF L2 Local AML Officer (Checker) Group | WLM TF    | 08683 | TF L2 Local AML Officer (Checker) |
      | 08683 TF L2 Local AML Officer (Checker) Group | WLM       | 08683 | WLM Global Watchlist Access Role  |


  Scenario: I check the groups configuration for 36865 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 36865 NM L1 Analyst Maker Group               | WLM S & P | 36865 | NM L1 Analyst Maker              |
      | 36865 NM L1 Analyst Maker Group               | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 NM L1 Analyst Checker Group             | WLM S & P | 36865 | NM L1 Analyst Checker            |
      | 36865 NM L1 Analyst Checker Group             | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 NM L1 Local Analyst Maker Local Group   | WLM S & P | 36865 | NM L1 Local Analyst Maker        |
      | 36865 NM L1 Local Analyst Maker Local Group   | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 NM L1 Local Analyst Checker Local Group | WLM S & P | 36865 | NM L1 Local Analyst Checker      |
      | 36865 NM L1 Local Analyst Checker Local Group | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 NM L1 Supervisor Group                  | WLM S & P | 36865 | NM L1 Supervisor                 |
      | 36865 NM L1 Supervisor Group                  | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 NM L1 Local Supervisor Group            | WLM S & P | 36865 | NM L1 Supervisor                 |
      | 36865 NM L1 Local Supervisor Group            | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 AML Compliance Audit Group              | WLM S & P | 36865 | AML Compliance Audit             |
      | 36865 AML Compliance Audit Group              | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 NM QA Team Group                        | WLM S & P | 36865 | NM QA Team                       |
      | 36865 NM QA Team Group                        | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 NM Exclusion Approver Group             | WLM S & P | 36865 | NM Exclusion Approver            |
      | 36865 TF L1 Analyst Maker Group               | WLM TF    | 36865 | TF L1 Analyst Maker              |
      | 36865 TF L1 Analyst Maker Group               | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 TF L1 Analyst Checker Group             | WLM TF    | 36865 | TF L1 Analyst Checker            |
      | 36865 TF L1 Analyst Checker Group             | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 TF L1 Supervisor Group                  | WLM TF    | 36865 | TF L1 Supervisor                 |
      | 36865 TF L1 Supervisor Group                  | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 TF Compliance Audit Group               | WLM TF    | 36865 | TF Compliance Audit              |
      | 36865 TF Compliance Audit Group               | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 TF QA Team                              | WLM TF    | 36865 | TF QA Team                       |
      | 36865 TF QA Team                              | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 TF Competence Center Manager            | WLM TF    | 36865 | TF Competence Center Manager     |
      | 36865 NM L2 FIUAC HO Group                    | WLM S & P | 36865 | NM L2 FIUAC HO                   |
      | 36865 NM L2 FIUAC HO Group                    | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 NM L3 AML Officer Group                 | WLM S & P | 36865 | NM L3 AML Officer                |
      | 36865 NM L3 AML Officer Group                 | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 TF L2 FIUAC HO Maker Group              | WLM TF    | 36865 | TF L2 FIUAC HO Maker             |
      | 36865 TF L2 FIUAC HO Maker Group              | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 TF L2 FIUAC HO Checker Group            | WLM TF    | 36865 | TF L2 FIUAC HO Checker           |
      | 36865 TF L2 FIUAC HO Checker Group            | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 TF L1 Local AML Officer Maker Group     | WLM TF    | 36865 | TF L1 Local AML Officer Maker    |
      | 36865 TF L1 Local AML Officer Maker Group     | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 TF L1 Local AML Officer Checker Group   | WLM TF    | 36865 | TF L1 Local AML Officer Checker  |
      | 36865 TF L1 Local AML Officer Checker Group   | WLM       | 36865 | WLM Global Watchlist Access Role |
      | 36865 TF L3 AML Function Group                | WLM TF    | 36865 | TF L3 AML Function               |
      | 36865 TF L3 AML Function Group                | WLM       | 36865 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 80094 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 80094 NM L1 Analyst Maker Group               | WLM S & P | 80094 | NM L1 Analyst Maker              |
      | 80094 NM L1 Analyst Maker Group               | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 NM L1 Analyst Checker Group             | WLM S & P | 80094 | NM L1 Analyst Checker            |
      | 80094 NM L1 Analyst Checker Group             | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 NM L1 Local Analyst Maker Local Group   | WLM S & P | 80094 | NM L1 Local Analyst Maker        |
      | 80094 NM L1 Local Analyst Maker Local Group   | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 NM L1 Local Analyst Checker Local Group | WLM S & P | 80094 | NM L1 Local Analyst Checker      |
      | 80094 NM L1 Local Analyst Checker Local Group | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 NM L1 Supervisor Group                  | WLM S & P | 80094 | NM L1 Supervisor                 |
      | 80094 NM L1 Supervisor Group                  | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 NM L1 Local Supervisor Group            | WLM S & P | 80094 | NM L1 Supervisor                 |
      | 80094 NM L1 Local Supervisor Group            | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 AML Compliance Audit Group              | WLM S & P | 80094 | AML Compliance Audit             |
      | 80094 AML Compliance Audit Group              | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 NM QA Team Group                        | WLM S & P | 80094 | NM QA Team                       |
      | 80094 NM QA Team Group                        | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 NM Exclusion Approver Group             | WLM S & P | 80094 | NM Exclusion Approver            |
      | 80094 TF L1 Analyst Maker Group               | WLM TF    | 80094 | TF L1 Analyst Maker              |
      | 80094 TF L1 Analyst Maker Group               | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 TF L1 Analyst Checker Group             | WLM TF    | 80094 | TF L1 Analyst Checker            |
      | 80094 TF L1 Analyst Checker Group             | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 TF L1 Supervisor Group                  | WLM TF    | 80094 | TF L1 Supervisor                 |
      | 80094 TF L1 Supervisor Group                  | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 TF Compliance Audit Group               | WLM TF    | 80094 | TF Compliance Audit              |
      | 80094 TF Compliance Audit Group               | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 TF QA Team                              | WLM TF    | 80094 | TF QA Team                       |
      | 80094 TF QA Team                              | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 TF Competence Center Manager            | WLM TF    | 80094 | TF Competence Center Manager     |
      | 80094 NM L2 FIUAC HO Group                    | WLM S & P | 80094 | NM L2 FIUAC HO                   |
      | 80094 NM L2 FIUAC HO Group                    | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 NM L3 AML Officer Group                 | WLM S & P | 80094 | NM L3 AML Officer                |
      | 80094 NM L3 AML Officer Group                 | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 TF L2 FIUAC HO Maker Group              | WLM TF    | 80094 | TF L2 FIUAC HO Maker             |
      | 80094 TF L2 FIUAC HO Maker Group              | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 TF L2 FIUAC HO Checker Group            | WLM TF    | 80094 | TF L2 FIUAC HO Checker           |
      | 80094 TF L2 FIUAC HO Checker Group            | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 TF L1 Local AML Officer Maker Group     | WLM TF    | 80094 | TF L1 Local AML Officer Maker    |
      | 80094 TF L1 Local AML Officer Maker Group     | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 TF L1 Local AML Officer Checker Group   | WLM TF    | 80094 | TF L1 Local AML Officer Checker  |
      | 80094 TF L1 Local AML Officer Checker Group   | WLM       | 80094 | WLM Global Watchlist Access Role |
      | 80094 TF L3 AML Function Group                | WLM TF    | 80094 | TF L3 AML Function               |
      | 80094 TF L3 AML Function Group                | WLM       | 80094 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 00038 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 00038 TF L1 Analyst Maker Group             | WLM TF | 00038 | TF L1 Analyst Maker              |
      | 00038 TF L1 Analyst Maker Group             | WLM    | 00038 | WLM Global Watchlist Access Role |
      | 00038 TF L1 Analyst Checker Group           | WLM TF | 00038 | TF L1 Analyst Checker            |
      | 00038 TF L1 Analyst Checker Group           | WLM    | 00038 | WLM Global Watchlist Access Role |
      | 00038 TF L1 Supervisor Group                | WLM TF | 00038 | TF L1 Supervisor                 |
      | 00038 TF L1 Supervisor Group                | WLM    | 00038 | WLM Global Watchlist Access Role |
      | 00038 TF Compliance Audit Group             | WLM TF | 00038 | TF Compliance Audit              |
      | 00038 TF Compliance Audit Group             | WLM    | 00038 | WLM Global Watchlist Access Role |
      | 00038 TF QA Team                            | WLM TF | 00038 | TF QA Team                       |
      | 00038 TF QA Team                            | WLM    | 00038 | WLM Global Watchlist Access Role |
      | 00038 TF Competence Center Manager          | WLM TF | 00038 | TF Competence Center Manager     |
      | 00038 TF L2 FIUAC HO Maker Group            | WLM TF | 00038 | TF L2 FIUAC HO Maker             |
      | 00038 TF L2 FIUAC HO Maker Group            | WLM    | 00038 | WLM Global Watchlist Access Role |
      | 00038 TF L2 FIUAC HO Checker Group          | WLM TF | 00038 | TF L2 FIUAC HO Checker           |
      | 00038 TF L2 FIUAC HO Checker Group          | WLM    | 00038 | WLM Global Watchlist Access Role |
      | 00038 TF L1 Local AML Officer Maker Group   | WLM TF | 00038 | TF L1 Local AML Officer Maker    |
      | 00038 TF L1 Local AML Officer Maker Group   | WLM    | 00038 | WLM Global Watchlist Access Role |
      | 00038 TF L1 Local AML Officer Checker Group | WLM TF | 00038 | TF L1 Local AML Officer Checker  |
      | 00038 TF L1 Local AML Officer Checker Group | WLM    | 00038 | WLM Global Watchlist Access Role |
      | 00038 TF L3 AML Function Group              | WLM TF | 00038 | TF L3 AML Function               |
      | 00038 TF L3 AML Function Group              | WLM    | 00038 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 80030 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 80030 TF L1 Analyst Maker Group             | WLM TF | 80030 | TF L1 Analyst Maker              |
      | 80030 TF L1 Analyst Maker Group             | WLM    | 80030 | WLM Global Watchlist Access Role |
      | 80030 TF L1 Analyst Checker Group           | WLM TF | 80030 | TF L1 Analyst Checker            |
      | 80030 TF L1 Analyst Checker Group           | WLM    | 80030 | WLM Global Watchlist Access Role |
      | 80030 TF L1 Supervisor Group                | WLM TF | 80030 | TF L1 Supervisor                 |
      | 80030 TF L1 Supervisor Group                | WLM    | 80030 | WLM Global Watchlist Access Role |
      | 80030 TF Compliance Audit Group             | WLM TF | 80030 | TF Compliance Audit              |
      | 80030 TF Compliance Audit Group             | WLM    | 80030 | WLM Global Watchlist Access Role |
      | 80030 TF QA Team                            | WLM TF | 80030 | TF QA Team                       |
      | 80030 TF QA Team                            | WLM    | 80030 | WLM Global Watchlist Access Role |
      | 80030 TF Competence Center Manager          | WLM TF | 80030 | TF Competence Center Manager     |
      | 80030 TF L2 FIUAC HO Maker Group            | WLM TF | 80030 | TF L2 FIUAC HO Maker             |
      | 80030 TF L2 FIUAC HO Maker Group            | WLM    | 80030 | WLM Global Watchlist Access Role |
      | 80030 TF L2 FIUAC HO Checker Group          | WLM TF | 80030 | TF L2 FIUAC HO Checker           |
      | 80030 TF L2 FIUAC HO Checker Group          | WLM    | 80030 | WLM Global Watchlist Access Role |
      | 80030 TF L1 Local AML Officer Maker Group   | WLM TF | 80030 | TF L1 Local AML Officer Maker    |
      | 80030 TF L1 Local AML Officer Maker Group   | WLM    | 80030 | WLM Global Watchlist Access Role |
      | 80030 TF L1 Local AML Officer Checker Group | WLM TF | 80030 | TF L1 Local AML Officer Checker  |
      | 80030 TF L1 Local AML Officer Checker Group | WLM    | 80030 | WLM Global Watchlist Access Role |
      | 80030 TF L3 AML Function Group              | WLM TF | 80030 | TF L3 AML Function               |
      | 80030 TF L3 AML Function Group              | WLM    | 80030 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 80031 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 80031 TF L1 Analyst Maker Group             | WLM TF | 80031 | TF L1 Analyst Maker              |
      | 80031 TF L1 Analyst Maker Group             | WLM    | 80031 | WLM Global Watchlist Access Role |
      | 80031 TF L1 Analyst Checker Group           | WLM TF | 80031 | TF L1 Analyst Checker            |
      | 80031 TF L1 Analyst Checker Group           | WLM    | 80031 | WLM Global Watchlist Access Role |
      | 80031 TF L1 Supervisor Group                | WLM TF | 80031 | TF L1 Supervisor                 |
      | 80031 TF L1 Supervisor Group                | WLM    | 80031 | WLM Global Watchlist Access Role |
      | 80031 TF Compliance Audit Group             | WLM TF | 80031 | TF Compliance Audit              |
      | 80031 TF Compliance Audit Group             | WLM    | 80031 | WLM Global Watchlist Access Role |
      | 80031 TF QA Team                            | WLM TF | 80031 | TF QA Team                       |
      | 80031 TF QA Team                            | WLM    | 80031 | WLM Global Watchlist Access Role |
      | 80031 TF Competence Center Manager          | WLM TF | 80031 | TF Competence Center Manager     |
      | 80031 TF L2 FIUAC HO Maker Group            | WLM TF | 80031 | TF L2 FIUAC HO Maker             |
      | 80031 TF L2 FIUAC HO Maker Group            | WLM    | 80031 | WLM Global Watchlist Access Role |
      | 80031 TF L2 FIUAC HO Checker Group          | WLM TF | 80031 | TF L2 FIUAC HO Checker           |
      | 80031 TF L2 FIUAC HO Checker Group          | WLM    | 80031 | WLM Global Watchlist Access Role |
      | 80031 TF L1 Local AML Officer Maker Group   | WLM TF | 80031 | TF L1 Local AML Officer Maker    |
      | 80031 TF L1 Local AML Officer Maker Group   | WLM    | 80031 | WLM Global Watchlist Access Role |
      | 80031 TF L1 Local AML Officer Checker Group | WLM TF | 80031 | TF L1 Local AML Officer Checker  |
      | 80031 TF L1 Local AML Officer Checker Group | WLM    | 80031 | WLM Global Watchlist Access Role |
      | 80031 TF L3 AML Function Group              | WLM TF | 80031 | TF L3 AML Function               |
      | 80031 TF L3 AML Function Group              | WLM    | 80031 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 80023 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 80023 TF L1 Analyst Maker Group             | WLM TF | 80023 | TF L1 Analyst Maker              |
      | 80023 TF L1 Analyst Maker Group             | WLM    | 80023 | WLM Global Watchlist Access Role |
      | 80023 TF L1 Analyst Checker Group           | WLM TF | 80023 | TF L1 Analyst Checker            |
      | 80023 TF L1 Analyst Checker Group           | WLM    | 80023 | WLM Global Watchlist Access Role |
      | 80023 TF L1 Supervisor Group                | WLM TF | 80023 | TF L1 Supervisor                 |
      | 80023 TF L1 Supervisor Group                | WLM    | 80023 | WLM Global Watchlist Access Role |
      | 80023 TF Compliance Audit Group             | WLM TF | 80023 | TF Compliance Audit              |
      | 80023 TF Compliance Audit Group             | WLM    | 80023 | WLM Global Watchlist Access Role |
      | 80023 TF QA Team                            | WLM TF | 80023 | TF QA Team                       |
      | 80023 TF QA Team                            | WLM    | 80023 | WLM Global Watchlist Access Role |
      | 80023 TF Competence Center Manager          | WLM TF | 80023 | TF Competence Center Manager     |
      | 80023 TF L2 FIUAC HO Maker Group            | WLM TF | 80023 | TF L2 FIUAC HO Maker             |
      | 80023 TF L2 FIUAC HO Maker Group            | WLM    | 80023 | WLM Global Watchlist Access Role |
      | 80023 TF L2 FIUAC HO Checker Group          | WLM TF | 80023 | TF L2 FIUAC HO Checker           |
      | 80023 TF L2 FIUAC HO Checker Group          | WLM    | 80023 | WLM Global Watchlist Access Role |
      | 80023 TF L1 Local AML Officer Maker Group   | WLM TF | 80023 | TF L1 Local AML Officer Maker    |
      | 80023 TF L1 Local AML Officer Maker Group   | WLM    | 80023 | WLM Global Watchlist Access Role |
      | 80023 TF L1 Local AML Officer Checker Group | WLM TF | 80023 | TF L1 Local AML Officer Checker  |
      | 80023 TF L1 Local AML Officer Checker Group | WLM    | 80023 | WLM Global Watchlist Access Role |
      | 80023 TF L3 AML Function Group              | WLM TF | 80023 | TF L3 AML Function               |
      | 80023 TF L3 AML Function Group              | WLM    | 80023 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 80007 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 80007 TF L1 Analyst Maker Group             | WLM TF | 80007 | TF L1 Analyst Maker              |
      | 80007 TF L1 Analyst Maker Group             | WLM    | 80007 | WLM Global Watchlist Access Role |
      | 80007 TF L1 Analyst Checker Group           | WLM TF | 80007 | TF L1 Analyst Checker            |
      | 80007 TF L1 Analyst Checker Group           | WLM    | 80007 | WLM Global Watchlist Access Role |
      | 80007 TF L1 Supervisor Group                | WLM TF | 80007 | TF L1 Supervisor                 |
      | 80007 TF L1 Supervisor Group                | WLM    | 80007 | WLM Global Watchlist Access Role |
      | 80007 TF Compliance Audit Group             | WLM TF | 80007 | TF Compliance Audit              |
      | 80007 TF Compliance Audit Group             | WLM    | 80007 | WLM Global Watchlist Access Role |
      | 80007 TF QA Team                            | WLM TF | 80007 | TF QA Team                       |
      | 80007 TF QA Team                            | WLM    | 80007 | WLM Global Watchlist Access Role |
      | 80007 TF Competence Center Manager          | WLM TF | 80007 | TF Competence Center Manager     |
      | 80007 TF L2 FIUAC HO Maker Group            | WLM TF | 80007 | TF L2 FIUAC HO Maker             |
      | 80007 TF L2 FIUAC HO Maker Group            | WLM    | 80007 | WLM Global Watchlist Access Role |
      | 80007 TF L2 FIUAC HO Checker Group          | WLM TF | 80007 | TF L2 FIUAC HO Checker           |
      | 80007 TF L2 FIUAC HO Checker Group          | WLM    | 80007 | WLM Global Watchlist Access Role |
      | 80007 TF L1 Local AML Officer Maker Group   | WLM TF | 80007 | TF L1 Local AML Officer Maker    |
      | 80007 TF L1 Local AML Officer Maker Group   | WLM    | 80007 | WLM Global Watchlist Access Role |
      | 80007 TF L1 Local AML Officer Checker Group | WLM TF | 80007 | TF L1 Local AML Officer Checker  |
      | 80007 TF L1 Local AML Officer Checker Group | WLM    | 80007 | WLM Global Watchlist Access Role |
      | 80007 TF L3 AML Function Group              | WLM TF | 80007 | TF L3 AML Function               |
      | 80007 TF L3 AML Function Group              | WLM    | 80007 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 80026 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 80026 TF L1 Analyst Maker Group             | WLM TF | 80026 | TF L1 Analyst Maker              |
      | 80026 TF L1 Analyst Maker Group             | WLM    | 80026 | WLM Global Watchlist Access Role |
      | 80026 TF L1 Analyst Checker Group           | WLM TF | 80026 | TF L1 Analyst Checker            |
      | 80026 TF L1 Analyst Checker Group           | WLM    | 80026 | WLM Global Watchlist Access Role |
      | 80026 TF L1 Supervisor Group                | WLM TF | 80026 | TF L1 Supervisor                 |
      | 80026 TF L1 Supervisor Group                | WLM    | 80026 | WLM Global Watchlist Access Role |
      | 80026 TF Compliance Audit Group             | WLM TF | 80026 | TF Compliance Audit              |
      | 80026 TF Compliance Audit Group             | WLM    | 80026 | WLM Global Watchlist Access Role |
      | 80026 TF QA Team                            | WLM TF | 80026 | TF QA Team                       |
      | 80026 TF QA Team                            | WLM    | 80026 | WLM Global Watchlist Access Role |
      | 80026 TF Competence Center Manager          | WLM TF | 80026 | TF Competence Center Manager     |
      | 80026 TF L2 FIUAC HO Maker Group            | WLM TF | 80026 | TF L2 FIUAC HO Maker             |
      | 80026 TF L2 FIUAC HO Maker Group            | WLM    | 80026 | WLM Global Watchlist Access Role |
      | 80026 TF L2 FIUAC HO Checker Group          | WLM TF | 80026 | TF L2 FIUAC HO Checker           |
      | 80026 TF L2 FIUAC HO Checker Group          | WLM    | 80026 | WLM Global Watchlist Access Role |
      | 80026 TF L1 Local AML Officer Maker Group   | WLM TF | 80026 | TF L1 Local AML Officer Maker    |
      | 80026 TF L1 Local AML Officer Maker Group   | WLM    | 80026 | WLM Global Watchlist Access Role |
      | 80026 TF L1 Local AML Officer Checker Group | WLM TF | 80026 | TF L1 Local AML Officer Checker  |
      | 80026 TF L1 Local AML Officer Checker Group | WLM    | 80026 | WLM Global Watchlist Access Role |
      | 80026 TF L3 AML Function Group              | WLM TF | 80026 | TF L3 AML Function               |
      | 80026 TF L3 AML Function Group              | WLM    | 80026 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 00037 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 00037 TF L1 Analyst Maker Group             | WLM TF | 00037 | TF L1 Analyst Maker              |
      | 00037 TF L1 Analyst Maker Group             | WLM    | 00037 | WLM Global Watchlist Access Role |
      | 00037 TF L1 Analyst Checker Group           | WLM TF | 00037 | TF L1 Analyst Checker            |
      | 00037 TF L1 Analyst Checker Group           | WLM    | 00037 | WLM Global Watchlist Access Role |
      | 00037 TF L1 Supervisor Group                | WLM TF | 00037 | TF L1 Supervisor                 |
      | 00037 TF L1 Supervisor Group                | WLM    | 00037 | WLM Global Watchlist Access Role |
      | 00037 TF Compliance Audit Group             | WLM TF | 00037 | TF Compliance Audit              |
      | 00037 TF Compliance Audit Group             | WLM    | 00037 | WLM Global Watchlist Access Role |
      | 00037 TF QA Team                            | WLM TF | 00037 | TF QA Team                       |
      | 00037 TF QA Team                            | WLM    | 00037 | WLM Global Watchlist Access Role |
      | 00037 TF Competence Center Manager          | WLM TF | 00037 | TF Competence Center Manager     |
      | 00037 TF L2 FIUAC HO Maker Group            | WLM TF | 00037 | TF L2 FIUAC HO Maker             |
      | 00037 TF L2 FIUAC HO Maker Group            | WLM    | 00037 | WLM Global Watchlist Access Role |
      | 00037 TF L2 FIUAC HO Checker Group          | WLM TF | 00037 | TF L2 FIUAC HO Checker           |
      | 00037 TF L2 FIUAC HO Checker Group          | WLM    | 00037 | WLM Global Watchlist Access Role |
      | 00037 TF L1 Local AML Officer Maker Group   | WLM TF | 00037 | TF L1 Local AML Officer Maker    |
      | 00037 TF L1 Local AML Officer Maker Group   | WLM    | 00037 | WLM Global Watchlist Access Role |
      | 00037 TF L1 Local AML Officer Checker Group | WLM TF | 00037 | TF L1 Local AML Officer Checker  |
      | 00037 TF L1 Local AML Officer Checker Group | WLM    | 00037 | WLM Global Watchlist Access Role |
      | 00037 TF L3 AML Function Group              | WLM TF | 00037 | TF L3 AML Function               |
      | 00037 TF L3 AML Function Group              | WLM    | 00037 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 80032 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 80032 TF L1 Analyst Maker Group             | WLM TF | 80032 | TF L1 Analyst Maker              |
      | 80032 TF L1 Analyst Maker Group             | WLM    | 80032 | WLM Global Watchlist Access Role |
      | 80032 TF L1 Analyst Checker Group           | WLM TF | 80032 | TF L1 Analyst Checker            |
      | 80032 TF L1 Analyst Checker Group           | WLM    | 80032 | WLM Global Watchlist Access Role |
      | 80032 TF L1 Supervisor Group                | WLM TF | 80032 | TF L1 Supervisor                 |
      | 80032 TF L1 Supervisor Group                | WLM    | 80032 | WLM Global Watchlist Access Role |
      | 80032 TF Compliance Audit Group             | WLM TF | 80032 | TF Compliance Audit              |
      | 80032 TF Compliance Audit Group             | WLM    | 80032 | WLM Global Watchlist Access Role |
      | 80032 TF QA Team                            | WLM TF | 80032 | TF QA Team                       |
      | 80032 TF QA Team                            | WLM    | 80032 | WLM Global Watchlist Access Role |
      | 80032 TF Competence Center Manager          | WLM TF | 80032 | TF Competence Center Manager     |
      | 80032 TF L2 FIUAC HO Maker Group            | WLM TF | 80032 | TF L2 FIUAC HO Maker             |
      | 80032 TF L2 FIUAC HO Maker Group            | WLM    | 80032 | WLM Global Watchlist Access Role |
      | 80032 TF L2 FIUAC HO Checker Group          | WLM TF | 80032 | TF L2 FIUAC HO Checker           |
      | 80032 TF L2 FIUAC HO Checker Group          | WLM    | 80032 | WLM Global Watchlist Access Role |
      | 80032 TF L1 Local AML Officer Maker Group   | WLM TF | 80032 | TF L1 Local AML Officer Maker    |
      | 80032 TF L1 Local AML Officer Maker Group   | WLM    | 80032 | WLM Global Watchlist Access Role |
      | 80032 TF L1 Local AML Officer Checker Group | WLM TF | 80032 | TF L1 Local AML Officer Checker  |
      | 80032 TF L1 Local AML Officer Checker Group | WLM    | 80032 | WLM Global Watchlist Access Role |
      | 80032 TF L3 AML Function Group              | WLM TF | 80032 | TF L3 AML Function               |
      | 80032 TF L3 AML Function Group              | WLM    | 80032 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 00035 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 00035 TF L1 Analyst Maker Group             | WLM TF | 00035 | TF L1 Analyst Maker              |
      | 00035 TF L1 Analyst Maker Group             | WLM    | 00035 | WLM Global Watchlist Access Role |
      | 00035 TF L1 Analyst Checker Group           | WLM TF | 00035 | TF L1 Analyst Checker            |
      | 00035 TF L1 Analyst Checker Group           | WLM    | 00035 | WLM Global Watchlist Access Role |
      | 00035 TF L1 Supervisor Group                | WLM TF | 00035 | TF L1 Supervisor                 |
      | 00035 TF L1 Supervisor Group                | WLM    | 00035 | WLM Global Watchlist Access Role |
      | 00035 TF Compliance Audit Group             | WLM TF | 00035 | TF Compliance Audit              |
      | 00035 TF Compliance Audit Group             | WLM    | 00035 | WLM Global Watchlist Access Role |
      | 00035 TF QA Team                            | WLM TF | 00035 | TF QA Team                       |
      | 00035 TF QA Team                            | WLM    | 00035 | WLM Global Watchlist Access Role |
      | 00035 TF Competence Center Manager          | WLM TF | 00035 | TF Competence Center Manager     |
      | 00035 TF L2 FIUAC HO Maker Group            | WLM TF | 00035 | TF L2 FIUAC HO Maker             |
      | 00035 TF L2 FIUAC HO Maker Group            | WLM    | 00035 | WLM Global Watchlist Access Role |
      | 00035 TF L2 FIUAC HO Checker Group          | WLM TF | 00035 | TF L2 FIUAC HO Checker           |
      | 00035 TF L2 FIUAC HO Checker Group          | WLM    | 00035 | WLM Global Watchlist Access Role |
      | 00035 TF L1 Local AML Officer Maker Group   | WLM TF | 00035 | TF L1 Local AML Officer Maker    |
      | 00035 TF L1 Local AML Officer Maker Group   | WLM    | 00035 | WLM Global Watchlist Access Role |
      | 00035 TF L1 Local AML Officer Checker Group | WLM TF | 00035 | TF L1 Local AML Officer Checker  |
      | 00035 TF L1 Local AML Officer Checker Group | WLM    | 00035 | WLM Global Watchlist Access Role |
      | 00035 TF L3 AML Function Group              | WLM TF | 00035 | TF L3 AML Function               |
      | 00035 TF L3 AML Function Group              | WLM    | 00035 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for 80061 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 80061 TF L1 Analyst Maker Group             | WLM TF | 80061 | TF L1 Analyst Maker              |
      | 80061 TF L1 Analyst Maker Group             | WLM    | 80061 | WLM Global Watchlist Access Role |
      | 80061 TF L1 Analyst Checker Group           | WLM TF | 80061 | TF L1 Analyst Checker            |
      | 80061 TF L1 Analyst Checker Group           | WLM    | 80061 | WLM Global Watchlist Access Role |
      | 80061 TF L1 Supervisor Group                | WLM TF | 80061 | TF L1 Supervisor                 |
      | 80061 TF L1 Supervisor Group                | WLM    | 80061 | WLM Global Watchlist Access Role |
      | 80061 TF Compliance Audit Group             | WLM TF | 80061 | TF Compliance Audit              |
      | 80061 TF Compliance Audit Group             | WLM    | 80061 | WLM Global Watchlist Access Role |
      | 80061 TF QA Team                            | WLM TF | 80061 | TF QA Team                       |
      | 80061 TF QA Team                            | WLM    | 80061 | WLM Global Watchlist Access Role |
      | 80061 TF Competence Center Manager          | WLM TF | 80061 | TF Competence Center Manager     |
      | 80061 TF L2 FIUAC HO Maker Group            | WLM TF | 80061 | TF L2 FIUAC HO Maker             |
      | 80061 TF L2 FIUAC HO Maker Group            | WLM    | 80061 | WLM Global Watchlist Access Role |
      | 80061 TF L2 FIUAC HO Checker Group          | WLM TF | 80061 | TF L2 FIUAC HO Checker           |
      | 80061 TF L2 FIUAC HO Checker Group          | WLM    | 80061 | WLM Global Watchlist Access Role |
      | 80061 TF L1 Local AML Officer Maker Group   | WLM TF | 80061 | TF L1 Local AML Officer Maker    |
      | 80061 TF L1 Local AML Officer Maker Group   | WLM    | 80061 | WLM Global Watchlist Access Role |
      | 80061 TF L1 Local AML Officer Checker Group | WLM TF | 80061 | TF L1 Local AML Officer Checker  |
      | 80061 TF L1 Local AML Officer Checker Group | WLM    | 80061 | WLM Global Watchlist Access Role |
      | 80061 TF L3 AML Function Group              | WLM TF | 80061 | TF L3 AML Function               |
      | 80061 TF L3 AML Function Group              | WLM    | 80061 | WLM Global Watchlist Access Role |


  Scenario: I check the groups configuration for Group specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | NM Governance 2 Group         | WLM S&P | Group | NM Governance 2                  |
      | NM Governance 2 Group         | WLM     | Group | WLM Global Watchlist Access Role |
      | AML Compliance Audit Group    | WLM S&P | Group | AML Compliance Audit             |
      | AML Compliance Audit Group    | WLM     | Group | WLM Global Watchlist Access Role |
      | NM Exclusion Approver Group   | WLM S&P | Group | NM Exclusion Approver            |
      | TF First Level Control Group  | WLM TF  | Group | TF First Level Control           |
      | TF First Level Control Group  | WLM     | Group | WLM Global Watchlist Access Role |
      | TF Second Level Control Group | WLM TF  | Group | TF Second Level Control          |
      | TF Second Level Control Group | WLM     | Group | WLM Global Watchlist Access Role |
      | TF Third Level Control Group  | WLM TF  | Group | TF Third Level Control           |
      | TF Third Level Control Group  | WLM     | Group | WLM Global Watchlist Access Role |
      | TF Governance 2 Group         | WLM TF  | Group | TF Governance 2                  |
      | TF Governance 2 Group         | WLM     | Group | WLM Global Watchlist Access Role |
      | TF Compliance Audit Group     | WLM TF  | Group | TF Compliance Audit              |
      | TF Compliance Audit Group     | WLM     | Group | WLM Global Watchlist Access Role |
