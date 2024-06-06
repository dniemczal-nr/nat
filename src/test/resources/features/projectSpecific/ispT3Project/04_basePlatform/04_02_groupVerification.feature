#mvn clean verify -Dcucumber.filter.tags=@T3_04_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@T3_04_02

Feature: 04 Base platform - 02 - Groups configuration

  Scenario: I check the groups configuration for 0306900000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306900000 TF L1 Analyst Maker Group               | WLM TF          | 0306900000 | TF L1 Analyst Maker               |
      | 0306900000 TF L1 Analyst Maker Group               | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 TF L1 Analyst Checker Group             | WLM TF          | 0306900000 | TF L1 Analyst Checker             |
      | 0306900000 TF L1 Analyst Checker Group             | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 TF L1 Supervisor Group                  | WLM TF          | 0306900000 | TF L1 Supervisor                  |
      | 0306900000 TF L1 Supervisor Group                  | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 TF L2 FIUAC HO Maker Group              | WLM TF          | 0306900000 | TF L2 FIUAC HO Maker              |
      | 0306900000 TF L2 FIUAC HO Maker Group              | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 TF L2 FIUAC HO Checker Group            | WLM TF          | 0306900000 | TF L2 FIUAC HO Checker            |
      | 0306900000 TF L2 FIUAC HO Checker Group            | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 TF Compliance Audit Group               | WLM TF          | 0306900000 | TF Compliance Audit               |
      | 0306900000 TF Compliance Audit Group               | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 TF QA Team                              | WLM TF          | 0306900000 | TF QA Team                        |
      | 0306900000 TF QA Team                              | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 TF Competence Center Manager            | WLM TF          | 0306900000 | TF Competence Center Manager      |
      | 0306900000 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306900000 | NM L1 Analyst Maker               |
      | 0306900000 NM L1 Analyst Maker Group               | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306900000 | NM L1 Analyst Checker             |
      | 0306900000 NM L1 Analyst Checker Group             | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306900000 | NM L1 Local Analyst Maker         |
      | 0306900000 NM L1 Local Analyst Maker Local Group   | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306900000 | NM L1 Local Analyst Checker       |
      | 0306900000 NM L1 Local Analyst Checker Local Group | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 NM L1 Supervisor Group                  | Sanctions & PEP | 0306900000 | NM L1 Supervisor                  |
      | 0306900000 NM L1 Supervisor Group                  | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306900000 | NM L2 FIUAC HO                    |
      | 0306900000 NM L2 FIUAC HO Group                    | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 AML Compliance Audit Group              | Sanctions & PEP | 0306900000 | AML Compliance Audit              |
      | 0306900000 AML Compliance Audit Group              | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 NM QA Team Group                        | Sanctions & PEP | 0306900000 | NM QA Team                        |
      | 0306900000 NM QA Team Group                        | WLM             | 0306900000 | WLM Global Watchlists Access Role |
      | 0306900000 NM Exclusion Approver Group             | Sanctions & PEP | 0306900000 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0329600000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0329600000 TF L1 Analyst Maker Group               | WLM TF          | 0329600000 | TF L1 Analyst Maker               |
      | 0329600000 TF L1 Analyst Maker Group               | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 TF L1 Analyst Checker Group             | WLM TF          | 0329600000 | TF L1 Analyst Checker             |
      | 0329600000 TF L1 Analyst Checker Group             | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 TF L1 Supervisor Group                  | WLM TF          | 0329600000 | TF L1 Supervisor                  |
      | 0329600000 TF L1 Supervisor Group                  | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 TF L2 FIUAC HO Maker Group              | WLM TF          | 0329600000 | TF L2 FIUAC HO Maker              |
      | 0329600000 TF L2 FIUAC HO Maker Group              | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 TF L2 FIUAC HO Checker Group            | WLM TF          | 0329600000 | TF L2 FIUAC HO Checker            |
      | 0329600000 TF L2 FIUAC HO Checker Group            | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 TF Compliance Audit Group               | WLM TF          | 0329600000 | TF Compliance Audit               |
      | 0329600000 TF Compliance Audit Group               | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 TF QA Team                              | WLM TF          | 0329600000 | TF QA Team                        |
      | 0329600000 TF QA Team                              | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 TF Competence Center Manager            | WLM TF          | 0329600000 | TF Competence Center Manager      |
      | 0329600000 NM L1 Analyst Maker Group               | Sanctions & PEP | 0329600000 | NM L1 Analyst Maker               |
      | 0329600000 NM L1 Analyst Maker Group               | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 NM L1 Analyst Checker Group             | Sanctions & PEP | 0329600000 | NM L1 Analyst Checker             |
      | 0329600000 NM L1 Analyst Checker Group             | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0329600000 | NM L1 Local Analyst Maker         |
      | 0329600000 NM L1 Local Analyst Maker Local Group   | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0329600000 | NM L1 Local Analyst Checker       |
      | 0329600000 NM L1 Local Analyst Checker Local Group | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 NM L1 Supervisor Group                  | Sanctions & PEP | 0329600000 | NM L1 Supervisor                  |
      | 0329600000 NM L1 Supervisor Group                  | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0329600000 | NM L2 FIUAC HO                    |
      | 0329600000 NM L2 FIUAC HO Group                    | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 AML Compliance Audit Group              | Sanctions & PEP | 0329600000 | AML Compliance Audit              |
      | 0329600000 AML Compliance Audit Group              | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 NM QA Team Group                        | Sanctions & PEP | 0329600000 | NM QA Team                        |
      | 0329600000 NM QA Team Group                        | WLM             | 0329600000 | WLM Global Watchlists Access Role |
      | 0329600000 NM Exclusion Approver Group             | Sanctions & PEP | 0329600000 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0323900000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0323900000 TF L1 Analyst Maker Group               | WLM TF          | 0323900000 | TF L1 Analyst Maker               |
      | 0323900000 TF L1 Analyst Maker Group               | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 TF L1 Analyst Checker Group             | WLM TF          | 0323900000 | TF L1 Analyst Checker             |
      | 0323900000 TF L1 Analyst Checker Group             | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 TF L1 Supervisor Group                  | WLM TF          | 0323900000 | TF L1 Supervisor                  |
      | 0323900000 TF L1 Supervisor Group                  | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 TF L2 FIUAC HO Maker Group              | WLM TF          | 0323900000 | TF L2 FIUAC HO Maker              |
      | 0323900000 TF L2 FIUAC HO Maker Group              | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 TF L2 FIUAC HO Checker Group            | WLM TF          | 0323900000 | TF L2 FIUAC HO Checker            |
      | 0323900000 TF L2 FIUAC HO Checker Group            | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 TF Compliance Audit Group               | WLM TF          | 0323900000 | TF Compliance Audit               |
      | 0323900000 TF Compliance Audit Group               | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 TF QA Team                              | WLM TF          | 0323900000 | TF QA Team                        |
      | 0323900000 TF QA Team                              | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 TF Competence Center Manager            | WLM TF          | 0323900000 | TF Competence Center Manager      |
      | 0323900000 NM L1 Analyst Maker Group               | Sanctions & PEP | 0323900000 | NM L1 Analyst Maker               |
      | 0323900000 NM L1 Analyst Maker Group               | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 NM L1 Analyst Checker Group             | Sanctions & PEP | 0323900000 | NM L1 Analyst Checker             |
      | 0323900000 NM L1 Analyst Checker Group             | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0323900000 | NM L1 Local Analyst Maker         |
      | 0323900000 NM L1 Local Analyst Maker Local Group   | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0323900000 | NM L1 Local Analyst Checker       |
      | 0323900000 NM L1 Local Analyst Checker Local Group | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 NM L1 Supervisor Group                  | Sanctions & PEP | 0323900000 | NM L1 Supervisor                  |
      | 0323900000 NM L1 Supervisor Group                  | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0323900000 | NM L2 FIUAC HO                    |
      | 0323900000 NM L2 FIUAC HO Group                    | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 AML Compliance Audit Group              | Sanctions & PEP | 0323900000 | AML Compliance Audit              |
      | 0323900000 AML Compliance Audit Group              | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 NM QA Team Group                        | Sanctions & PEP | 0323900000 | NM QA Team                        |
      | 0323900000 NM QA Team Group                        | WLM             | 0323900000 | WLM Global Watchlists Access Role |
      | 0323900000 NM Exclusion Approver Group             | Sanctions & PEP | 0323900000 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0338500000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0338500000 TF L1 Analyst Maker Group               | WLM TF          | 0338500000 | TF L1 Analyst Maker               |
      | 0338500000 TF L1 Analyst Maker Group               | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 TF L1 Analyst Checker Group             | WLM TF          | 0338500000 | TF L1 Analyst Checker             |
      | 0338500000 TF L1 Analyst Checker Group             | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 TF L1 Supervisor Group                  | WLM TF          | 0338500000 | TF L1 Supervisor                  |
      | 0338500000 TF L1 Supervisor Group                  | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 TF L2 FIUAC HO Maker Group              | WLM TF          | 0338500000 | TF L2 FIUAC HO Maker              |
      | 0338500000 TF L2 FIUAC HO Maker Group              | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 TF L2 FIUAC HO Checker Group            | WLM TF          | 0338500000 | TF L2 FIUAC HO Checker            |
      | 0338500000 TF L2 FIUAC HO Checker Group            | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 TF Compliance Audit Group               | WLM TF          | 0338500000 | TF Compliance Audit               |
      | 0338500000 TF Compliance Audit Group               | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 TF QA Team                              | WLM TF          | 0338500000 | TF QA Team                        |
      | 0338500000 TF QA Team                              | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 TF Competence Center Manager            | WLM TF          | 0338500000 | TF Competence Center Manager      |
      | 0338500000 NM L1 Analyst Maker Group               | Sanctions & PEP | 0338500000 | NM L1 Analyst Maker               |
      | 0338500000 NM L1 Analyst Maker Group               | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 NM L1 Analyst Checker Group             | Sanctions & PEP | 0338500000 | NM L1 Analyst Checker             |
      | 0338500000 NM L1 Analyst Checker Group             | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0338500000 | NM L1 Local Analyst Maker         |
      | 0338500000 NM L1 Local Analyst Maker Local Group   | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0338500000 | NM L1 Local Analyst Checker       |
      | 0338500000 NM L1 Local Analyst Checker Local Group | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 NM L1 Supervisor Group                  | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 NM L1 Supervisor Group                  | Sanctions & PEP | 0338500000 | NM L1 Supervisor                  |
      | 0338500000 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0338500000 | NM L2 FIUAC HO                    |
      | 0338500000 NM L2 FIUAC HO Group                    | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 AML Compliance Audit Group              | Sanctions & PEP | 0338500000 | AML Compliance Audit              |
      | 0338500000 AML Compliance Audit Group              | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 NM QA Team Group                        | Sanctions & PEP | 0338500000 | NM QA Team                        |
      | 0338500000 NM QA Team Group                        | WLM             | 0338500000 | WLM Global Watchlists Access Role |
      | 0338500000 NM Exclusion Approver Group             | Sanctions & PEP | 0338500000 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 3233400000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 3233400000 NM L1 Analyst Maker Group               | Sanctions & PEP | 3233400000 | NM L1 Analyst Maker               |
      | 3233400000 NM L1 Analyst Maker Group               | WLM             | 3233400000 | WLM Global Watchlists Access Role |
      | 3233400000 NM L1 Analyst Checker Group             | Sanctions & PEP | 3233400000 | NM L1 Analyst Checker             |
      | 3233400000 NM L1 Analyst Checker Group             | WLM             | 3233400000 | WLM Global Watchlists Access Role |
      | 3233400000 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 3233400000 | NM L1 Local Analyst Maker         |
      | 3233400000 NM L1 Local Analyst Maker Local Group   | WLM             | 3233400000 | WLM Global Watchlists Access Role |
      | 3233400000 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 3233400000 | NM L1 Local Analyst Checker       |
      | 3233400000 NM L1 Local Analyst Checker Local Group | WLM             | 3233400000 | WLM Global Watchlists Access Role |
      | 3233400000 NM L1 Supervisor Group                  | Sanctions & PEP | 3233400000 | NM L1 Supervisor                  |
      | 3233400000 NM L1 Supervisor Group                  | WLM             | 3233400000 | WLM Global Watchlists Access Role |
      | 3233400000 NM L2 FIUAC HO Group                    | Sanctions & PEP | 3233400000 | NM L2 FIUAC HO                    |
      | 3233400000 NM L2 FIUAC HO Group                    | WLM             | 3233400000 | WLM Global Watchlists Access Role |
      | 3233400000 AML Compliance Audit Group              | Sanctions & PEP | 3233400000 | AML Compliance Audit              |
      | 3233400000 AML Compliance Audit Group              | WLM             | 3233400000 | WLM Global Watchlists Access Role |
      | 3233400000 NM QA Team Group                        | Sanctions & PEP | 3233400000 | NM QA Team                        |
      | 3233400000 NM QA Team Group                        | WLM             | 3233400000 | WLM Global Watchlists Access Role |
      | 3233400000 NM Exclusion Approver Group             | Sanctions & PEP | 3233400000 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 7002000000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 7002000000 NM L1 Analyst Maker Group               | Sanctions & PEP | 7002000000 | NM L1 Analyst Maker               |
      | 7002000000 NM L1 Analyst Maker Group               | WLM             | 7002000000 | WLM Global Watchlists Access Role |
      | 7002000000 NM L1 Analyst Checker Group             | Sanctions & PEP | 7002000000 | NM L1 Analyst Checker             |
      | 7002000000 NM L1 Analyst Checker Group             | WLM             | 7002000000 | WLM Global Watchlists Access Role |
      | 7002000000 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 7002000000 | NM L1 Local Analyst Maker         |
      | 7002000000 NM L1 Local Analyst Maker Local Group   | WLM             | 7002000000 | WLM Global Watchlists Access Role |
      | 7002000000 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 7002000000 | NM L1 Local Analyst Checker       |
      | 7002000000 NM L1 Local Analyst Checker Local Group | WLM             | 7002000000 | WLM Global Watchlists Access Role |
      | 7002000000 NM L1 Supervisor Group                  | Sanctions & PEP | 7002000000 | NM L1 Supervisor                  |
      | 7002000000 NM L1 Supervisor Group                  | WLM             | 7002000000 | WLM Global Watchlists Access Role |
      | 7002000000 NM L2 FIUAC HO Group                    | Sanctions & PEP | 7002000000 | NM L2 FIUAC HO                    |
      | 7002000000 NM L2 FIUAC HO Group                    | WLM             | 7002000000 | WLM Global Watchlists Access Role |
      | 7002000000 AML Compliance Audit Group              | Sanctions & PEP | 7002000000 | AML Compliance Audit              |
      | 7002000000 AML Compliance Audit Group              | WLM             | 7002000000 | WLM Global Watchlists Access Role |
      | 7002000000 NM QA Team Group                        | Sanctions & PEP | 7002000000 | NM QA Team                        |
      | 7002000000 NM QA Team Group                        | WLM             | 7002000000 | WLM Global Watchlists Access Role |
      | 7002000000 NM Exclusion Approver Group             | Sanctions & PEP | 7002000000 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306908685 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306908685 TF L1 Analyst Maker Group               | WLM TF          | 0306908685 | TF L1 Analyst Maker               |
      | 0306908685 TF L1 Analyst Maker Group               | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 TF L1 Analyst Checker Group             | WLM TF          | 0306908685 | TF L1 Analyst Checker             |
      | 0306908685 TF L1 Analyst Checker Group             | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 TF L1 Supervisor Group                  | WLM TF          | 0306908685 | TF L1 Supervisor                  |
      | 0306908685 TF L1 Supervisor Group                  | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 TF L2 FIUAC HO Maker Group              | WLM TF          | 0306908685 | TF L2 FIUAC HO Maker              |
      | 0306908685 TF L2 FIUAC HO Maker Group              | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 TF L2 FIUAC HO Checker Group            | WLM TF          | 0306908685 | TF L2 FIUAC HO Checker            |
      | 0306908685 TF L2 FIUAC HO Checker Group            | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 TF L1 Local AML Officer Maker Group     | WLM TF          | 0306908685 | TF L1 Local AML Officer Checker   |
      | 0306908685 TF L1 Local AML Officer Maker Group     | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 TF L1 Local AML Officer Checker Group   | WLM TF          | 0306908685 | TF L1 Local AML Officer Checker   |
      | 0306908685 TF L1 Local AML Officer Checker Group   | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 TF L3 AML Function Group                | WLM TF          | 0306908685 | TF L3 AML Function                |
      | 0306908685 TF L3 AML Function Group                | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 TF Compliance Audit Group               | WLM TF          | 0306908685 | TF Compliance Audit               |
      | 0306908685 TF Compliance Audit Group               | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 TF QA Team                              | WLM TF          | 0306908685 | TF QA Team                        |
      | 0306908685 TF QA Team                              | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 TF Competence Center Manager            | WLM TF          | 0306908685 | TF Competence Center Manager      |
      | 0306908685 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306908685 | NM L1 Analyst Maker               |
      | 0306908685 NM L1 Analyst Maker Group               | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306908685 | NM L1 Analyst Checker             |
      | 0306908685 NM L1 Analyst Checker Group             | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306908685 | NM L1 Local Analyst Maker         |
      | 0306908685 NM L1 Local Analyst Maker Local Group   | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306908685 | NM L1 Local Analyst Checker       |
      | 0306908685 NM L1 Local Analyst Checker Local Group | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 NM L1 Supervisor Group                  | Sanctions & PEP | 0306908685 | NM L1 Supervisor                  |
      | 0306908685 NM L1 Supervisor Group                  | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306908685 | NM L2 FIUAC HO                    |
      | 0306908685 NM L2 FIUAC HO Group                    | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 NM L3 AML Officer Group                 | Sanctions & PEP | 0306908685 | NM L3 AML Officer                 |
      | 0306908685 NM L3 AML Officer Group                 | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 AML Compliance Audit Group              | Sanctions & PEP | 0306908685 | AML Compliance Audit              |
      | 0306908685 AML Compliance Audit Group              | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 NM QA Team Group                        | Sanctions & PEP | 0306908685 | NM QA Team                        |
      | 0306908685 NM QA Team Group                        | WLM             | 0306908685 | WLM Global Watchlists Access Role |
      | 0306908685 NM Exclusion Approver Group             | Sanctions & PEP | 0306908685 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306909034 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306909034 TF L1 Analyst Maker Group               | WLM TF          | 0306909034 | TF L1 Analyst Maker               |
      | 0306909034 TF L1 Analyst Maker Group               | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 TF L1 Analyst Checker Group             | WLM TF          | 0306909034 | TF L1 Analyst Checker             |
      | 0306909034 TF L1 Analyst Checker Group             | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 TF L1 Supervisor Group                  | WLM TF          | 0306909034 | TF L1 Supervisor                  |
      | 0306909034 TF L1 Supervisor Group                  | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 TF L2 FIUAC HO Maker Group              | WLM TF          | 0306909034 | TF L2 FIUAC HO Maker              |
      | 0306909034 TF L2 FIUAC HO Maker Group              | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 TF L2 FIUAC HO Checker Group            | WLM TF          | 0306909034 | TF L2 FIUAC HO Checker            |
      | 0306909034 TF L2 FIUAC HO Checker Group            | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 TF L1 Local AML Officer Maker Group     | WLM TF          | 0306909034 | TF L1 Local AML Officer Maker     |
      | 0306909034 TF L1 Local AML Officer Maker Group     | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 TF L1 Local AML Officer Checker Group   | WLM TF          | 0306909034 | TF L1 Local AML Officer Checker   |
      | 0306909034 TF L1 Local AML Officer Checker Group   | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 TF L3 AML Function Group                | WLM TF          | 0306909034 | TF L3 AML Function                |
      | 0306909034 TF L3 AML Function Group                | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 TF Compliance Audit Group               | WLM TF          | 0306909034 | TF Compliance Audit               |
      | 0306909034 TF Compliance Audit Group               | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 TF QA Team                              | WLM TF          | 0306909034 | TF QA Team                        |
      | 0306909034 TF QA Team                              | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 TF Competence Center Manager            | WLM TF          | 0306909034 | TF Competence Center Manager      |
      | 0306909034 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306909034 | NM L1 Analyst Maker               |
      | 0306909034 NM L1 Analyst Maker Group               | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306909034 | NM L1 Analyst Checker             |
      | 0306909034 NM L1 Analyst Checker Group             | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306909034 | NM L1 Local Analyst Maker         |
      | 0306909034 NM L1 Local Analyst Maker Local Group   | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306909034 | NM L1 Local Analyst Checker       |
      | 0306909034 NM L1 Local Analyst Checker Local Group | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 NM L1 Supervisor Group                  | Sanctions & PEP | 0306909034 | NM L1 Supervisor                  |
      | 0306909034 NM L1 Supervisor Group                  | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306909034 | NM L2 FIUAC HO                    |
      | 0306909034 NM L2 FIUAC HO Group                    | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 NM L3 AML Officer Group                 | Sanctions & PEP | 0306909034 | NM L3 AML Officer                 |
      | 0306909034 NM L3 AML Officer Group                 | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 AML Compliance Audit Group              | Sanctions & PEP | 0306909034 | AML Compliance Audit              |
      | 0306909034 AML Compliance Audit Group              | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 NM QA Team Group                        | Sanctions & PEP | 0306909034 | NM QA Team                        |
      | 0306909034 NM QA Team Group                        | WLM             | 0306909034 | WLM Global Watchlists Access Role |
      | 0306909034 NM Exclusion Approver Group             | Sanctions & PEP | 0306909034 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306900791 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306900791 TF L1 Analyst Maker Group               | WLM TF          | 0306900791 | TF L1 Analyst Maker               |
      | 0306900791 TF L1 Analyst Maker Group               | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 TF L1 Analyst Checker Group             | WLM TF          | 0306900791 | TF L1 Analyst Checker             |
      | 0306900791 TF L1 Analyst Checker Group             | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 TF L1 Supervisor Group                  | WLM TF          | 0306900791 | TF L1 Supervisor                  |
      | 0306900791 TF L1 Supervisor Group                  | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 TF L2 FIUAC HO Maker Group              | WLM TF          | 0306900791 | TF L2 FIUAC HO Maker              |
      | 0306900791 TF L2 FIUAC HO Maker Group              | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 TF L2 FIUAC HO Checker Group            | WLM TF          | 0306900791 | TF L2 FIUAC HO Checker            |
      | 0306900791 TF L2 FIUAC HO Checker Group            | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 TF L1 Local AML Officer Maker Group     | WLM TF          | 0306900791 | TF L1 Local AML Officer Maker     |
      | 0306900791 TF L1 Local AML Officer Maker Group     | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 TF L1 Local AML Officer Checker Group   | WLM TF          | 0306900791 | TF L1 Local AML Officer Checker   |
      | 0306900791 TF L1 Local AML Officer Checker Group   | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 TF L3 AML Function Group                | WLM TF          | 0306900791 | TF L3 AML Function                |
      | 0306900791 TF L3 AML Function Group                | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 TF Compliance Audit Group               | WLM TF          | 0306900791 | TF Compliance Audit               |
      | 0306900791 TF Compliance Audit Group               | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 TF QA Team                              | WLM TF          | 0306900791 | TF QA Team                        |
      | 0306900791 TF QA Team                              | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 TF Competence Center Manager            | WLM TF          | 0306900791 | TF Competence Center Manager      |
      | 0306900791 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306900791 | NM L1 Analyst Maker               |
      | 0306900791 NM L1 Analyst Maker Group               | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306900791 | NM L1 Analyst Checker             |
      | 0306900791 NM L1 Analyst Checker Group             | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306900791 | NM L1 Local Analyst Maker         |
      | 0306900791 NM L1 Local Analyst Maker Local Group   | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306900791 | NM L1 Local Analyst Checker       |
      | 0306900791 NM L1 Local Analyst Checker Local Group | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 NM L1 Supervisor Group                  | Sanctions & PEP | 0306900791 | NM L1 Supervisor                  |
      | 0306900791 NM L1 Supervisor Group                  | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306900791 | NM L2 FIUAC HO                    |
      | 0306900791 NM L2 FIUAC HO Group                    | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 NM L3 AML Officer Group                 | Sanctions & PEP | 0306900791 | NM L3 AML Officer                 |
      | 0306900791 NM L3 AML Officer Group                 | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 AML Compliance Audit Group              | Sanctions & PEP | 0306900791 | AML Compliance Audit              |
      | 0306900791 AML Compliance Audit Group              | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 NM QA Team Group                        | Sanctions & PEP | 0306900791 | NM QA Team                        |
      | 0306900791 NM QA Team Group                        | WLM             | 0306900791 | WLM Global Watchlists Access Role |
      | 0306900791 NM Exclusion Approver Group             | Sanctions & PEP | 0306900791 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306900871 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306900871 TF L1 Analyst Maker Group               | WLM TF          | 0306900871 | TF L1 Analyst Maker               |
      | 0306900871 TF L1 Analyst Maker Group               | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 TF L1 Analyst Checker Group             | WLM TF          | 0306900871 | TF L1 Analyst Checker             |
      | 0306900871 TF L1 Analyst Checker Group             | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 TF L1 Supervisor Group                  | WLM TF          | 0306900871 | TF L1 Supervisor                  |
      | 0306900871 TF L1 Supervisor Group                  | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 TF L2 FIUAC HO Maker Group              | WLM TF          | 0306900871 | TF L2 FIUAC HO Maker              |
      | 0306900871 TF L2 FIUAC HO Maker Group              | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 TF L2 FIUAC HO Checker Group            | WLM TF          | 0306900871 | TF L2 FIUAC HO Checker            |
      | 0306900871 TF L2 FIUAC HO Checker Group            | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 TF L1 Local AML Officer Maker Group     | WLM TF          | 0306900871 | TF L1 Local AML Officer Maker     |
      | 0306900871 TF L1 Local AML Officer Maker Group     | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 TF L1 Local AML Officer Checker Group   | WLM TF          | 0306900871 | TF L1 Local AML Officer Checker   |
      | 0306900871 TF L1 Local AML Officer Checker Group   | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 TF L3 AML Function Group                | WLM TF          | 0306900871 | TF L3 AML Function                |
      | 0306900871 TF L3 AML Function Group                | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 TF Compliance Audit Group               | WLM TF          | 0306900871 | TF Compliance Audit               |
      | 0306900871 TF Compliance Audit Group               | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 TF QA Team                              | WLM TF          | 0306900871 | TF QA Team                        |
      | 0306900871 TF QA Team                              | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 TF Competence Center Manager            | WLM TF          | 0306900871 | TF Competence Center Manager      |
      | 0306900871 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306900871 | NM L1 Analyst Maker               |
      | 0306900871 NM L1 Analyst Maker Group               | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306900871 | NM L1 Analyst Checker             |
      | 0306900871 NM L1 Analyst Checker Group             | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306900871 | NM L1 Local Analyst Maker         |
      | 0306900871 NM L1 Local Analyst Maker Local Group   | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306900871 | NM L1 Local Analyst Checker       |
      | 0306900871 NM L1 Local Analyst Checker Local Group | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 NM L1 Supervisor Group                  | Sanctions & PEP | 0306900871 | NM L1 Supervisor                  |
      | 0306900871 NM L1 Supervisor Group                  | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306900871 | NM L2 FIUAC HO                    |
      | 0306900871 NM L2 FIUAC HO Group                    | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 NM L3 AML Officer Group                 | Sanctions & PEP | 0306900871 | NM L3 AML Officer                 |
      | 0306900871 NM L3 AML Officer Group                 | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 AML Compliance Audit Group              | Sanctions & PEP | 0306900871 | AML Compliance Audit              |
      | 0306900871 AML Compliance Audit Group              | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 NM QA Team Group                        | Sanctions & PEP | 0306900871 | NM QA Team                        |
      | 0306900871 NM QA Team Group                        | WLM             | 0306900871 | WLM Global Watchlists Access Role |
      | 0306900871 NM Exclusion Approver Group             | Sanctions & PEP | 0306900871 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306900797 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306900797 TF L1 Analyst Maker Group               | WLM TF          | 0306900797 | TF L1 Analyst Maker               |
      | 0306900797 TF L1 Analyst Maker Group               | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 TF L1 Analyst Checker Group             | WLM TF          | 0306900797 | TF L1 Analyst Checker             |
      | 0306900797 TF L1 Analyst Checker Group             | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 TF L1 Supervisor Group                  | WLM TF          | 0306900797 | TF L1 Supervisor                  |
      | 0306900797 TF L1 Supervisor Group                  | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 TF L1 Local Analyst Maker Group         | WLM TF          | 0306900797 | TF L1 Local Analyst Maker         |
      | 0306900797 TF L1 Local Analyst Maker Group         | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 TF L1 Local Analyst Checker Group       | WLM TF          | 0306900797 | TF L1 Local Analyst Checker       |
      | 0306900797 TF L1 Local Analyst Checker Group       | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 TF L1 Local Supervisor Group            | WLM TF          | 0306900797 | TF L1 Local Supervisor            |
      | 0306900797 TF L1 Local Supervisor Group            | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 TF L2 Local Analyst (Maker) Group       | WLM TF          | 0306900797 | TF L2 Local Analyst (Maker)       |
      | 0306900797 TF L2 Local Analyst (Maker) Group       | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 TF L2 Local AML Officer (Checker) Group | WLM TF          | 0306900797 | TF L2 Local AML Officer (Checker) |
      | 0306900797 TF L2 Local AML Officer (Checker) Group | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 TF Compliance Audit Group               | WLM TF          | 0306900797 | TF Compliance Audit               |
      | 0306900797 TF Compliance Audit Group               | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 TF QA Team                              | WLM TF          | 0306900797 | TF QA Team                        |
      | 0306900797 TF QA Team                              | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 TF Competence Center Manager            | WLM TF          | 0306900797 | TF Competence Center Manager      |
      | 0306900797 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306900797 | NM L1 Analyst Maker               |
      | 0306900797 NM L1 Analyst Maker Group               | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306900797 | NM L1 Analyst Checker             |
      | 0306900797 NM L1 Analyst Checker Group             | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306900797 | NM L1 Local Analyst Maker         |
      | 0306900797 NM L1 Local Analyst Maker Local Group   | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306900797 | NM L1 Local Analyst Checker       |
      | 0306900797 NM L1 Local Analyst Checker Local Group | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 NM L1 Supervisor Group                  | Sanctions & PEP | 0306900797 | NM L1 Supervisor                  |
      | 0306900797 NM L1 Supervisor Group                  | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 NM L1 Local Supervisor Group            | Sanctions & PEP | 0306900797 | NM L1 Supervisor                  |
      | 0306900797 NM L1 Local Supervisor Group            | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306900797 | NM L2 FIUAC HO                    |
      | 0306900797 NM L2 FIUAC HO Group                    | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 NM L2 AML Officer Group                 | Sanctions & PEP | 0306900797 | NM L2 AML Officer                 |
      | 0306900797 NM L2 AML Officer Group                 | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 NM L3 AML Officer Group                 | Sanctions & PEP | 0306900797 | NM L3 AML Officer                 |
      | 0306900797 NM L3 AML Officer Group                 | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 AML Compliance Audit Group              | Sanctions & PEP | 0306900797 | AML Compliance Audit              |
      | 0306900797 AML Compliance Audit Group              | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 NM QA Team Group                        | Sanctions & PEP | 0306900797 | NM QA Team                        |
      | 0306900797 NM QA Team Group                        | WLM             | 0306900797 | WLM Global Watchlists Access Role |
      | 0306900797 NM Exclusion Approver Group             | Sanctions & PEP | 0306900797 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306900788 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306900788 TF L1 Analyst Maker Group               | WLM TF          | 0306900788 | TF L1 Analyst Maker               |
      | 0306900788 TF L1 Analyst Maker Group               | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 TF L1 Analyst Checker Group             | WLM TF          | 0306900788 | TF L1 Analyst Checker             |
      | 0306900788 TF L1 Analyst Checker Group             | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 TF L1 Supervisor Group                  | WLM TF          | 0306900788 | TF L1 Supervisor                  |
      | 0306900788 TF L1 Supervisor Group                  | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 TF L1 Local Analyst Maker Group         | WLM TF          | 0306900788 | TF L1 Local Analyst Maker         |
      | 0306900788 TF L1 Local Analyst Maker Group         | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 TF L1 Local Analyst Checker Group       | WLM TF          | 0306900788 | TF L1 Local Analyst Checker       |
      | 0306900788 TF L1 Local Analyst Checker Group       | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 TF L1 Local Supervisor Group            | WLM TF          | 0306900788 | TF L1 Local Supervisor            |
      | 0306900788 TF L1 Local Supervisor Group            | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 TF L2 Local Analyst (Maker) Group       | WLM TF          | 0306900788 | TF L2 Local Analyst (Maker)       |
      | 0306900788 TF L2 Local Analyst (Maker) Group       | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 TF L2 Local AML Officer (Checker) Group | WLM TF          | 0306900788 | TF L2 Local AML Officer (Checker) |
      | 0306900788 TF L2 Local AML Officer (Checker) Group | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 TF Compliance Audit Group               | WLM TF          | 0306900788 | TF Compliance Audit               |
      | 0306900788 TF Compliance Audit Group               | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 TF QA Team                              | WLM TF          | 0306900788 | TF QA Team                        |
      | 0306900788 TF QA Team                              | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 TF Competence Center Manager            | WLM TF          | 0306900788 | TF Competence Center Manager      |
      | 0306900788 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306900788 | NM L1 Analyst Maker               |
      | 0306900788 NM L1 Analyst Maker Group               | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306900788 | NM L1 Analyst Checker             |
      | 0306900788 NM L1 Analyst Checker Group             | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306900788 | NM L1 Local Analyst Maker         |
      | 0306900788 NM L1 Local Analyst Maker Local Group   | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306900788 | NM L1 Local Analyst Checker       |
      | 0306900788 NM L1 Local Analyst Checker Local Group | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 NM L1 Supervisor Group                  | Sanctions & PEP | 0306900788 | NM L1 Supervisor                  |
      | 0306900788 NM L1 Supervisor Group                  | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 NM L1 Local Supervisor Group            | Sanctions & PEP | 0306900788 | NM L1 Supervisor                  |
      | 0306900788 NM L1 Local Supervisor Group            | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306900788 | NM L2 FIUAC HO                    |
      | 0306900788 NM L2 FIUAC HO Group                    | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 NM L2 AML Officer Group                 | Sanctions & PEP | 0306900788 | NM L2 AML Officer                 |
      | 0306900788 NM L2 AML Officer Group                 | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 NM L3 AML Officer Group                 | Sanctions & PEP | 0306900788 | NM L3 AML Officer                 |
      | 0306900788 NM L3 AML Officer Group                 | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 AML Compliance Audit Group              | Sanctions & PEP | 0306900788 | AML Compliance Audit              |
      | 0306900788 AML Compliance Audit Group              | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 NM QA Team Group                        | Sanctions & PEP | 0306900788 | NM QA Team                        |
      | 0306900788 NM QA Team Group                        | WLM             | 0306900788 | WLM Global Watchlists Access Role |
      | 0306900788 NM Exclusion Approver Group             | Sanctions & PEP | 0306900788 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306903706 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306903706 TF L1 Analyst Maker Group               | WLM TF          | 0306903706 | TF L1 Analyst Maker               |
      | 0306903706 TF L1 Analyst Maker Group               | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 TF L1 Analyst Checker Group             | WLM TF          | 0306903706 | TF L1 Analyst Checker             |
      | 0306903706 TF L1 Analyst Checker Group             | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 TF L1 Supervisor Group                  | WLM TF          | 0306903706 | TF L1 Supervisor                  |
      | 0306903706 TF L1 Supervisor Group                  | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 TF Compliance Audit Group               | WLM TF          | 0306903706 | TF Compliance Audit               |
      | 0306903706 TF Compliance Audit Group               | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 TF QA Team                              | WLM TF          | 0306903706 | TF QA Team                        |
      | 0306903706 TF QA Team                              | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 TF Competence Center Manager            | WLM TF          | 0306903706 | TF Competence Center Manager      |
      | 0306903706 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306903706 | NM L1 Analyst Maker               |
      | 0306903706 NM L1 Analyst Maker Group               | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306903706 | NM L1 Analyst Checker             |
      | 0306903706 NM L1 Analyst Checker Group             | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306903706 | NM L1 Local Analyst Maker         |
      | 0306903706 NM L1 Local Analyst Maker Local Group   | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306903706 | NM L1 Local Analyst Checker       |
      | 0306903706 NM L1 Local Analyst Checker Local Group | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 NM L1 Supervisor Group                  | Sanctions & PEP | 0306903706 | NM L1 Supervisor                  |
      | 0306903706 NM L1 Supervisor Group                  | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306903706 | NM L2 FIUAC HO                    |
      | 0306903706 NM L2 FIUAC HO Group                    | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 NM L3 AML Officer Group                 | Sanctions & PEP | 0306903706 | NM L3 AML Officer                 |
      | 0306903706 NM L3 AML Officer Group                 | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 AML Compliance Audit Group              | Sanctions & PEP | 0306903706 | AML Compliance Audit              |
      | 0306903706 AML Compliance Audit Group              | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 NM QA Team Group                        | Sanctions & PEP | 0306903706 | NM QA Team                        |
      | 0306903706 NM QA Team Group                        | WLM             | 0306903706 | WLM Global Watchlists Access Role |
      | 0306903706 NM Exclusion Approver Group             | Sanctions & PEP | 0306903706 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 8001300000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 8001300000 TF L1 Analyst Maker Group               | WLM TF          | 8001300000 | TF L1 Analyst Maker               |
      | 8001300000 TF L1 Analyst Maker Group               | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 TF L1 Analyst Checker Group             | WLM TF          | 8001300000 | TF L1 Analyst Checker             |
      | 8001300000 TF L1 Analyst Checker Group             | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 TF L1 Supervisor Group                  | WLM TF          | 8001300000 | TF L1 Supervisor                  |
      | 8001300000 TF L1 Supervisor Group                  | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 TF Compliance Audit Group               | WLM TF          | 8001300000 | TF Compliance Audit               |
      | 8001300000 TF Compliance Audit Group               | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 TF QA Team                              | WLM TF          | 8001300000 | TF QA Team                        |
      | 8001300000 TF QA Team                              | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 TF Competence Center Manager            | WLM TF          | 8001300000 | TF Competence Center Manager      |
      | 8001300000 NM L1 Analyst Maker Group               | Sanctions & PEP | 8001300000 | NM L1 Analyst Maker               |
      | 8001300000 NM L1 Analyst Maker Group               | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 NM L1 Analyst Checker Group             | Sanctions & PEP | 8001300000 | NM L1 Analyst Checker             |
      | 8001300000 NM L1 Analyst Checker Group             | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 8001300000 | NM L1 Local Analyst Maker         |
      | 8001300000 NM L1 Local Analyst Maker Local Group   | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 8001300000 | NM L1 Local Analyst Checker       |
      | 8001300000 NM L1 Local Analyst Checker Local Group | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 NM L1 Supervisor Group                  | Sanctions & PEP | 8001300000 | NM L1 Supervisor                  |
      | 8001300000 NM L1 Supervisor Group                  | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 NM L2 FIUAC HO Group                    | Sanctions & PEP | 8001300000 | NM L2 FIUAC HO                    |
      | 8001300000 NM L2 FIUAC HO Group                    | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 NM L3 AML Officer Group                 | Sanctions & PEP | 8001300000 | NM L3 AML Officer                 |
      | 8001300000 NM L3 AML Officer Group                 | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 AML Compliance Audit Group              | Sanctions & PEP | 8001300000 | AML Compliance Audit              |
      | 8001300000 AML Compliance Audit Group              | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 NM QA Team Group                        | Sanctions & PEP | 8001300000 | NM QA Team                        |
      | 8001300000 NM QA Team Group                        | WLM             | 8001300000 | WLM Global Watchlists Access Role |
      | 8001300000 NM Exclusion Approver Group             | Sanctions & PEP | 8001300000 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306914336 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306914336 TF L1 Analyst Maker Group               | WLM TF          | 0306914336 | TF L1 Analyst Maker               |
      | 0306914336 TF L1 Analyst Maker Group               | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 TF L1 Analyst Checker Group             | WLM TF          | 0306914336 | TF L1 Analyst Checker             |
      | 0306914336 TF L1 Analyst Checker Group             | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 TF L1 Supervisor Group                  | WLM TF          | 0306914336 | TF L1 Supervisor                  |
      | 0306914336 TF L1 Supervisor Group                  | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 TF Compliance Audit Group               | WLM TF          | 0306914336 | TF Compliance Audit               |
      | 0306914336 TF Compliance Audit Group               | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 TF QA Team                              | WLM TF          | 0306914336 | TF QA Team                        |
      | 0306914336 TF QA Team                              | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 TF Competence Center Manager            | WLM TF          | 0306914336 | TF Competence Center Manager      |
      | 0306914336 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306914336 | NM L1 Analyst Maker               |
      | 0306914336 NM L1 Analyst Maker Group               | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306914336 | NM L1 Analyst Checker             |
      | 0306914336 NM L1 Analyst Checker Group             | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306914336 | NM L1 Local Analyst Maker         |
      | 0306914336 NM L1 Local Analyst Maker Local Group   | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306914336 | NM L1 Local Analyst Checker       |
      | 0306914336 NM L1 Local Analyst Checker Local Group | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 NM L1 Supervisor Group                  | Sanctions & PEP | 0306914336 | NM L1 Supervisor                  |
      | 0306914336 NM L1 Supervisor Group                  | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306914336 | NM L2 FIUAC HO                    |
      | 0306914336 NM L2 FIUAC HO Group                    | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 NM L3 AML Officer Group                 | Sanctions & PEP | 0306914336 | NM L3 AML Officer                 |
      | 0306914336 NM L3 AML Officer Group                 | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 AML Compliance Audit Group              | Sanctions & PEP | 0306914336 | AML Compliance Audit              |
      | 0306914336 AML Compliance Audit Group              | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 NM QA Team Group                        | Sanctions & PEP | 0306914336 | NM QA Team                        |
      | 0306914336 NM QA Team Group                        | WLM             | 0306914336 | WLM Global Watchlists Access Role |
      | 0306914336 NM Exclusion Approver Group             | Sanctions & PEP | 0306914336 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306909035 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306909035 TF L1 Analyst Maker Group               | WLM TF          | 0306909035 | TF L1 Analyst Maker               |
      | 0306909035 TF L1 Analyst Maker Group               | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 TF L1 Analyst Checker Group             | WLM TF          | 0306909035 | TF L1 Analyst Checker             |
      | 0306909035 TF L1 Analyst Checker Group             | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 TF L1 Supervisor Group                  | WLM TF          | 0306909035 | TF L1 Supervisor                  |
      | 0306909035 TF L1 Supervisor Group                  | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 TF Compliance Audit Group               | WLM TF          | 0306909035 | TF Compliance Audit               |
      | 0306909035 TF Compliance Audit Group               | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 TF QA Team                              | WLM TF          | 0306909035 | TF QA Team                        |
      | 0306909035 TF QA Team                              | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 TF Competence Center Manager            | WLM TF          | 0306909035 | TF Competence Center Manager      |
      | 0306909035 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306909035 | NM L1 Analyst Maker               |
      | 0306909035 NM L1 Analyst Maker Group               | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306909035 | NM L1 Analyst Checker             |
      | 0306909035 NM L1 Analyst Checker Group             | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306909035 | NM L1 Local Analyst Maker         |
      | 0306909035 NM L1 Local Analyst Maker Local Group   | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306909035 | NM L1 Local Analyst Checker       |
      | 0306909035 NM L1 Local Analyst Checker Local Group | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 NM L1 Supervisor Group                  | Sanctions & PEP | 0306909035 | NM L1 Supervisor                  |
      | 0306909035 NM L1 Supervisor Group                  | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306909035 | NM L2 FIUAC HO                    |
      | 0306909035 NM L2 FIUAC HO Group                    | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 NM L3 AML Officer Group                 | Sanctions & PEP | 0306909035 | NM L3 AML Officer                 |
      | 0306909035 NM L3 AML Officer Group                 | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 AML Compliance Audit Group              | Sanctions & PEP | 0306909035 | AML Compliance Audit              |
      | 0306909035 AML Compliance Audit Group              | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 NM QA Team Group                        | Sanctions & PEP | 0306909035 | NM QA Team                        |
      | 0306909035 NM QA Team Group                        | WLM             | 0306909035 | WLM Global Watchlists Access Role |
      | 0306909035 NM Exclusion Approver Group             | Sanctions & PEP | 0306909035 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306914334 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306914334 TF L1 Analyst Maker Group               | WLM TF          | 0306914334 | TF L1 Analyst Maker               |
      | 0306914334 TF L1 Analyst Maker Group               | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 TF L1 Analyst Checker Group             | WLM TF          | 0306914334 | TF L1 Analyst Checker             |
      | 0306914334 TF L1 Analyst Checker Group             | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 TF L1 Supervisor Group                  | WLM TF          | 0306914334 | TF L1 Supervisor                  |
      | 0306914334 TF L1 Supervisor Group                  | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 TF Compliance Audit Group               | WLM TF          | 0306914334 | TF Compliance Audit               |
      | 0306914334 TF Compliance Audit Group               | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 TF QA Team                              | WLM TF          | 0306914334 | TF QA Team                        |
      | 0306914334 TF QA Team                              | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 TF Competence Center Manager            | WLM TF          | 0306914334 | TF Competence Center Manager      |
      | 0306914334 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306914334 | NM L1 Analyst Maker               |
      | 0306914334 NM L1 Analyst Maker Group               | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306914334 | NM L1 Analyst Checker             |
      | 0306914334 NM L1 Analyst Checker Group             | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306914334 | NM L1 Local Analyst Maker         |
      | 0306914334 NM L1 Local Analyst Maker Local Group   | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306914334 | NM L1 Local Analyst Checker       |
      | 0306914334 NM L1 Local Analyst Checker Local Group | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 NM L1 Supervisor Group                  | Sanctions & PEP | 0306914334 | NM L1 Supervisor                  |
      | 0306914334 NM L1 Supervisor Group                  | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306914334 | NM L2 FIUAC HO                    |
      | 0306914334 NM L2 FIUAC HO Group                    | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 NM L3 AML Officer Group                 | Sanctions & PEP | 0306914334 | NM L3 AML Officer                 |
      | 0306914334 NM L3 AML Officer Group                 | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 AML Compliance Audit Group              | Sanctions & PEP | 0306914334 | AML Compliance Audit              |
      | 0306914334 AML Compliance Audit Group              | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 NM QA Team Group                        | Sanctions & PEP | 0306914334 | NM QA Team                        |
      | 0306914334 NM QA Team Group                        | WLM             | 0306914334 | WLM Global Watchlists Access Role |
      | 0306914334 NM Exclusion Approver Group             | Sanctions & PEP | 0306914334 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306905913 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306905913 TF L1 Analyst Maker Group               | WLM TF          | 0306905913 | TF L1 Analyst Maker               |
      | 0306905913 TF L1 Analyst Maker Group               | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 TF L1 Analyst Checker Group             | WLM TF          | 0306905913 | TF L1 Analyst Checker             |
      | 0306905913 TF L1 Analyst Checker Group             | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 TF L1 Supervisor Group                  | WLM TF          | 0306905913 | TF L1 Supervisor                  |
      | 0306905913 TF L1 Supervisor Group                  | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 TF L1 Local Analyst Maker Group         | WLM TF          | 0306905913 | TF L1 Local Analyst Maker         |
      | 0306905913 TF L1 Local Analyst Maker Group         | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 TF L1 Local Analyst Checker Group       | WLM TF          | 0306905913 | TF L1 Local Analyst Checker       |
      | 0306905913 TF L1 Local Analyst Checker Group       | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 TF L1 Local Supervisor Group            | WLM TF          | 0306905913 | TF L1 Local Supervisor            |
      | 0306905913 TF L1 Local Supervisor Group            | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 TF L2 Local Analyst (Maker) Group       | WLM TF          | 0306905913 | TF L2 Local Analyst (Maker)       |
      | 0306905913 TF L2 Local Analyst (Maker) Group       | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 TF L2 Local AML Officer (Checker) Group | WLM TF          | 0306905913 | TF L2 Local AML Officer (Checker) |
      | 0306905913 TF L2 Local AML Officer (Checker) Group | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 TF Compliance Audit Group               | WLM TF          | 0306905913 | TF Compliance Audit               |
      | 0306905913 TF Compliance Audit Group               | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 TF QA Team                              | WLM TF          | 0306905913 | TF QA Team                        |
      | 0306905913 TF QA Team                              | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 TF Competence Center Manager            | WLM TF          | 0306905913 | TF Competence Center Manager      |
      | 0306905913 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306905913 | NM L1 Analyst Maker               |
      | 0306905913 NM L1 Analyst Maker Group               | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306905913 | NM L1 Analyst Checker             |
      | 0306905913 NM L1 Analyst Checker Group             | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306905913 | NM L1 Local Analyst Maker         |
      | 0306905913 NM L1 Local Analyst Maker Local Group   | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306905913 | NM L1 Local Analyst Checker       |
      | 0306905913 NM L1 Local Analyst Checker Local Group | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 NM L1 Supervisor Group                  | Sanctions & PEP | 0306905913 | NM L1 Supervisor                  |
      | 0306905913 NM L1 Supervisor Group                  | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 NM L1 Local Supervisor Group            | Sanctions & PEP | 0306905913 | NM L1 Supervisor                  |
      | 0306905913 NM L1 Local Supervisor Group            | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306905913 | NM L2 FIUAC HO                    |
      | 0306905913 NM L2 FIUAC HO Group                    | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 NM L2 AML Officer Group                 | Sanctions & PEP | 0306905913 | NM L2 AML Officer                 |
      | 0306905913 NM L2 AML Officer Group                 | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 NM L3 AML Officer Group                 | Sanctions & PEP | 0306905913 | NM L3 AML Officer                 |
      | 0306905913 NM L3 AML Officer Group                 | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 AML Compliance Audit Group              | Sanctions & PEP | 0306905913 | AML Compliance Audit              |
      | 0306905913 AML Compliance Audit Group              | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 NM QA Team Group                        | Sanctions & PEP | 0306905913 | NM QA Team                        |
      | 0306905913 NM QA Team Group                        | WLM             | 0306905913 | WLM Global Watchlists Access Role |
      | 0306905913 NM Exclusion Approver Group             | Sanctions & PEP | 0306905913 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306908684 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306908684 TF L1 Analyst Maker Group               | WLM TF          | 0306908684 | TF L1 Analyst Maker               |
      | 0306908684 TF L1 Analyst Maker Group               | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 TF L1 Analyst Checker Group             | WLM TF          | 0306908684 | TF L1 Analyst Checker             |
      | 0306908684 TF L1 Analyst Checker Group             | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 TF L1 Supervisor Group                  | WLM TF          | 0306908684 | TF L1 Supervisor                  |
      | 0306908684 TF L1 Supervisor Group                  | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 TF L1 Local Analyst Maker Group         | WLM TF          | 0306908684 | TF L1 Local Analyst Maker         |
      | 0306908684 TF L1 Local Analyst Maker Group         | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 TF L1 Local Analyst Checker Group       | WLM TF          | 0306908684 | TF L1 Local Analyst Checker       |
      | 0306908684 TF L1 Local Analyst Checker Group       | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 TF L1 Local Supervisor Group            | WLM TF          | 0306908684 | TF L1 Local Supervisor            |
      | 0306908684 TF L1 Local Supervisor Group            | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 TF L2 Local Analyst (Maker) Group       | WLM TF          | 0306908684 | TF L2 Local Analyst (Maker)       |
      | 0306908684 TF L2 Local Analyst (Maker) Group       | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 TF L2 Local AML Officer (Checker) Group | WLM TF          | 0306908684 | TF L2 Local AML Officer (Checker) |
      | 0306908684 TF L2 Local AML Officer (Checker) Group | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 TF Compliance Audit Group               | WLM TF          | 0306908684 | TF Compliance Audit               |
      | 0306908684 TF Compliance Audit Group               | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 TF QA Team                              | WLM TF          | 0306908684 | TF QA Team                        |
      | 0306908684 TF QA Team                              | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 TF Competence Center Manager            | WLM TF          | 0306908684 | TF Competence Center Manager      |
      | 0306908684 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306908684 | NM L1 Analyst Maker               |
      | 0306908684 NM L1 Analyst Maker Group               | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306908684 | NM L1 Analyst Checker             |
      | 0306908684 NM L1 Analyst Checker Group             | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306908684 | NM L1 Local Analyst Maker         |
      | 0306908684 NM L1 Local Analyst Maker Local Group   | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306908684 | NM L1 Local Analyst Checker       |
      | 0306908684 NM L1 Local Analyst Checker Local Group | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 NM L1 Supervisor Group                  | Sanctions & PEP | 0306908684 | NM L1 Supervisor                  |
      | 0306908684 NM L1 Supervisor Group                  | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 NM L1 Local Supervisor Group            | Sanctions & PEP | 0306908684 | NM L1 Supervisor                  |
      | 0306908684 NM L1 Local Supervisor Group            | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306908684 | NM L2 FIUAC HO                    |
      | 0306908684 NM L2 FIUAC HO Group                    | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 NM L2 AML Officer Group                 | Sanctions & PEP | 0306908684 | NM L2 AML Officer                 |
      | 0306908684 NM L2 AML Officer Group                 | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 NM L3 AML Officer Group                 | Sanctions & PEP | 0306908684 | NM L3 AML Officer                 |
      | 0306908684 NM L3 AML Officer Group                 | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 AML Compliance Audit Group              | Sanctions & PEP | 0306908684 | AML Compliance Audit              |
      | 0306908684 AML Compliance Audit Group              | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 NM QA Team Group                        | Sanctions & PEP | 0306908684 | NM QA Team                        |
      | 0306908684 NM QA Team Group                        | WLM             | 0306908684 | WLM Global Watchlists Access Role |
      | 0306908684 NM Exclusion Approver Group             | Sanctions & PEP | 0306908684 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306908681 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306908681 TF L1 Analyst Maker Group               | WLM TF          | 0306908681 | TF L1 Analyst Maker               |
      | 0306908681 TF L1 Analyst Maker Group               | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 TF L1 Analyst Checker Group             | WLM TF          | 0306908681 | TF L1 Analyst Checker             |
      | 0306908681 TF L1 Analyst Checker Group             | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 TF L1 Supervisor Group                  | WLM TF          | 0306908681 | TF L1 Supervisor                  |
      | 0306908681 TF L1 Supervisor Group                  | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 TF L1 Local Analyst Maker Group         | WLM TF          | 0306908681 | TF L1 Local Analyst Maker         |
      | 0306908681 TF L1 Local Analyst Maker Group         | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 TF L1 Local Analyst Checker Group       | WLM TF          | 0306908681 | TF L1 Local Analyst Checker       |
      | 0306908681 TF L1 Local Analyst Checker Group       | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 TF L1 Local Supervisor Group            | WLM TF          | 0306908681 | TF L1 Local Supervisor            |
      | 0306908681 TF L1 Local Supervisor Group            | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 TF L2 Local Analyst (Maker) Group       | WLM TF          | 0306908681 | TF L2 Local Analyst (Maker)       |
      | 0306908681 TF L2 Local Analyst (Maker) Group       | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 TF L2 Local AML Officer (Checker) Group | WLM TF          | 0306908681 | TF L2 Local AML Officer (Checker) |
      | 0306908681 TF L2 Local AML Officer (Checker) Group | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 TF Compliance Audit Group               | WLM TF          | 0306908681 | TF Compliance Audit               |
      | 0306908681 TF Compliance Audit Group               | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 TF QA Team                              | WLM TF          | 0306908681 | TF QA Team                        |
      | 0306908681 TF QA Team                              | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 TF Competence Center Manager            | WLM TF          | 0306908681 | TF Competence Center Manager      |
      | 0306908681 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306908681 | NM L1 Analyst Maker               |
      | 0306908681 NM L1 Analyst Maker Group               | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306908681 | NM L1 Analyst Checker             |
      | 0306908681 NM L1 Analyst Checker Group             | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306908681 | NM L1 Local Analyst Maker         |
      | 0306908681 NM L1 Local Analyst Maker Local Group   | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306908681 | NM L1 Local Analyst Checker       |
      | 0306908681 NM L1 Local Analyst Checker Local Group | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 NM L1 Supervisor Group                  | Sanctions & PEP | 0306908681 | NM L1 Supervisor                  |
      | 0306908681 NM L1 Supervisor Group                  | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 NM L1 Local Supervisor Group            | Sanctions & PEP | 0306908681 | NM L1 Supervisor                  |
      | 0306908681 NM L1 Local Supervisor Group            | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306908681 | NM L2 FIUAC HO                    |
      | 0306908681 NM L2 FIUAC HO Group                    | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 NM L2 AML Officer Group                 | Sanctions & PEP | 0306908681 | NM L2 AML Officer                 |
      | 0306908681 NM L2 AML Officer Group                 | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 NM L3 AML Officer Group                 | Sanctions & PEP | 0306908681 | NM L3 AML Officer                 |
      | 0306908681 NM L3 AML Officer Group                 | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 AML Compliance Audit Group              | Sanctions & PEP | 0306908681 | AML Compliance Audit              |
      | 0306908681 AML Compliance Audit Group              | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 NM QA Team Group                        | Sanctions & PEP | 0306908681 | NM QA Team                        |
      | 0306908681 NM QA Team Group                        | WLM             | 0306908681 | WLM Global Watchlists Access Role |
      | 0306908681 NM Exclusion Approver Group             | Sanctions & PEP | 0306908681 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306921644 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306921644 TF L1 Analyst Maker Group               | WLM TF          | 0306921644 | TF L1 Analyst Maker               |
      | 0306921644 TF L1 Analyst Maker Group               | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 TF L1 Analyst Checker Group             | WLM TF          | 0306921644 | TF L1 Analyst Checker             |
      | 0306921644 TF L1 Analyst Checker Group             | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 TF L1 Supervisor Group                  | WLM TF          | 0306921644 | TF L1 Supervisor                  |
      | 0306921644 TF L1 Supervisor Group                  | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 TF L1 Local Analyst Maker Group         | WLM TF          | 0306921644 | TF L1 Local Analyst Maker         |
      | 0306921644 TF L1 Local Analyst Maker Group         | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 TF L1 Local Analyst Checker Group       | WLM TF          | 0306921644 | TF L1 Local Analyst Checker       |
      | 0306921644 TF L1 Local Analyst Checker Group       | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 TF L1 Local Supervisor Group            | WLM TF          | 0306921644 | TF L1 Local Supervisor            |
      | 0306921644 TF L1 Local Supervisor Group            | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 TF L2 Local Analyst (Maker) Group       | WLM TF          | 0306921644 | TF L2 Local Analyst (Maker)       |
      | 0306921644 TF L2 Local Analyst (Maker) Group       | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 TF L2 Local AML Officer (Checker) Group | WLM TF          | 0306921644 | TF L2 Local AML Officer (Checker) |
      | 0306921644 TF L2 Local AML Officer (Checker) Group | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 TF Compliance Audit Group               | WLM TF          | 0306921644 | TF Compliance Audit               |
      | 0306921644 TF Compliance Audit Group               | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 TF QA Team                              | WLM TF          | 0306921644 | TF QA Team                        |
      | 0306921644 TF QA Team                              | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 TF Competence Center Manager            | WLM TF          | 0306921644 | TF Competence Center Manager      |
      | 0306921644 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306921644 | NM L1 Analyst Maker               |
      | 0306921644 NM L1 Analyst Maker Group               | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306921644 | NM L1 Analyst Checker             |
      | 0306921644 NM L1 Analyst Checker Group             | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306921644 | NM L1 Local Analyst Maker         |
      | 0306921644 NM L1 Local Analyst Maker Local Group   | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306921644 | NM L1 Local Analyst Checker       |
      | 0306921644 NM L1 Local Analyst Checker Local Group | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 NM L1 Supervisor Group                  | Sanctions & PEP | 0306921644 | NM L1 Supervisor                  |
      | 0306921644 NM L1 Supervisor Group                  | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 NM L1 Local Supervisor Group            | Sanctions & PEP | 0306921644 | NM L1 Supervisor                  |
      | 0306921644 NM L1 Local Supervisor Group            | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306921644 | NM L2 FIUAC HO                    |
      | 0306921644 NM L2 FIUAC HO Group                    | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 NM L2 AML Officer Group                 | Sanctions & PEP | 0306921644 | NM L2 AML Officer                 |
      | 0306921644 NM L2 AML Officer Group                 | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 NM L3 AML Officer Group                 | Sanctions & PEP | 0306921644 | NM L3 AML Officer                 |
      | 0306921644 NM L3 AML Officer Group                 | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 AML Compliance Audit Group              | Sanctions & PEP | 0306921644 | AML Compliance Audit              |
      | 0306921644 AML Compliance Audit Group              | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 NM QA Team Group                        | Sanctions & PEP | 0306921644 | NM QA Team                        |
      | 0306921644 NM QA Team Group                        | WLM             | 0306921644 | WLM Global Watchlists Access Role |
      | 0306921644 NM Exclusion Approver Group             | Sanctions & PEP | 0306921644 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306908683 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306908683 TF L1 Analyst Maker Group               | WLM TF          | 0306908683 | TF L1 Analyst Maker               |
      | 0306908683 TF L1 Analyst Maker Group               | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 TF L1 Analyst Checker Group             | WLM TF          | 0306908683 | TF L1 Analyst Checker             |
      | 0306908683 TF L1 Analyst Checker Group             | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 TF L1 Supervisor Group                  | WLM TF          | 0306908683 | TF L1 Supervisor                  |
      | 0306908683 TF L1 Supervisor Group                  | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 TF L1 Local Analyst Maker Group         | WLM TF          | 0306908683 | TF L1 Local Analyst Maker         |
      | 0306908683 TF L1 Local Analyst Maker Group         | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 TF L1 Local Analyst Checker Group       | WLM TF          | 0306908683 | TF L1 Local Analyst Checker       |
      | 0306908683 TF L1 Local Analyst Checker Group       | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 TF L1 Local Supervisor Group            | WLM TF          | 0306908683 | TF L1 Local Supervisor            |
      | 0306908683 TF L1 Local Supervisor Group            | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 TF L2 Local Analyst (Maker) Group       | WLM TF          | 0306908683 | TF L2 Local Analyst (Maker)       |
      | 0306908683 TF L2 Local Analyst (Maker) Group       | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 TF L2 Local AML Officer (Checker) Group | WLM TF          | 0306908683 | TF L2 Local AML Officer (Checker) |
      | 0306908683 TF L2 Local AML Officer (Checker) Group | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 TF Compliance Audit Group               | WLM TF          | 0306908683 | TF Compliance Audit               |
      | 0306908683 TF Compliance Audit Group               | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 TF QA Team                              | WLM TF          | 0306908683 | TF QA Team                        |
      | 0306908683 TF QA Team                              | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 TF Competence Center Manager            | WLM TF          | 0306908683 | TF Competence Center Manager      |
      | 0306908683 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306908683 | NM L1 Analyst Maker               |
      | 0306908683 NM L1 Analyst Maker Group               | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306908683 | NM L1 Analyst Checker             |
      | 0306908683 NM L1 Analyst Checker Group             | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306908683 | NM L1 Local Analyst Maker         |
      | 0306908683 NM L1 Local Analyst Maker Local Group   | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306908683 | NM L1 Local Analyst Checker       |
      | 0306908683 NM L1 Local Analyst Checker Local Group | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 NM L1 Supervisor Group                  | Sanctions & PEP | 0306908683 | NM L1 Supervisor                  |
      | 0306908683 NM L1 Supervisor Group                  | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 NM L1 Local Supervisor Group            | Sanctions & PEP | 0306908683 | NM L1 Supervisor                  |
      | 0306908683 NM L1 Local Supervisor Group            | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306908683 | NM L2 FIUAC HO                    |
      | 0306908683 NM L2 FIUAC HO Group                    | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 NM L2 AML Officer Group                 | Sanctions & PEP | 0306908683 | NM L2 AML Officer                 |
      | 0306908683 NM L2 AML Officer Group                 | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 NM L3 AML Officer Group                 | Sanctions & PEP | 0306908683 | NM L3 AML Officer                 |
      | 0306908683 NM L3 AML Officer Group                 | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 AML Compliance Audit Group              | Sanctions & PEP | 0306908683 | AML Compliance Audit              |
      | 0306908683 AML Compliance Audit Group              | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 NM QA Team Group                        | Sanctions & PEP | 0306908683 | NM QA Team                        |
      | 0306908683 NM QA Team Group                        | WLM             | 0306908683 | WLM Global Watchlists Access Role |
      | 0306908683 NM Exclusion Approver Group             | Sanctions & PEP | 0306908683 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306936865 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306936865 TF L1 Analyst Maker Group               | WLM TF          | 0306936865 | TF L1 Analyst Maker               |
      | 0306936865 TF L1 Analyst Maker Group               | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 TF L1 Analyst Checker Group             | WLM TF          | 0306936865 | TF L1 Analyst Checker             |
      | 0306936865 TF L1 Analyst Checker Group             | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 TF L1 Supervisor Group                  | WLM TF          | 0306936865 | TF L1 Supervisor                  |
      | 0306936865 TF L1 Supervisor Group                  | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 TF L2 FIUAC HO Maker Group              | WLM TF          | 0306936865 | TF L2 FIUAC HO Maker              |
      | 0306936865 TF L2 FIUAC HO Maker Group              | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 TF L2 FIUAC HO Checker Group            | WLM TF          | 0306936865 | TF L2 FIUAC HO Checker            |
      | 0306936865 TF L2 FIUAC HO Checker Group            | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 TF L1 Local AML Officer Maker Group     | WLM TF          | 0306936865 | TF L1 Local AML Officer Maker     |
      | 0306936865 TF L1 Local AML Officer Maker Group     | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 TF L1 Local AML Officer Checker Group   | WLM TF          | 0306936865 | TF L1 Local AML Officer Checker   |
      | 0306936865 TF L1 Local AML Officer Checker Group   | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 TF L3 AML Function Group                | WLM TF          | 0306936865 | TF L3 AML Function                |
      | 0306936865 TF L3 AML Function Group                | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 TF Compliance Audit Group               | WLM TF          | 0306936865 | TF Compliance Audit               |
      | 0306936865 TF Compliance Audit Group               | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 TF QA Team                              | WLM TF          | 0306936865 | TF QA Team                        |
      | 0306936865 TF QA Team                              | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 TF Competence Center Manager            | WLM TF          | 0306936865 | TF Competence Center Manager      |
      | 0306936865 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306936865 | NM L1 Analyst Maker               |
      | 0306936865 NM L1 Analyst Maker Group               | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306936865 | NM L1 Analyst Checker             |
      | 0306936865 NM L1 Analyst Checker Group             | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306936865 | NM L1 Local Analyst Maker         |
      | 0306936865 NM L1 Local Analyst Maker Local Group   | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306936865 | NM L1 Local Analyst Checker       |
      | 0306936865 NM L1 Local Analyst Checker Local Group | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 NM L1 Supervisor Group                  | Sanctions & PEP | 0306936865 | NM L1 Supervisor                  |
      | 0306936865 NM L1 Supervisor Group                  | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306936865 | NM L2 FIUAC HO                    |
      | 0306936865 NM L2 FIUAC HO Group                    | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 NM L3 AML Officer Group                 | Sanctions & PEP | 0306936865 | NM L3 AML Officer                 |
      | 0306936865 NM L3 AML Officer Group                 | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 AML Compliance Audit Group              | Sanctions & PEP | 0306936865 | AML Compliance Audit              |
      | 0306936865 AML Compliance Audit Group              | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 NM QA Team Group                        | Sanctions & PEP | 0306936865 | NM QA Team                        |
      | 0306936865 NM QA Team Group                        | WLM             | 0306936865 | WLM Global Watchlists Access Role |
      | 0306936865 NM Exclusion Approver Group             | Sanctions & PEP | 0306936865 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0306980094 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306980094 TF L1 Analyst Maker Group               | WLM TF          | 0306980094 | TF L1 Analyst Maker               |
      | 0306980094 TF L1 Analyst Maker Group               | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 TF L1 Analyst Checker Group             | WLM TF          | 0306980094 | TF L1 Analyst Checker             |
      | 0306980094 TF L1 Analyst Checker Group             | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 TF L1 Supervisor Group                  | WLM TF          | 0306980094 | TF L1 Supervisor                  |
      | 0306980094 TF L1 Supervisor Group                  | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 TF L2 FIUAC HO Maker Group              | WLM TF          | 0306980094 | TF L2 FIUAC HO Maker              |
      | 0306980094 TF L2 FIUAC HO Maker Group              | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 TF L2 FIUAC HO Checker Group            | WLM TF          | 0306980094 | TF L2 FIUAC HO Checker            |
      | 0306980094 TF L2 FIUAC HO Checker Group            | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 TF L1 Local AML Officer Maker Group     | WLM TF          | 0306980094 | TF L1 Local AML Officer Maker     |
      | 0306980094 TF L1 Local AML Officer Maker Group     | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 TF L1 Local AML Officer Checker Group   | WLM TF          | 0306980094 | TF L1 Local AML Officer Checker   |
      | 0306980094 TF L1 Local AML Officer Checker Group   | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 TF L3 AML Function Group                | WLM TF          | 0306980094 | TF L3 AML Function                |
      | 0306980094 TF L3 AML Function Group                | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 TF Compliance Audit Group               | WLM TF          | 0306980094 | TF Compliance Audit               |
      | 0306980094 TF Compliance Audit Group               | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 TF QA Team                              | WLM TF          | 0306980094 | TF QA Team                        |
      | 0306980094 TF QA Team                              | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 TF Competence Center Manager            | WLM TF          | 0306980094 | TF Competence Center Manager      |
      | 0306980094 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306980094 | NM L1 Analyst Maker               |
      | 0306980094 NM L1 Analyst Maker Group               | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306980094 | NM L1 Analyst Checker             |
      | 0306980094 NM L1 Analyst Checker Group             | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306980094 | NM L1 Local Analyst Maker         |
      | 0306980094 NM L1 Local Analyst Maker Local Group   | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306980094 | NM L1 Local Analyst Checker       |
      | 0306980094 NM L1 Local Analyst Checker Local Group | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 NM L1 Supervisor Group                  | Sanctions & PEP | 0306980094 | NM L1 Supervisor                  |
      | 0306980094 NM L1 Supervisor Group                  | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 NM L2 FIUAC HO Group                    | Sanctions & PEP | 0306980094 | NM L2 FIUAC HO                    |
      | 0306980094 NM L2 FIUAC HO Group                    | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 NM L3 AML Officer Group                 | Sanctions & PEP | 0306980094 | NM L3 AML Officer                 |
      | 0306980094 NM L3 AML Officer Group                 | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 AML Compliance Audit Group              | Sanctions & PEP | 0306980094 | AML Compliance Audit              |
      | 0306980094 AML Compliance Audit Group              | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 NM QA Team Group                        | Sanctions & PEP | 0306980094 | NM QA Team                        |
      | 0306980094 NM QA Team Group                        | WLM             | 0306980094 | WLM Global Watchlists Access Role |
      | 0306980094 NM Exclusion Approver Group             | Sanctions & PEP | 0306980094 | NM Exclusion Approver             |


  Scenario: I check the groups configuration for 0003800000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0003800000 TF L1 Analyst Maker Group             | WLM TF | 0003800000 | TF L1 Analyst Maker               |
      | 0003800000 TF L1 Analyst Maker Group             | WLM    | 0003800000 | WLM Global Watchlists Access Role |
      | 0003800000 TF L1 Analyst Checker Group           | WLM TF | 0003800000 | TF L1 Analyst Checker             |
      | 0003800000 TF L1 Analyst Checker Group           | WLM    | 0003800000 | WLM Global Watchlists Access Role |
      | 0003800000 TF L1 Supervisor Group                | WLM TF | 0003800000 | TF L1 Supervisor                  |
      | 0003800000 TF L1 Supervisor Group                | WLM    | 0003800000 | WLM Global Watchlists Access Role |
      | 0003800000 TF L2 FIUAC HO Maker Group            | WLM TF | 0003800000 | TF L2 FIUAC HO Maker              |
      | 0003800000 TF L2 FIUAC HO Maker Group            | WLM    | 0003800000 | WLM Global Watchlists Access Role |
      | 0003800000 TF L2 FIUAC HO Checker Group          | WLM TF | 0003800000 | TF L2 FIUAC HO Checker            |
      | 0003800000 TF L2 FIUAC HO Checker Group          | WLM    | 0003800000 | WLM Global Watchlists Access Role |
      | 0003800000 TF L1 Local AML Officer Maker Group   | WLM TF | 0003800000 | TF L1 Local AML Officer Maker     |
      | 0003800000 TF L1 Local AML Officer Maker Group   | WLM    | 0003800000 | WLM Global Watchlists Access Role |
      | 0003800000 TF L1 Local AML Officer Checker Group | WLM TF | 0003800000 | TF L1 Local AML Officer Checker   |
      | 0003800000 TF L1 Local AML Officer Checker Group | WLM    | 0003800000 | WLM Global Watchlists Access Role |
      | 0003800000 TF L3 AML Function Group              | WLM TF | 0003800000 | TF L3 AML Function                |
      | 0003800000 TF L3 AML Function Group              | WLM    | 0003800000 | WLM Global Watchlists Access Role |
      | 0003800000 TF Compliance Audit Group             | WLM TF | 0003800000 | TF Compliance Audit               |
      | 0003800000 TF Compliance Audit Group             | WLM    | 0003800000 | WLM Global Watchlists Access Role |
      | 0003800000 TF QA Team                            | WLM TF | 0003800000 | TF QA Team                        |
      | 0003800000 TF QA Team                            | WLM    | 0003800000 | WLM Global Watchlists Access Role |
      | 0003800000 TF Competence Center Manager          | WLM TF | 0003800000 | TF Competence Center Manager      |


  Scenario: I check the groups configuration for 8003000000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 8003000000 TF L1 Analyst Maker Group             | WLM TF | 8003000000 | TF L1 Analyst Maker               |
      | 8003000000 TF L1 Analyst Maker Group             | WLM    | 8003000000 | WLM Global Watchlists Access Role |
      | 8003000000 TF L1 Analyst Checker Group           | WLM TF | 8003000000 | TF L1 Analyst Checker             |
      | 8003000000 TF L1 Analyst Checker Group           | WLM    | 8003000000 | WLM Global Watchlists Access Role |
      | 8003000000 TF L1 Supervisor Group                | WLM TF | 8003000000 | TF L1 Supervisor                  |
      | 8003000000 TF L1 Supervisor Group                | WLM    | 8003000000 | WLM Global Watchlists Access Role |
      | 8003000000 TF L2 FIUAC HO Maker Group            | WLM TF | 8003000000 | TF L2 FIUAC HO Maker              |
      | 8003000000 TF L2 FIUAC HO Maker Group            | WLM    | 8003000000 | WLM Global Watchlists Access Role |
      | 8003000000 TF L2 FIUAC HO Checker Group          | WLM TF | 8003000000 | TF L2 FIUAC HO Checker            |
      | 8003000000 TF L2 FIUAC HO Checker Group          | WLM    | 8003000000 | WLM Global Watchlists Access Role |
      | 8003000000 TF L1 Local AML Officer Maker Group   | WLM TF | 8003000000 | TF L1 Local AML Officer Maker     |
      | 8003000000 TF L1 Local AML Officer Maker Group   | WLM    | 8003000000 | WLM Global Watchlists Access Role |
      | 8003000000 TF L1 Local AML Officer Checker Group | WLM TF | 8003000000 | TF L1 Local AML Officer Checker   |
      | 8003000000 TF L1 Local AML Officer Checker Group | WLM    | 8003000000 | WLM Global Watchlists Access Role |
      | 8003000000 TF L3 AML Function Group              | WLM TF | 8003000000 | TF L3 AML Function                |
      | 8003000000 TF L3 AML Function Group              | WLM    | 8003000000 | WLM Global Watchlists Access Role |
      | 8003000000 TF Compliance Audit Group             | WLM TF | 8003000000 | TF Compliance Audit               |
      | 8003000000 TF Compliance Audit Group             | WLM    | 8003000000 | WLM Global Watchlists Access Role |
      | 8003000000 TF QA Team                            | WLM TF | 8003000000 | TF QA Team                        |
      | 8003000000 TF QA Team                            | WLM    | 8003000000 | WLM Global Watchlists Access Role |
      | 8003000000 TF Competence Center Manager          | WLM TF | 8003000000 | TF Competence Center Manager      |


  Scenario: I check the groups configuration for 8003100000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 8003100000 TF L1 Analyst Maker Group             | WLM TF | 8003100000 | TF L1 Analyst Maker               |
      | 8003100000 TF L1 Analyst Maker Group             | WLM    | 8003100000 | WLM Global Watchlists Access Role |
      | 8003100000 TF L1 Analyst Checker Group           | WLM TF | 8003100000 | TF L1 Analyst Checker             |
      | 8003100000 TF L1 Analyst Checker Group           | WLM    | 8003100000 | WLM Global Watchlists Access Role |
      | 8003100000 TF L1 Supervisor Group                | WLM TF | 8003100000 | TF L1 Supervisor                  |
      | 8003100000 TF L1 Supervisor Group                | WLM    | 8003100000 | WLM Global Watchlists Access Role |
      | 8003100000 TF L2 FIUAC HO Maker Group            | WLM TF | 8003100000 | TF L2 FIUAC HO Maker              |
      | 8003100000 TF L2 FIUAC HO Maker Group            | WLM    | 8003100000 | WLM Global Watchlists Access Role |
      | 8003100000 TF L2 FIUAC HO Checker Group          | WLM TF | 8003100000 | TF L2 FIUAC HO Checker            |
      | 8003100000 TF L2 FIUAC HO Checker Group          | WLM    | 8003100000 | WLM Global Watchlists Access Role |
      | 8003100000 TF L1 Local AML Officer Maker Group   | WLM TF | 8003100000 | TF L1 Local AML Officer Maker     |
      | 8003100000 TF L1 Local AML Officer Maker Group   | WLM    | 8003100000 | WLM Global Watchlists Access Role |
      | 8003100000 TF L1 Local AML Officer Checker Group | WLM TF | 8003100000 | TF L1 Local AML Officer Checker   |
      | 8003100000 TF L1 Local AML Officer Checker Group | WLM    | 8003100000 | WLM Global Watchlists Access Role |
      | 8003100000 TF L3 AML Function Group              | WLM TF | 8003100000 | TF L3 AML Function                |
      | 8003100000 TF L3 AML Function Group              | WLM    | 8003100000 | WLM Global Watchlists Access Role |
      | 8003100000 TF Compliance Audit Group             | WLM TF | 8003100000 | TF Compliance Audit               |
      | 8003100000 TF Compliance Audit Group             | WLM    | 8003100000 | WLM Global Watchlists Access Role |
      | 8003100000 TF QA Team                            | WLM TF | 8003100000 | TF QA Team                        |
      | 8003100000 TF QA Team                            | WLM    | 8003100000 | WLM Global Watchlists Access Role |
      | 8003100000 TF Competence Center Manager          | WLM TF | 8003100000 | TF Competence Center Manager      |


  Scenario: I check the groups configuration for 8002300000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 8002300000 TF L1 Analyst Maker Group             | WLM TF | 8002300000 | TF L1 Analyst Maker               |
      | 8002300000 TF L1 Analyst Maker Group             | WLM    | 8002300000 | WLM Global Watchlists Access Role |
      | 8002300000 TF L1 Analyst Checker Group           | WLM TF | 8002300000 | TF L1 Analyst Checker             |
      | 8002300000 TF L1 Analyst Checker Group           | WLM    | 8002300000 | WLM Global Watchlists Access Role |
      | 8002300000 TF L1 Supervisor Group                | WLM TF | 8002300000 | TF L1 Supervisor                  |
      | 8002300000 TF L1 Supervisor Group                | WLM    | 8002300000 | WLM Global Watchlists Access Role |
      | 8002300000 TF L2 FIUAC HO Maker Group            | WLM TF | 8002300000 | TF L2 FIUAC HO Maker              |
      | 8002300000 TF L2 FIUAC HO Maker Group            | WLM    | 8002300000 | WLM Global Watchlists Access Role |
      | 8002300000 TF L2 FIUAC HO Checker Group          | WLM TF | 8002300000 | TF L2 FIUAC HO Checker            |
      | 8002300000 TF L2 FIUAC HO Checker Group          | WLM    | 8002300000 | WLM Global Watchlists Access Role |
      | 8002300000 TF L1 Local AML Officer Maker Group   | WLM TF | 8002300000 | TF L1 Local AML Officer Maker     |
      | 8002300000 TF L1 Local AML Officer Maker Group   | WLM    | 8002300000 | WLM Global Watchlists Access Role |
      | 8002300000 TF L1 Local AML Officer Checker Group | WLM TF | 8002300000 | TF L1 Local AML Officer Checker   |
      | 8002300000 TF L1 Local AML Officer Checker Group | WLM    | 8002300000 | WLM Global Watchlists Access Role |
      | 8002300000 TF L3 AML Function Group              | WLM TF | 8002300000 | TF L3 AML Function                |
      | 8002300000 TF L3 AML Function Group              | WLM    | 8002300000 | WLM Global Watchlists Access Role |
      | 8002300000 TF Compliance Audit Group             | WLM TF | 8002300000 | TF Compliance Audit               |
      | 8002300000 TF Compliance Audit Group             | WLM    | 8002300000 | WLM Global Watchlists Access Role |
      | 8002300000 TF QA Team                            | WLM TF | 8002300000 | TF QA Team                        |
      | 8002300000 TF QA Team                            | WLM    | 8002300000 | WLM Global Watchlists Access Role |
      | 8002300000 TF Competence Center Manager          | WLM TF | 8002300000 | TF Competence Center Manager      |


  Scenario: I check the groups configuration for 8000700000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 8000700000 TF L1 Analyst Maker Group             | WLM TF | 8000700000 | TF L1 Analyst Maker               |
      | 8000700000 TF L1 Analyst Maker Group             | WLM    | 8000700000 | WLM Global Watchlists Access Role |
      | 8000700000 TF L1 Analyst Checker Group           | WLM TF | 8000700000 | TF L1 Analyst Checker             |
      | 8000700000 TF L1 Analyst Checker Group           | WLM    | 8000700000 | WLM Global Watchlists Access Role |
      | 8000700000 TF L1 Supervisor Group                | WLM TF | 8000700000 | TF L1 Supervisor                  |
      | 8000700000 TF L1 Supervisor Group                | WLM    | 8000700000 | WLM Global Watchlists Access Role |
      | 8000700000 TF L2 FIUAC HO Maker Group            | WLM TF | 8000700000 | TF L2 FIUAC HO Maker              |
      | 8000700000 TF L2 FIUAC HO Maker Group            | WLM    | 8000700000 | WLM Global Watchlists Access Role |
      | 8000700000 TF L2 FIUAC HO Checker Group          | WLM TF | 8000700000 | TF L2 FIUAC HO Checker            |
      | 8000700000 TF L2 FIUAC HO Checker Group          | WLM    | 8000700000 | WLM Global Watchlists Access Role |
      | 8000700000 TF L1 Local AML Officer Maker Group   | WLM TF | 8000700000 | TF L1 Local AML Officer Maker     |
      | 8000700000 TF L1 Local AML Officer Maker Group   | WLM    | 8000700000 | WLM Global Watchlists Access Role |
      | 8000700000 TF L1 Local AML Officer Checker Group | WLM TF | 8000700000 | TF L1 Local AML Officer Checker   |
      | 8000700000 TF L1 Local AML Officer Checker Group | WLM    | 8000700000 | WLM Global Watchlists Access Role |
      | 8000700000 TF L3 AML Function Group              | WLM TF | 8000700000 | TF L3 AML Function                |
      | 8000700000 TF L3 AML Function Group              | WLM    | 8000700000 | WLM Global Watchlists Access Role |
      | 8000700000 TF Compliance Audit Group             | WLM TF | 8000700000 | TF Compliance Audit               |
      | 8000700000 TF Compliance Audit Group             | WLM    | 8000700000 | WLM Global Watchlists Access Role |
      | 8000700000 TF QA Team                            | WLM TF | 8000700000 | TF QA Team                        |
      | 8000700000 TF QA Team                            | WLM    | 8000700000 | WLM Global Watchlists Access Role |
      | 8000700000 TF Competence Center Manager          | WLM TF | 8000700000 | TF Competence Center Manager      |


  Scenario: I check the groups configuration for 8002600000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 8002600000 TF L1 Analyst Maker Group             | WLM TF | 8002600000 | TF L1 Analyst Maker               |
      | 8002600000 TF L1 Analyst Maker Group             | WLM    | 8002600000 | WLM Global Watchlists Access Role |
      | 8002600000 TF L1 Analyst Checker Group           | WLM TF | 8002600000 | TF L1 Analyst Checker             |
      | 8002600000 TF L1 Analyst Checker Group           | WLM    | 8002600000 | WLM Global Watchlists Access Role |
      | 8002600000 TF L1 Supervisor Group                | WLM TF | 8002600000 | TF L1 Supervisor                  |
      | 8002600000 TF L1 Supervisor Group                | WLM    | 8002600000 | WLM Global Watchlists Access Role |
      | 8002600000 TF L2 FIUAC HO Maker Group            | WLM TF | 8002600000 | TF L2 FIUAC HO Maker              |
      | 8002600000 TF L2 FIUAC HO Maker Group            | WLM    | 8002600000 | WLM Global Watchlists Access Role |
      | 8002600000 TF L2 FIUAC HO Checker Group          | WLM TF | 8002600000 | TF L2 FIUAC HO Checker            |
      | 8002600000 TF L2 FIUAC HO Checker Group          | WLM    | 8002600000 | WLM Global Watchlists Access Role |
      | 8002600000 TF L1 Local AML Officer Maker Group   | WLM TF | 8002600000 | TF L1 Local AML Officer Maker     |
      | 8002600000 TF L1 Local AML Officer Maker Group   | WLM    | 8002600000 | WLM Global Watchlists Access Role |
      | 8002600000 TF L1 Local AML Officer Checker Group | WLM TF | 8002600000 | TF L1 Local AML Officer Checker   |
      | 8002600000 TF L1 Local AML Officer Checker Group | WLM    | 8002600000 | WLM Global Watchlists Access Role |
      | 8002600000 TF L3 AML Function Group              | WLM TF | 8002600000 | TF L3 AML Function                |
      | 8002600000 TF L3 AML Function Group              | WLM    | 8002600000 | WLM Global Watchlists Access Role |
      | 8002600000 TF Compliance Audit Group             | WLM TF | 8002600000 | TF Compliance Audit               |
      | 8002600000 TF Compliance Audit Group             | WLM    | 8002600000 | WLM Global Watchlists Access Role |
      | 8002600000 TF QA Team                            | WLM TF | 8002600000 | TF QA Team                        |
      | 8002600000 TF QA Team                            | WLM    | 8002600000 | WLM Global Watchlists Access Role |
      | 8002600000 TF Competence Center Manager          | WLM TF | 8002600000 | TF Competence Center Manager      |


  Scenario: I check the groups configuration for 0003700000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0003700000 TF L1 Analyst Maker Group             | WLM TF | 0003700000 | TF L1 Analyst Maker               |
      | 0003700000 TF L1 Analyst Maker Group             | WLM    | 0003700000 | WLM Global Watchlists Access Role |
      | 0003700000 TF L1 Analyst Checker Group           | WLM TF | 0003700000 | TF L1 Analyst Checker             |
      | 0003700000 TF L1 Analyst Checker Group           | WLM    | 0003700000 | WLM Global Watchlists Access Role |
      | 0003700000 TF L1 Supervisor Group                | WLM TF | 0003700000 | TF L1 Supervisor                  |
      | 0003700000 TF L1 Supervisor Group                | WLM    | 0003700000 | WLM Global Watchlists Access Role |
      | 0003700000 TF L2 FIUAC HO Maker Group            | WLM TF | 0003700000 | TF L2 FIUAC HO Maker              |
      | 0003700000 TF L2 FIUAC HO Maker Group            | WLM    | 0003700000 | WLM Global Watchlists Access Role |
      | 0003700000 TF L2 FIUAC HO Checker Group          | WLM TF | 0003700000 | TF L2 FIUAC HO Checker            |
      | 0003700000 TF L2 FIUAC HO Checker Group          | WLM    | 0003700000 | WLM Global Watchlists Access Role |
      | 0003700000 TF L1 Local AML Officer Maker Group   | WLM TF | 0003700000 | TF L1 Local AML Officer Maker     |
      | 0003700000 TF L1 Local AML Officer Maker Group   | WLM    | 0003700000 | WLM Global Watchlists Access Role |
      | 0003700000 TF L1 Local AML Officer Checker Group | WLM TF | 0003700000 | TF L1 Local AML Officer Checker   |
      | 0003700000 TF L1 Local AML Officer Checker Group | WLM    | 0003700000 | WLM Global Watchlists Access Role |
      | 0003700000 TF L3 AML Function Group              | WLM TF | 0003700000 | TF L3 AML Function                |
      | 0003700000 TF L3 AML Function Group              | WLM    | 0003700000 | WLM Global Watchlists Access Role |
      | 0003700000 TF Compliance Audit Group             | WLM TF | 0003700000 | TF Compliance Audit               |
      | 0003700000 TF Compliance Audit Group             | WLM    | 0003700000 | WLM Global Watchlists Access Role |
      | 0003700000 TF QA Team                            | WLM TF | 0003700000 | TF QA Team                        |
      | 0003700000 TF QA Team                            | WLM    | 0003700000 | WLM Global Watchlists Access Role |
      | 0003700000 TF Competence Center Manager          | WLM TF | 0003700000 | TF Competence Center Manager      |


  Scenario: I check the groups configuration for 8003200000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 8003200000 TF L1 Analyst Maker Group             | WLM TF | 8003200000 | TF L1 Analyst Maker               |
      | 8003200000 TF L1 Analyst Maker Group             | WLM    | 8003200000 | WLM Global Watchlists Access Role |
      | 8003200000 TF L1 Analyst Checker Group           | WLM TF | 8003200000 | TF L1 Analyst Checker             |
      | 8003200000 TF L1 Analyst Checker Group           | WLM    | 8003200000 | WLM Global Watchlists Access Role |
      | 8003200000 TF L1 Supervisor Group                | WLM TF | 8003200000 | TF L1 Supervisor                  |
      | 8003200000 TF L1 Supervisor Group                | WLM    | 8003200000 | WLM Global Watchlists Access Role |
      | 8003200000 TF L2 FIUAC HO Maker Group            | WLM TF | 8003200000 | TF L2 FIUAC HO Maker              |
      | 8003200000 TF L2 FIUAC HO Maker Group            | WLM    | 8003200000 | WLM Global Watchlists Access Role |
      | 8003200000 TF L2 FIUAC HO Checker Group          | WLM TF | 8003200000 | TF L2 FIUAC HO Checker            |
      | 8003200000 TF L2 FIUAC HO Checker Group          | WLM    | 8003200000 | WLM Global Watchlists Access Role |
      | 8003200000 TF L1 Local AML Officer Maker Group   | WLM TF | 8003200000 | TF L1 Local AML Officer Maker     |
      | 8003200000 TF L1 Local AML Officer Maker Group   | WLM    | 8003200000 | WLM Global Watchlists Access Role |
      | 8003200000 TF L1 Local AML Officer Checker Group | WLM TF | 8003200000 | TF L1 Local AML Officer Checker   |
      | 8003200000 TF L1 Local AML Officer Checker Group | WLM    | 8003200000 | WLM Global Watchlists Access Role |
      | 8003200000 TF L3 AML Function Group              | WLM TF | 8003200000 | TF L3 AML Function                |
      | 8003200000 TF L3 AML Function Group              | WLM    | 8003200000 | WLM Global Watchlists Access Role |
      | 8003200000 TF Compliance Audit Group             | WLM TF | 8003200000 | TF Compliance Audit               |
      | 8003200000 TF Compliance Audit Group             | WLM    | 8003200000 | WLM Global Watchlists Access Role |
      | 8003200000 TF QA Team                            | WLM TF | 8003200000 | TF QA Team                        |
      | 8003200000 TF QA Team                            | WLM    | 8003200000 | WLM Global Watchlists Access Role |
      | 8003200000 TF Competence Center Manager          | WLM TF | 8003200000 | TF Competence Center Manager      |


  Scenario: I check the groups configuration for 0003500000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0003500000 TF L1 Analyst Maker Group             | WLM TF | 0003500000 | TF L1 Analyst Maker               |
      | 0003500000 TF L1 Analyst Maker Group             | WLM    | 0003500000 | WLM Global Watchlists Access Role |
      | 0003500000 TF L1 Analyst Checker Group           | WLM TF | 0003500000 | TF L1 Analyst Checker             |
      | 0003500000 TF L1 Analyst Checker Group           | WLM    | 0003500000 | WLM Global Watchlists Access Role |
      | 0003500000 TF L1 Supervisor Group                | WLM TF | 0003500000 | TF L1 Supervisor                  |
      | 0003500000 TF L1 Supervisor Group                | WLM    | 0003500000 | WLM Global Watchlists Access Role |
      | 0003500000 TF L2 FIUAC HO Maker Group            | WLM TF | 0003500000 | TF L2 FIUAC HO Maker              |
      | 0003500000 TF L2 FIUAC HO Maker Group            | WLM    | 0003500000 | WLM Global Watchlists Access Role |
      | 0003500000 TF L2 FIUAC HO Checker Group          | WLM TF | 0003500000 | TF L2 FIUAC HO Checker            |
      | 0003500000 TF L2 FIUAC HO Checker Group          | WLM    | 0003500000 | WLM Global Watchlists Access Role |
      | 0003500000 TF L1 Local AML Officer Maker Group   | WLM TF | 0003500000 | TF L1 Local AML Officer Maker     |
      | 0003500000 TF L1 Local AML Officer Maker Group   | WLM    | 0003500000 | WLM Global Watchlists Access Role |
      | 0003500000 TF L1 Local AML Officer Checker Group | WLM TF | 0003500000 | TF L1 Local AML Officer Checker   |
      | 0003500000 TF L1 Local AML Officer Checker Group | WLM    | 0003500000 | WLM Global Watchlists Access Role |
      | 0003500000 TF L3 AML Function Group              | WLM TF | 0003500000 | TF L3 AML Function                |
      | 0003500000 TF L3 AML Function Group              | WLM    | 0003500000 | WLM Global Watchlists Access Role |
      | 0003500000 TF Compliance Audit Group             | WLM TF | 0003500000 | TF Compliance Audit               |
      | 0003500000 TF Compliance Audit Group             | WLM    | 0003500000 | WLM Global Watchlists Access Role |
      | 0003500000 TF QA Team                            | WLM TF | 0003500000 | TF QA Team                        |
      | 0003500000 TF QA Team                            | WLM    | 0003500000 | WLM Global Watchlists Access Role |
      | 0003500000 TF Competence Center Manager          | WLM TF | 0003500000 | TF Competence Center Manager      |


  Scenario: I check the groups configuration for 8006100000 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 8006100000 TF L1 Analyst Maker Group             | WLM TF | 8006100000 | TF L1 Analyst Maker               |
      | 8006100000 TF L1 Analyst Maker Group             | WLM    | 8006100000 | WLM Global Watchlists Access Role |
      | 8006100000 TF L1 Analyst Checker Group           | WLM TF | 8006100000 | TF L1 Analyst Checker             |
      | 8006100000 TF L1 Analyst Checker Group           | WLM    | 8006100000 | WLM Global Watchlists Access Role |
      | 8006100000 TF L1 Supervisor Group                | WLM TF | 8006100000 | TF L1 Supervisor                  |
      | 8006100000 TF L1 Supervisor Group                | WLM    | 8006100000 | WLM Global Watchlists Access Role |
      | 8006100000 TF L2 FIUAC HO Maker Group            | WLM TF | 8006100000 | TF L2 FIUAC HO Maker              |
      | 8006100000 TF L2 FIUAC HO Maker Group            | WLM    | 8006100000 | WLM Global Watchlists Access Role |
      | 8006100000 TF L2 FIUAC HO Checker Group          | WLM TF | 8006100000 | TF L2 FIUAC HO Checker            |
      | 8006100000 TF L2 FIUAC HO Checker Group          | WLM    | 8006100000 | WLM Global Watchlists Access Role |
      | 8006100000 TF L1 Local AML Officer Maker Group   | WLM TF | 8006100000 | TF L1 Local AML Officer Maker     |
      | 8006100000 TF L1 Local AML Officer Maker Group   | WLM    | 8006100000 | WLM Global Watchlists Access Role |
      | 8006100000 TF L1 Local AML Officer Checker Group | WLM TF | 8006100000 | TF L1 Local AML Officer Checker   |
      | 8006100000 TF L1 Local AML Officer Checker Group | WLM    | 8006100000 | WLM Global Watchlists Access Role |
      | 8006100000 TF L3 AML Function Group              | WLM TF | 8006100000 | TF L3 AML Function                |
      | 8006100000 TF L3 AML Function Group              | WLM    | 8006100000 | WLM Global Watchlists Access Role |
      | 8006100000 TF Compliance Audit Group             | WLM TF | 8006100000 | TF Compliance Audit               |
      | 8006100000 TF Compliance Audit Group             | WLM    | 8006100000 | WLM Global Watchlists Access Role |
      | 8006100000 TF QA Team                            | WLM TF | 8006100000 | TF QA Team                        |
      | 8006100000 TF QA Team                            | WLM    | 8006100000 | WLM Global Watchlists Access Role |
      | 8006100000 TF Competence Center Manager          | WLM TF | 8006100000 | TF Competence Center Manager      |

  @T3_04_02_Group
  Scenario: I check the groups configuration for Group specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | NM Governance 2 Group                     | Sanctions & PEP             | GRO | NM Governance 2                     |
      | NM Governance 2 Group                     | WLM                         | GRO | WLM Global Watchlists Access Role   |
      | AML Compliance Audit Group                | Sanctions & PEP             | GRO | AML Compliance Audit                |
      | AML Compliance Audit Group                | WLM                         | GRO | WLM Global Watchlists Access Role   |
      | NM Exclusion Approver Group               | Sanctions & PEP             | GRO | NM Exclusion Approver               |
      | ISP Administrator Group                   | Top Level                   | GRO | ISP Administrator Role              |
# In Payment filtering package
#      | TF First Level Control Group              | WLM TF                      | GRO | TF First Level Control              |
#      | TF First Level Control Group              | WLM                         | GRO | WLM Global Watchlists Access Role    |
#      | TF Second Level Control Group             | WLM TF                      | GRO | TF Second Level Control             |
#      | TF Second Level Control Group             | WLM                         | GRO | WLM Global Watchlists Access Role    |
#      | TF Third Level Control Group              | WLM TF                      | GRO | TF Third Level Control              |
#      | TF Third Level Control Group              | WLM                         | GRO | WLM Global Watchlists Access Role    |
#      | TF Governance 2 Group                     | WLM TF                      | GRO | TF Governance 2                     |
#      | TF Governance 2 Group                     | WLM                         | GRO | WLM Global Watchlists Access Role    |
#      | TF Compliance Audit Group                 | WLM TF                      | GRO | TF Compliance Audit                 |
#      | TF Compliance Audit Group                 | WLM                         | GRO | WLM Global Watchlists Access Role    |
      | AML Optimization Data Analyst Basic Group | Top Level                   | GRO | AML Optimization Data Analyst Basic |
      | AMLCB  Investigator Report Group          | AML - Correspondent Banking | GRO | SNA_search_search                   |
      | EIM Development Group                     | Top Level                   | GRO | Approver                            |
      | AMLCB  Investigator Report Group          | AML - Correspondent Banking | GRO | Command And Control Report Builder  |
      | EIM Development Group                     | Top Level                   | GRO | EIM Alert Case Interface            |
      | AML Optimization Analyst Group            | Top Level                   | GRO | AML Optimization Data Analyst       |
      | EIM Development Group                     | Top Level                   | GRO | Workflow Designer                   |
      | EIM Development Group                     | Top Level                   | GRO | EIM Associated Party Write          |
      | EIM Development Group                     | Top Level                   | GRO | Workflow Rules Supervisor           |
      | WLM Supervisor Reports Group              | WLM                         | GRO | Command And Control Report Builder  |
      | AMLCB Supervisor Report Group             | AML - Correspondent Banking | GRO | SNA_search_search                   |
      | EIM Development Group                     | Top Level                   | GRO | Queuing and Routing Administrator   |
      | EIM Development Group                     | Top Level                   | GRO | Queue Subscriber                    |
      | EIM Development Group                     | Top Level                   | GRO | Command And Control Administrator   |
      | EIM Development Group                     | Top Level                   | GRO | EIM Alert Investigator              |
      | EIM Development Group                     | Top Level                   | GRO | EIM Development Role                |
      | WLM Administration List Group             | WLM                         | GRO | WLM Administration List Role        |
      | EIM Development Group                     | Top Level                   | GRO | Administration Role                 |
      | EIM Development Group                     | Top Level                   | GRO | Case Management Administrator       |
      | AMLCB Supervisor Report Group             | AML - Correspondent Banking | GRO | Command And Control Report Builder  |
      | WLM Investigator Reports Group            | WLM                         | GRO | Command And Control Report Builder  |
      | EIM Development Group                     | Top Level                   | GRO | Queue Supervisor                    |
      | EIM Development Group                     | Top Level                   | GRO | FTS Full Configuration Role         |
      | EIM Development Group                     | Top Level                   | GRO | EIM Associated Party Read Only      |
      | EIM Development Group                     | Top Level                   | GRO | EIM Case Investigator               |
      | EIM Development Group                     | Top Level                   | GRO | EIM Case QA                         |
      | EIM Development Group                     | Top Level                   | GRO | Command And Control Report Builder  |
      | AML Optimization Supervisor Group         | Top Level                   | GRO | AML Optimization Supervisor         |
      | EIM Development Group                     | Top Level                   | GRO | Case Management Role                |


  Scenario: I check the groups configuration for 0306901595 specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | 0306901595 TF L1 Analyst Maker Group               | WLM TF          | 0306901595 | TF L1 Analyst Maker               |
      | 0306901595 TF L1 Analyst Maker Group               | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 TF L1 Analyst Checker Group             | WLM TF          | 0306901595 | TF L1 Analyst Checker             |
      | 0306901595 TF L1 Analyst Checker Group             | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 TF L1 Supervisor Group                  | WLM TF          | 0306901595 | TF L1 Supervisor                  |
      | 0306901595 TF L1 Supervisor Group                  | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 TF Compliance Audit Group               | WLM TF          | 0306901595 | TF Compliance Audit               |
      | 0306901595 TF Compliance Audit Group               | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 TF QA Team                              | WLM TF          | 0306901595 | TF QA Team                        |
      | 0306901595 TF QA Team                              | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 TF Competence Center Manager            | WLM TF          | 0306901595 | TF Competence Center Manager      |
      | 0306901595 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306901595 | NM L1 Analyst Maker               |
      | 0306901595 NM L1 Analyst Maker Group               | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306901595 | NM L1 Analyst Checker             |
      | 0306901595 NM L1 Analyst Checker Group             | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306901595 | NM L1 Local Analyst Maker         |
      | 0306901595 NM L1 Local Analyst Maker Local Group   | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306901595 | NM L1 Local Analyst Checker       |
      | 0306901595 NM L1 Local Analyst Checker Local Group | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 NM L1 Supervisor Group                  | Sanctions & PEP | 0306901595 | NM L1 Supervisor                  |
      | 0306901595 NM L1 Supervisor Group                  | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 AML Compliance Audit Group              | Sanctions & PEP | 0306901595 | AML Compliance Audit              |
      | 0306901595 AML Compliance Audit Group              | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 NM QA Team Group                        | Sanctions & PEP | 0306901595 | NM QA Team                        |
      | 0306901595 NM QA Team Group                        | WLM             | 0306901595 | WLM Global Watchlists Access Role |
      | 0306901595 NM Exclusion Approver Group             | Sanctions & PEP | 0306901595 | NM Exclusion Approver             |
