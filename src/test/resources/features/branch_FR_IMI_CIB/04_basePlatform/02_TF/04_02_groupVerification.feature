#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF_02
Feature: 04 Base platform - 02 - Groups configuration

  Scenario: I check the groups configuration for Intesa Sanpaolo orgunit
    # WLM S&P, Transaction Filtering, HO perimiter
    # Group 1
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0101800 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306900000 | TF L1 Analyst Maker                   |
      | 0101800 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306900000 | TF L1 Analyst Checker                 |
      | 0101800 TF L1 Supervisor Group                   | Transaction Filtering          | 0306900000 | TF L1 Supervisor                      |
      | 0101800 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306900000 | TF L2 FIUAC HO Maker                  |
      | 0101800 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306900000 | TF L2 FIUAC HO Checker                |
#      This group should not be configured anymore
#      | 0101800 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306900000 | TF L1 Local AML Officer Checker Group |
#      | 0101800 TF L3 AML Function Group                 | Transaction Filtering          | 0306900000 | TF L3 AML Function Group              |
      | 0101800 TF Compliance Audit Group                | Transaction Filtering          | 0306900000 | TF Compliance Audit                   |
      | 0101800 TF QA Team                               | Transaction Filtering          | 0306900000 | TF QA Team                            |
      | 0101800 TF Competence Center Manager             | Transaction Filtering          | 0306900000 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0101800 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306900000 | NM L1 Analyst Maker                   |
      | 0101800 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306900000 | NM L1 Analyst Checker                 |
      | 0101800 NM L1 Supervisor Group                   | Sanctions & PEP | 0306900000 | NM L1 Supervisor                      |
      | 0101800 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306900000 | NM L2 FIUAC HO                        |
      | 0101800 AML Compliance Audit Group               | Sanctions & PEP | 0306900000 | AML Compliance Audit                  |
      | 0101800 NM QA Team Group                         | Sanctions & PEP | 0306900000 | NM QA Team                            |
      | 0101800 NM Exclusion Approver Group              | Sanctions & PEP | 0306900000 | NM Exclusion Approver                 |
      | 0101800 WLM Global Watchlists Read Access Group  | WLM             | 0306900000 | WLM Std Lists Read Access Role        |
      | 0101800 WLM Global Watchlists Write Access Group | WLM             | 0306900000 | WLM Std Lists Write Access Role       |
# END

  Scenario: I check the groups configuration for Fideuram orgunit
    # WLM S&P, Transaction Filtering, HO perimiter
    # Group 1
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0903296 TF L1 Analyst Maker Group                | Transaction Filtering          | 0329600000 | TF L1 Analyst Maker                   |
      | 0903296 TF L1 Analyst Checker Group              | Transaction Filtering          | 0329600000 | TF L1 Analyst Checker                 |
      | 0903296 TF L1 Supervisor Group                   | Transaction Filtering          | 0329600000 | TF L1 Supervisor                      |
      | 0903296 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0329600000 | TF L2 FIUAC HO Maker                  |
      | 0903296 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0329600000 | TF L2 FIUAC HO Checker                |
#      This group should not be configured anymore
#      | 0903296 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0329600000 | TF L1 Local AML Officer Checker Group |
#      | 0903296 TF L3 AML Function Group                 | Transaction Filtering          | 0329600000 | TF L3 AML Function Group              |
      | 0903296 TF Compliance Audit Group                | Transaction Filtering          | 0329600000 | TF Compliance Audit                   |
      | 0903296 TF QA Team                               | Transaction Filtering          | 0329600000 | TF QA Team                            |
      | 0903296 TF Competence Center Manager             | Transaction Filtering          | 0329600000 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0903296 NM L1 Analyst Maker Group                | Sanctions & PEP | 0329600000 | NM L1 Analyst Maker                   |
      | 0903296 NM L1 Analyst Checker Group              | Sanctions & PEP | 0329600000 | NM L1 Analyst Checker                 |
      | 0903296 NM L1 Supervisor Group                   | Sanctions & PEP | 0329600000 | NM L1 Supervisor                      |
      | 0903296 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0329600000 | NM L2 FIUAC HO                        |
      | 0903296 AML Compliance Audit Group               | Sanctions & PEP | 0329600000 | AML Compliance Audit                  |
      | 0903296 NM QA Team Group                         | Sanctions & PEP | 0329600000 | NM QA Team                            |
      | 0903296 NM Exclusion Approver Group              | Sanctions & PEP | 0329600000 | NM Exclusion Approver                 |
      | 0903296 WLM Global Watchlists Read Access Group  | WLM             | 0329600000 | WLM Std Lists Read Access Role        |
      | 0903296 WLM Global Watchlists Write Access Group | WLM             | 0329600000 | WLM Std Lists Write Access Role       |
# END

  Scenario: I check the groups configuration for ISP Private Banking orgunit
    # WLM S&P, Transaction Filtering, HO perimiter
    # Group 1
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 2403239 TF L1 Analyst Maker Group                | Transaction Filtering          | 0323900000 | TF L1 Analyst Maker                   |
      | 2403239 TF L1 Analyst Checker Group              | Transaction Filtering          | 0323900000 | TF L1 Analyst Checker                 |
      | 2403239 TF L1 Supervisor Group                   | Transaction Filtering          | 0323900000 | TF L1 Supervisor                      |
      | 2403239 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0323900000 | TF L2 FIUAC HO Maker                  |
      | 2403239 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0323900000 | TF L2 FIUAC HO Checker                |
#      This group should not be configured anymore
#      | 2403239 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0323900000 | TF L1 Local AML Officer Checker Group |
#      | 2403239 TF L3 AML Function Group                 | Transaction Filtering          | 0323900000 | TF L3 AML Function Group              |
      | 2403239 TF Compliance Audit Group                | Transaction Filtering          | 0323900000 | TF Compliance Audit                   |
      | 2403239 TF QA Team                               | Transaction Filtering          | 0323900000 | TF QA Team                            |
      | 2403239 TF Competence Center Manager             | Transaction Filtering          | 0323900000 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 2403239 NM L1 Analyst Maker Group                | Sanctions & PEP | 0323900000 | NM L1 Analyst Maker                   |
      | 2403239 NM L1 Analyst Checker Group              | Sanctions & PEP | 0323900000 | NM L1 Analyst Checker                 |
      | 2403239 NM L1 Supervisor Group                   | Sanctions & PEP | 0323900000 | NM L1 Supervisor                      |
      | 2403239 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0323900000 | NM L2 FIUAC HO                        |
      | 2403239 AML Compliance Audit Group               | Sanctions & PEP | 0323900000 | AML Compliance Audit                  |
      | 2403239 NM QA Team Group                         | Sanctions & PEP | 0323900000 | NM QA Team                            |
      | 2403239 NM Exclusion Approver Group              | Sanctions & PEP | 0323900000 | NM Exclusion Approver                 |
      | 2403239 WLM Global Watchlists Read Access Group  | WLM             | 0323900000 | WLM Std Lists Read Access Role        |
      | 2403239 WLM Global Watchlists Write Access Group | WLM             | 0323900000 | WLM Std Lists Write Access Role       |
# END

  Scenario: I check the groups configuration for ISYBank orgunit
    # WLM S&P, Transaction Filtering, HO perimiter
    # Group 1
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 3503385 TF L1 Analyst Maker Group                | Transaction Filtering          | 0338500000 | TF L1 Analyst Maker                   |
      | 3503385 TF L1 Analyst Checker Group              | Transaction Filtering          | 0338500000 | TF L1 Analyst Checker                 |
      | 3503385 TF L1 Supervisor Group                   | Transaction Filtering          | 0338500000 | TF L1 Supervisor                      |
      | 3503385 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0338500000 | TF L2 FIUAC HO Maker                  |
      | 3503385 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0338500000 | TF L2 FIUAC HO Checker                |
#      This group should not be configured anymore
#      | 3503385 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0338500000 | TF L1 Local AML Officer Checker Group |
#      | 3503385 TF L3 AML Function Group                 | Transaction Filtering          | 0338500000 | TF L3 AML Function Group              |
      | 3503385 TF Compliance Audit Group                | Transaction Filtering          | 0338500000 | TF Compliance Audit                   |
      | 3503385 TF QA Team                               | Transaction Filtering          | 0338500000 | TF QA Team                            |
      | 3503385 TF Competence Center Manager             | Transaction Filtering          | 0338500000 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 3503385 NM L1 Analyst Maker Group                | Sanctions & PEP | 0338500000 | NM L1 Analyst Maker                   |
      | 3503385 NM L1 Analyst Checker Group              | Sanctions & PEP | 0338500000 | NM L1 Analyst Checker                 |
      | 3503385 NM L1 Supervisor Group                   | Sanctions & PEP | 0338500000 | NM L1 Supervisor                      |
      | 3503385 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0338500000 | NM L2 FIUAC HO                        |
      | 3503385 AML Compliance Audit Group               | Sanctions & PEP | 0338500000 | AML Compliance Audit                  |
      | 3503385 NM QA Team Group                         | Sanctions & PEP | 0338500000 | NM QA Team                            |
      | 3503385 NM Exclusion Approver Group              | Sanctions & PEP | 0338500000 | NM Exclusion Approver                 |
      | 3503385 WLM Global Watchlists Read Access Group  | WLM             | 0338500000 | WLM Std Lists Read Access Role        |
      | 3503385 WLM Global Watchlists Write Access Group | WLM             | 0338500000 | WLM Std Lists Write Access Role       |
# END

  Scenario: I check the groups configuration for Prestitalia orgunit
    # WLM S&P, HO perimiter
    # Group 2
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Sanctions & PEP groups
      | 0193100 NM L1 Analyst Maker Group                | Sanctions & PEP | 3233400000 | NM L1 Analyst Maker             |
      | 0193100 NM L1 Analyst Checker Group              | Sanctions & PEP | 3233400000 | NM L1 Analyst Checker           |
      | 0193100 NM L1 Supervisor Group                   | Sanctions & PEP | 3233400000 | NM L1 Supervisor                |
      | 0193100 NM L2 FIUAC HO Group                     | Sanctions & PEP | 3233400000 | NM L2 FIUAC HO                  |
      | 0193100 AML Compliance Audit Group               | Sanctions & PEP | 3233400000 | AML Compliance Audit            |
      | 0193100 NM QA Team Group                         | Sanctions & PEP | 3233400000 | NM QA Team                      |
      | 0193100 NM Exclusion Approver Group              | Sanctions & PEP | 3233400000 | NM Exclusion Approver           |
      | 0193100 WLM Global Watchlists Read Access Group  | WLM             | 3233400000 | WLM Std Lists Read Access Role  |
      | 0193100 WLM Global Watchlists Write Access Group | WLM             | 3233400000 | WLM Std Lists Write Access Role |
# END


  Scenario: I check the groups configuration for Acantus specification
    # WLM S&P, HO perimiter
    # Group 2
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Sanctions & PEP groups
      | 8037234 NM L1 Analyst Maker Group                | Sanctions & PEP | 7002000000 | NM L1 Analyst Maker             |
      | 8037234 NM L1 Analyst Checker Group              | Sanctions & PEP | 7002000000 | NM L1 Analyst Checker           |
      | 8037234 NM L1 Supervisor Group                   | Sanctions & PEP | 7002000000 | NM L1 Supervisor                |
      | 8037234 NM L2 FIUAC HO Group                     | Sanctions & PEP | 7002000000 | NM L2 FIUAC HO                  |
      | 8037234 AML Compliance Audit Group               | Sanctions & PEP | 7002000000 | AML Compliance Audit            |
      | 8037234 NM QA Team Group                         | Sanctions & PEP | 7002000000 | NM QA Team                      |
      | 8037234 NM Exclusion Approver Group              | Sanctions & PEP | 7002000000 | NM Exclusion Approver           |
      | 8037234 WLM Global Watchlists Read Access Group  | WLM             | 7002000000 | WLM Std Lists Read Access Role  |
      | 8037234 WLM Global Watchlists Write Access Group | WLM             | 7002000000 | WLM Std Lists Write Access Role |
# END


  Scenario: I check the groups configuration for ISP-London specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0108685 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306908685 | TF L1 Analyst Maker                   |
      | 0108685 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306908685 | TF L1 Analyst Checker                 |
      | 0108685 TF L1 Supervisor Group                   | Transaction Filtering          | 0306908685 | TF L1 Supervisor                      |
      | 0108685 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306908685 | TF L2 FIUAC HO Maker                  |
      | 0108685 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306908685 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0108685 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306908685 | TF L2 Local AML Officer Checker Group |
      | 0108685 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 0306908685 | TF L1 Local AML Officer Maker Group   |
      | 0108685 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306908685 | TF L1 Local AML Officer Checker Group |
      | 0108685 TF L3 AML Function Group                 | Transaction Filtering          | 0306908685 | TF L3 AML Function                    |
      | 0108685 TF Compliance Audit Group                | Transaction Filtering          | 0306908685 | TF Compliance Audit                   |
      | 0108685 TF QA Team                               | Transaction Filtering          | 0306908685 | TF QA Team                            |
      | 0108685 TF Competence Center Manager             | Transaction Filtering          | 0306908685 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0108685 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306908685 | NM L1 Analyst Maker                   |
      | 0108685 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306908685 | NM L1 Analyst Checker                 |
      | 0108685 NM L1 Supervisor Group                   | Sanctions & PEP | 0306908685 | NM L1 Supervisor                      |
      | 0108685 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306908685 | NM L2 FIUAC HO                        |
      | 0108685 NM L3 AML Officer Group                  | Sanctions & PEP | 0306908685 | NM L3 AML Officer                     |
      | 0108685 AML Compliance Audit Group               | Sanctions & PEP | 0306908685 | AML Compliance Audit                  |
      | 0108685 NM QA Team Group                         | Sanctions & PEP | 0306908685 | NM QA Team                            |
      | 0108685 NM Exclusion Approver Group              | Sanctions & PEP | 0306908685 | NM Exclusion Approver                 |
      | 0108685 WLM Global Watchlists Read Access Group  | WLM             | 0306908685 | WLM Std Lists Read Access Role        |
      | 0108685 WLM Global Watchlists Write Access Group | WLM             | 0306908685 | WLM Std Lists Write Access Role       |
# END


  Scenario: I check the groups configuration for ISP-Paris specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0109034 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306909034 | TF L1 Analyst Maker                   |
      | 0109034 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306909034 | TF L1 Analyst Checker                 |
      | 0109034 TF L1 Supervisor Group                   | Transaction Filtering          | 0306909034 | TF L1 Supervisor                      |
      | 0109034 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306909034 | TF L2 FIUAC HO Maker                  |
      | 0109034 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306909034 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0109034 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306909034 | TF L2 Local AML Officer Checker Group |
      | 0109034 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 0306909034 | TF L1 Local AML Officer Maker Group   |
      | 0109034 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306909034 | TF L1 Local AML Officer Checker Group |
      | 0109034 TF L3 AML Function Group                 | Transaction Filtering          | 0306909034 | TF L3 AML Function                    |
      | 0109034 TF Compliance Audit Group                | Transaction Filtering          | 0306909034 | TF Compliance Audit                   |
      | 0109034 TF QA Team                               | Transaction Filtering          | 0306909034 | TF QA Team                            |
      | 0109034 TF Competence Center Manager             | Transaction Filtering          | 0306909034 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0109034 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306909034 | NM L1 Analyst Maker                   |
      | 0109034 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306909034 | NM L1 Analyst Checker                 |
      | 0109034 NM L1 Supervisor Group                   | Sanctions & PEP | 0306909034 | NM L1 Supervisor                      |
      | 0109034 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306909034 | NM L2 FIUAC HO                        |
      | 0109034 NM L3 AML Officer Group                  | Sanctions & PEP | 0306909034 | NM L3 AML Officer                     |
      | 0109034 AML Compliance Audit Group               | Sanctions & PEP | 0306909034 | AML Compliance Audit                  |
      | 0109034 NM QA Team Group                         | Sanctions & PEP | 0306909034 | NM QA Team                            |
      | 0109034 NM Exclusion Approver Group              | Sanctions & PEP | 0306909034 | NM Exclusion Approver                 |
      | 0109034 WLM Global Watchlists Read Access Group  | WLM             | 0306909034 | WLM Std Lists Read Access Role        |
      | 0109034 WLM Global Watchlists Write Access Group | WLM             | 0306909034 | WLM Std Lists Write Access Role       |
# END


  Scenario: I check the groups configuration for ISP-Francoforte specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0100791 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306900791 | TF L1 Analyst Maker                   |
      | 0100791 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306900791 | TF L1 Analyst Checker                 |
      | 0100791 TF L1 Supervisor Group                   | Transaction Filtering          | 0306900791 | TF L1 Supervisor                      |
      | 0100791 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306900791 | TF L2 FIUAC HO Maker                  |
      | 0100791 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306900791 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0100791 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306900791 | TF L2 Local AML Officer Checker Group |
      | 0100791 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 0306900791 | TF L1 Local AML Officer Maker Group   |
      | 0100791 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306900791 | TF L1 Local AML Officer Checker Group |
      | 0100791 TF L3 AML Function Group                 | Transaction Filtering          | 0306900791 | TF L3 AML Function                    |
      | 0100791 TF Compliance Audit Group                | Transaction Filtering          | 0306900791 | TF Compliance Audit                   |
      | 0100791 TF QA Team                               | Transaction Filtering          | 0306900791 | TF QA Team                            |
      | 0100791 TF Competence Center Manager             | Transaction Filtering          | 0306900791 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0100791 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306900791 | NM L1 Analyst Maker                   |
      | 0100791 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306900791 | NM L1 Analyst Checker                 |
      | 0100791 NM L1 Supervisor Group                   | Sanctions & PEP | 0306900791 | NM L1 Supervisor                      |
      | 0100791 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306900791 | NM L2 FIUAC HO                        |
      | 0100791 NM L3 AML Officer Group                  | Sanctions & PEP | 0306900791 | NM L3 AML Officer                     |
      | 0100791 AML Compliance Audit Group               | Sanctions & PEP | 0306900791 | AML Compliance Audit                  |
      | 0100791 NM QA Team Group                         | Sanctions & PEP | 0306900791 | NM QA Team                            |
      | 0100791 NM Exclusion Approver Group              | Sanctions & PEP | 0306900791 | NM Exclusion Approver                 |
      | 0100791 WLM Global Watchlists Read Access Group  | WLM             | 0306900791 | WLM Std Lists Read Access Role        |
      | 0100791 WLM Global Watchlists Write Access Group | WLM             | 0306900791 | WLM Std Lists Write Access Role       |
# END


  Scenario: I check the groups configuration for ISP-Madrid specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0100871 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306900791 | TF L1 Analyst Maker                   |
      | 0100871 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306900791 | TF L1 Analyst Checker                 |
      | 0100871 TF L1 Supervisor Group                   | Transaction Filtering          | 0306900791 | TF L1 Supervisor                      |
      | 0100871 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306900791 | TF L2 FIUAC HO Maker                  |
      | 0100871 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306900791 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0100871 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306900791 | TF L2 Local AML Officer Checker Group |
      | 0100871 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 0306900791 | TF L1 Local AML Officer Maker Group   |
      | 0100871 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306900791 | TF L1 Local AML Officer Checker Group |
      | 0100871 TF L3 AML Function Group                 | Transaction Filtering          | 0306900791 | TF L3 AML Function                    |
      | 0100871 TF Compliance Audit Group                | Transaction Filtering          | 0306900791 | TF Compliance Audit                   |
      | 0100871 TF QA Team                               | Transaction Filtering          | 0306900791 | TF QA Team                            |
      | 0100871 TF Competence Center Manager             | Transaction Filtering          | 0306900791 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0100871 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306900791 | NM L1 Analyst Maker                   |
      | 0100871 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306900791 | NM L1 Analyst Checker                 |
      | 0100871 NM L1 Supervisor Group                   | Sanctions & PEP | 0306900791 | NM L1 Supervisor                      |
      | 0100871 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306900791 | NM L2 FIUAC HO                        |
      | 0100871 NM L3 AML Officer Group                  | Sanctions & PEP | 0306900791 | NM L3 AML Officer                     |
      | 0100871 AML Compliance Audit Group               | Sanctions & PEP | 0306900791 | AML Compliance Audit                  |
      | 0100871 NM QA Team Group                         | Sanctions & PEP | 0306900791 | NM QA Team                            |
      | 0100871 NM Exclusion Approver Group              | Sanctions & PEP | 0306900791 | NM Exclusion Approver                 |
      | 0100871 WLM Global Watchlists Read Access Group  | WLM             | 0306900791 | WLM Std Lists Read Access Role        |
      | 0100871 WLM Global Watchlists Write Access Group | WLM             | 0306900791 | WLM Std Lists Write Access Role       |
# END


  Scenario: I check the groups configuration for ISP-Singapore specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter, Out of Hub
    # Group 4
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0100797 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306900797 | TF L1 Analyst Maker             |
      | 0100797 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306900797 | TF L1 Analyst Checker           |
      | 0100797 TF L1 Supervisor Group                   | Transaction Filtering          | 0306900797 | TF L1 Supervisor                |
      | 0100797 TF L1 Local Analyst Maker Group          | Transaction Filtering          | 0306900797 | TF L1 Local Analyst Maker       |
      | 0100797 TF L1 Local Analyst Checker Group        | Transaction Filtering          | 0306900797 | TF L1 Local Analyst Checker     |
      | 0100797 TF L1 Local Supervisor Group             | Transaction Filtering          | 0306900797 | TF L1 Local Supervisor          |
      | 0100797 TF L2 Local Analyst Maker Group          | Transaction Filtering          | 0306900797 | TF L2 Local Analyst Maker       |
      | 0100797 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306900797 | TF L2 Local AML Officer Checker |
      | 0100797 TF Compliance Audit Group                | Transaction Filtering          | 0306900797 | TF Compliance Audit             |
      | 0100797 TF QA Team                               | Transaction Filtering          | 0306900797 | TF QA Team                      |
      | 0100797 TF Competence Center Manager             | Transaction Filtering          | 0306900797 | TF Competence Center Manager    |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0100797 NM L1 Local Analyst Maker Local Group    | Sanctions & PEP | 0306900797 | NM L1 Local Analyst Maker       |
      | 0100797 NM L1 Local Analyst Checker Local Group  | Sanctions & PEP | 0306900797 | NM L1 Local Analyst Checker     |
      | 0100797 NM L1 Local Supervisor Group             | Sanctions & PEP | 0306900797 | NM L1 Local Supervisor          |
      | 0100797 NM L2 AML Officer Group                  | Sanctions & PEP | 0306900797 | NM L2 AML Officer               |
      | 0100797 AML Compliance Audit Group               | Sanctions & PEP | 0306900797 | AML Compliance Audit            |
      | 0100797 NM QA Team Group                         | Sanctions & PEP | 0306900797 | NM QA Team                      |
      | 0100797 NM Exclusion Approver Group              | Sanctions & PEP | 0306900797 | NM Exclusion Approver           |
      | 0100797 WLM Global Watchlists Read Access Group  | WLM             | 0306900797 | WLM Std Lists Read Access Role  |
      | 0100797 WLM Global Watchlists Write Access Group | WLM             | 0306900797 | WLM Std Lists Write Access Role |
# END


  Scenario: I check the groups configuration for ISP-Tokyo specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter, Out of Hub
    # Group 4
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0100788 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306900788 | TF L1 Analyst Maker             |
      | 0100788 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306900788 | TF L1 Analyst Checker           |
      | 0100788 TF L1 Supervisor Group                   | Transaction Filtering          | 0306900788 | TF L1 Supervisor                |
      | 0100788 TF L1 Local Analyst Maker Group          | Transaction Filtering          | 0306900788 | TF L1 Local Analyst Maker       |
      | 0100788 TF L1 Local Analyst Checker Group        | Transaction Filtering          | 0306900788 | TF L1 Local Analyst Checker     |
      | 0100788 TF L1 Local Supervisor Group             | Transaction Filtering          | 0306900788 | TF L1 Local Supervisor          |
      | 0100788 TF L2 Local Analyst Maker Group          | Transaction Filtering          | 0306900788 | TF L2 Local Analyst Maker       |
      | 0100788 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306900788 | TF L2 Local AML Officer Checker |
      | 0100788 TF Compliance Audit Group                | Transaction Filtering          | 0306900788 | TF Compliance Audit             |
      | 0100788 TF QA Team                               | Transaction Filtering          | 0306900788 | TF QA Team                      |
      | 0100788 TF Competence Center Manager             | Transaction Filtering          | 0306900788 | TF Competence Center Manager    |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0100788 NM L1 Local Analyst Maker Local Group    | Sanctions & PEP | 0306900788 | NM L1 Local Analyst Maker       |
      | 0100788 NM L1 Local Analyst Checker Local Group  | Sanctions & PEP | 0306900788 | NM L1 Local Analyst Checker     |
      | 0100788 NM L1 Local Supervisor Group             | Sanctions & PEP | 0306900788 | NM L1 Local Supervisor          |
      | 0100788 NM L2 AML Officer Group                  | Sanctions & PEP | 0306900788 | NM L2 AML Officer               |
      | 0100788 AML Compliance Audit Group               | Sanctions & PEP | 0306900788 | AML Compliance Audit            |
      | 0100788 NM QA Team Group                         | Sanctions & PEP | 0306900788 | NM QA Team                      |
      | 0100788 NM Exclusion Approver Group              | Sanctions & PEP | 0306900788 | NM Exclusion Approver           |
      | 0100788 WLM Global Watchlists Read Access Group  | WLM             | 0306900788 | WLM Std Lists Read Access Role  |
      | 0100788 WLM Global Watchlists Write Access Group | WLM             | 0306900788 | WLM Std Lists Write Access Role |
# END


  Scenario: I check the groups configuration for ISP-Varsavia specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0103706 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306903706 | TF L1 Analyst Maker                   |
      | 0103706 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306903706 | TF L1 Analyst Checker                 |
      | 0103706 TF L1 Supervisor Group                   | Transaction Filtering          | 0306903706 | TF L1 Supervisor                      |
      | 0103706 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306903706 | TF L2 FIUAC HO Maker                  |
      | 0103706 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306903706 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0103706 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306903706 | TF L2 Local AML Officer Checker Group |
      | 0103706 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 0306903706 | TF L1 Local AML Officer Maker Group   |
      | 0103706 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306903706 | TF L1 Local AML Officer Checker Group |
      | 0103706 TF L3 AML Function Group                 | Transaction Filtering          | 0306903706 | TF L3 AML Function                    |
      | 0103706 TF Compliance Audit Group                | Transaction Filtering          | 0306903706 | TF Compliance Audit                   |
      | 0103706 TF QA Team                               | Transaction Filtering          | 0306903706 | TF QA Team                            |
      | 0103706 TF Competence Center Manager             | Transaction Filtering          | 0306903706 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0103706 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306903706 | NM L1 Analyst Maker                   |
      | 0103706 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306903706 | NM L1 Analyst Checker                 |
      | 0103706 NM L1 Supervisor Group                   | Sanctions & PEP | 0306903706 | NM L1 Supervisor                      |
      | 0103706 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306903706 | NM L2 FIUAC HO                        |
      | 0103706 NM L3 AML Officer Group                  | Sanctions & PEP | 0306903706 | NM L3 AML Officer                     |
      | 0103706 AML Compliance Audit Group               | Sanctions & PEP | 0306903706 | AML Compliance Audit                  |
      | 0103706 NM QA Team Group                         | Sanctions & PEP | 0306903706 | NM QA Team                            |
      | 0103706 NM Exclusion Approver Group              | Sanctions & PEP | 0306903706 | NM Exclusion Approver                 |
      | 0103706 WLM Global Watchlists Read Access Group  | WLM             | 0306903706 | WLM Std Lists Read Access Role        |
      | 0103706 WLM Global Watchlists Write Access Group | WLM             | 0306903706 | WLM Std Lists Write Access Role       |
# END


  Scenario: I check the groups configuration for ISP-Luxembourg specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0111537 TF L1 Analyst Maker Group                | Transaction Filtering          | 1153700000 | TF L1 Analyst Maker                   |
      | 0111537 TF L1 Analyst Checker Group              | Transaction Filtering          | 1153700000 | TF L1 Analyst Checker                 |
      | 0111537 TF L1 Supervisor Group                   | Transaction Filtering          | 1153700000 | TF L1 Supervisor                      |
      | 0111537 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 1153700000 | TF L2 FIUAC HO Maker                  |
      | 0111537 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 1153700000 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0111537 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 1153700000 | TF L2 Local AML Officer Checker Group |
      | 0111537 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 1153700000 | TF L1 Local AML Officer Maker Group   |
      | 0111537 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 1153700000 | TF L1 Local AML Officer Checker Group |
      | 0111537 TF L3 AML Function Group                 | Transaction Filtering          | 1153700000 | TF L3 AML Function                    |
      | 0111537 TF Compliance Audit Group                | Transaction Filtering          | 1153700000 | TF Compliance Audit                   |
      | 0111537 TF QA Team                               | Transaction Filtering          | 1153700000 | TF QA Team                            |
      | 0111537 TF Competence Center Manager             | Transaction Filtering          | 1153700000 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0111537 NM L1 Analyst Maker Group                | Sanctions & PEP | 1153700000 | NM L1 Analyst Maker                   |
      | 0111537 NM L1 Analyst Checker Group              | Sanctions & PEP | 1153700000 | NM L1 Analyst Checker                 |
      | 0111537 NM L1 Supervisor Group                   | Sanctions & PEP | 1153700000 | NM L1 Supervisor                      |
      | 0111537 NM L2 FIUAC HO Group                     | Sanctions & PEP | 1153700000 | NM L2 FIUAC HO                        |
      | 0111537 NM L3 AML Officer Group                  | Sanctions & PEP | 1153700000 | NM L3 AML Officer                     |
      | 0111537 AML Compliance Audit Group               | Sanctions & PEP | 1153700000 | AML Compliance Audit                  |
      | 0111537 NM QA Team Group                         | Sanctions & PEP | 1153700000 | NM QA Team                            |
      | 0111537 NM Exclusion Approver Group              | Sanctions & PEP | 1153700000 | NM Exclusion Approver                 |
      | 0111537 WLM Global Watchlists Read Access Group  | WLM             | 1153700000 | WLM Std Lists Read Access Role        |
      | 0111537 WLM Global Watchlists Write Access Group | WLM             | 1153700000 | WLM Std Lists Write Access Role       |
# END


  Scenario: I check the groups configuration for ISP-Doha orgunit
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0114336 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306914336 | TF L1 Analyst Maker                   |
      | 0114336 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306914336 | TF L1 Analyst Checker                 |
      | 0114336 TF L1 Supervisor Group                   | Transaction Filtering          | 0306914336 | TF L1 Supervisor                      |
      | 0114336 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306914336 | TF L2 FIUAC HO Maker                  |
      | 0114336 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306914336 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0114336 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306914336 | TF L2 Local AML Officer Checker Group |
      | 0114336 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 0306914336 | TF L1 Local AML Officer Maker Group   |
      | 0114336 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306914336 | TF L1 Local AML Officer Checker Group |
      | 0114336 TF L3 AML Function Group                 | Transaction Filtering          | 0306914336 | TF L3 AML Function                    |
      | 0114336 TF Compliance Audit Group                | Transaction Filtering          | 0306914336 | TF Compliance Audit                   |
      | 0114336 TF QA Team                               | Transaction Filtering          | 0306914336 | TF QA Team                            |
      | 0114336 TF Competence Center Manager             | Transaction Filtering          | 0306914336 | TF Competence Center Manager          |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0114336 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306914336 | NM L1 Analyst Maker                   |
      | 0114336 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306914336 | NM L1 Analyst Checker                 |
      | 0114336 NM L1 Supervisor Group                   | Sanctions & PEP | 0306914336 | NM L1 Supervisor                      |
      | 0114336 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306914336 | NM L2 FIUAC HO                        |
      | 0114336 NM L3 AML Officer Group                  | Sanctions & PEP | 0306914336 | NM L3 AML Officer                     |
      | 0114336 AML Compliance Audit Group               | Sanctions & PEP | 0306914336 | AML Compliance Audit                  |
      | 0114336 NM QA Team Group                         | Sanctions & PEP | 0306914336 | NM QA Team                            |
      | 0114336 NM Exclusion Approver Group              | Sanctions & PEP | 0306914336 | NM Exclusion Approver                 |
      | 0114336 WLM Global Watchlists Read Access Group  | WLM             | 0306914336 | WLM Std Lists Read Access Role        |
      | 0114336 WLM Global Watchlists Write Access Group | WLM             | 0306914336 | WLM Std Lists Write Access Role       |
# END


  Scenario: I check the groups configuration for ISP-Dubai specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
    # Transaction Filtering groups
      | 0109035 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306909035 | TF L1 Analyst Maker                   |
      | 0109035 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306909035 | TF L1 Analyst Checker                 |
      | 0109035 TF L1 Supervisor Group                   | Transaction Filtering          | 0306909035 | TF L1 Supervisor                      |
      | 0109035 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306909035 | TF L2 FIUAC HO Maker                  |
      | 0109035 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306909035 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0109035 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306909035 | TF L2 Local AML Officer Checker Group |
      | 0109035 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 0306909035 | TF L1 Local AML Officer Maker Group   |
      | 0109035 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306909035 | TF L1 Local AML Officer Checker Group |
      | 0109035 TF L3 AML Function Group                 | Transaction Filtering          | 0306909035 | TF L3 AML Function                    |
      | 0109035 TF Compliance Audit Group                | Transaction Filtering          | 0306909035 | TF Compliance Audit                   |
      | 0109035 TF QA Team                               | Transaction Filtering          | 0306909035 | TF QA Team                            |
      | 0109035 TF Competence Center Manager             | Transaction Filtering          | 0306909035 | TF Competence Center Manager          |
      # WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
      # Sanctions & PEP groups
      | 0109035 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306909035 | NM L1 Analyst Maker                   |
      | 0109035 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306909035 | NM L1 Analyst Checker                 |
      | 0109035 NM L1 Supervisor Group                   | Sanctions & PEP | 0306909035 | NM L1 Supervisor                      |
      | 0109035 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306909035 | NM L2 FIUAC HO                        |
      | 0109035 NM L3 AML Officer Group                  | Sanctions & PEP | 0306909035 | NM L3 AML Officer                     |
      | 0109035 AML Compliance Audit Group               | Sanctions & PEP | 0306909035 | AML Compliance Audit                  |
      | 0109035 NM QA Team Group                         | Sanctions & PEP | 0306909035 | NM QA Team                            |
      | 0109035 NM Exclusion Approver Group              | Sanctions & PEP | 0306909035 | NM Exclusion Approver                 |
      | 0109035 WLM Global Watchlists Read Access Group  | WLM             | 0306909035 | WLM Std Lists Read Access Role        |
      | 0109035 WLM Global Watchlists Write Access Group | WLM             | 0306909035 | WLM Std Lists Write Access Role       |
# END


  Scenario: I check the groups configuration for ISP-Abu Dhabi specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
    # Transaction Filtering groups
      | 0114334 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306914334 | TF L1 Analyst Maker                   |
      | 0114334 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306914334 | TF L1 Analyst Checker                 |
      | 0114334 TF L1 Supervisor Group                   | Transaction Filtering          | 0306914334 | TF L1 Supervisor                      |
      | 0114334 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306914334 | TF L2 FIUAC HO Maker                  |
      | 0114334 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306914334 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0114334 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306914334 | TF L2 Local AML Officer Checker Group |
      | 0114334 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 0306914334 | TF L1 Local AML Officer Maker Group   |
      | 0114334 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306914334 | TF L1 Local AML Officer Checker Group |
      | 0114334 TF L3 AML Function Group                 | Transaction Filtering          | 0306914334 | TF L3 AML Function                    |
      | 0114334 TF Compliance Audit Group                | Transaction Filtering          | 0306914334 | TF Compliance Audit                   |
      | 0114334 TF QA Team                               | Transaction Filtering          | 0306914334 | TF QA Team                            |
      | 0114334 TF Competence Center Manager             | Transaction Filtering          | 0306914334 | TF Competence Center Manager          |
      # WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
      # Sanctions & PEP groups
      | 0114334 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306914334 | NM L1 Analyst Maker                   |
      | 0114334 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306914334 | NM L1 Analyst Checker                 |
      | 0114334 NM L1 Supervisor Group                   | Sanctions & PEP | 0306914334 | NM L1 Supervisor                      |
      | 0114334 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306914334 | NM L2 FIUAC HO                        |
      | 0114334 NM L3 AML Officer Group                  | Sanctions & PEP | 0306914334 | NM L3 AML Officer                     |
      | 0114334 AML Compliance Audit Group               | Sanctions & PEP | 0306914334 | AML Compliance Audit                  |
      | 0114334 NM QA Team Group                         | Sanctions & PEP | 0306914334 | NM QA Team                            |
      | 0114334 NM Exclusion Approver Group              | Sanctions & PEP | 0306914334 | NM Exclusion Approver                 |
      | 0114334 WLM Global Watchlists Read Access Group  | WLM             | 0306914334 | WLM Std Lists Read Access Role        |
      | 0114334 WLM Global Watchlists Write Access Group | WLM             | 0306914334 | WLM Std Lists Write Access Role       |
# END


  Scenario: I check the groups configuration for ISP-Brazil specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter, Out of Hub
    # Group 4
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0121222 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306921222 | TF L1 Analyst Maker             |
      | 0121222 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306921222 | TF L1 Analyst Checker           |
      | 0121222 TF L1 Supervisor Group                   | Transaction Filtering          | 0306921222 | TF L1 Supervisor                |
      | 0121222 TF L1 Local Analyst Maker Group          | Transaction Filtering          | 0306921222 | TF L1 Local Analyst Maker       |
      | 0121222 TF L1 Local Analyst Checker Group        | Transaction Filtering          | 0306921222 | TF L1 Local Analyst Checker     |
      | 0121222 TF L1 Local Supervisor Group             | Transaction Filtering          | 0306921222 | TF L1 Local Supervisor          |
      | 0121222 TF L2 Local Analyst Maker Group          | Transaction Filtering          | 0306921222 | TF L2 Local Analyst Maker       |
      | 0121222 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306921222 | TF L2 Local AML Officer Checker |
      | 0121222 TF Compliance Audit Group                | Transaction Filtering          | 0306921222 | TF Compliance Audit             |
      | 0121222 TF QA Team                               | Transaction Filtering          | 0306921222 | TF QA Team                      |
      | 0121222 TF Competence Center Manager             | Transaction Filtering          | 0306921222 | TF Competence Center Manager    |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0121222 NM L1 Local Analyst Maker Local Group    | Sanctions & PEP | 0306921222 | NM L1 Local Analyst Maker       |
      | 0121222 NM L1 Local Analyst Checker Local Group  | Sanctions & PEP | 0306921222 | NM L1 Local Analyst Checker     |
      | 0121222 NM L1 Local Supervisor Group             | Sanctions & PEP | 0306921222 | NM L1 Local Supervisor          |
      | 0121222 NM L2 AML Officer Group                  | Sanctions & PEP | 0306921222 | NM L2 AML Officer               |
      | 0121222 AML Compliance Audit Group               | Sanctions & PEP | 0306921222 | AML Compliance Audit            |
      | 0121222 NM QA Team Group                         | Sanctions & PEP | 0306921222 | NM QA Team                      |
      | 0121222 NM Exclusion Approver Group              | Sanctions & PEP | 0306921222 | NM Exclusion Approver           |
      | 0121222 WLM Global Watchlists Read Access Group  | WLM             | 0306921222 | WLM Std Lists Read Access Role  |
      | 0121222 WLM Global Watchlists Write Access Group | WLM             | 0306921222 | WLM Std Lists Write Access Role |
# END


  Scenario: I check the groups configuration for ISP-New York specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter, Out of Hub
    # Group 4
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0108684 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306908684 | TF L1 Analyst Maker             |
      | 0108684 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306908684 | TF L1 Analyst Checker           |
      | 0108684 TF L1 Supervisor Group                   | Transaction Filtering          | 0306908684 | TF L1 Supervisor                |
      | 0108684 TF L1 Local Analyst Maker Group          | Transaction Filtering          | 0306908684 | TF L1 Local Analyst Maker       |
      | 0108684 TF L1 Local Analyst Checker Group        | Transaction Filtering          | 0306908684 | TF L1 Local Analyst Checker     |
      | 0108684 TF L1 Local Supervisor Group             | Transaction Filtering          | 0306908684 | TF L1 Local Supervisor          |
      | 0108684 TF L2 Local Analyst Maker Group          | Transaction Filtering          | 0306908684 | TF L2 Local Analyst Maker       |
      | 0108684 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306908684 | TF L2 Local AML Officer Checker |
      | 0108684 TF Compliance Audit Group                | Transaction Filtering          | 0306908684 | TF Compliance Audit             |
      | 0108684 TF QA Team                               | Transaction Filtering          | 0306908684 | TF QA Team                      |
      | 0108684 TF Competence Center Manager             | Transaction Filtering          | 0306908684 | TF Competence Center Manager    |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0108684 NM L1 Local Analyst Maker Local Group    | Sanctions & PEP | 0306908684 | NM L1 Local Analyst Maker       |
      | 0108684 NM L1 Local Analyst Checker Local Group  | Sanctions & PEP | 0306908684 | NM L1 Local Analyst Checker     |
      | 0108684 NM L1 Local Supervisor Group             | Sanctions & PEP | 0306908684 | NM L1 Local Supervisor          |
      | 0108684 NM L2 AML Officer Group                  | Sanctions & PEP | 0306908684 | NM L2 AML Officer               |
      | 0108684 AML Compliance Audit Group               | Sanctions & PEP | 0306908684 | AML Compliance Audit            |
      | 0108684 NM QA Team Group                         | Sanctions & PEP | 0306908684 | NM QA Team                      |
      | 0108684 NM Exclusion Approver Group              | Sanctions & PEP | 0306908684 | NM Exclusion Approver           |
      | 0108684 WLM Global Watchlists Read Access Group  | WLM             | 0306908684 | WLM Std Lists Read Access Role  |
      | 0108684 WLM Global Watchlists Write Access Group | WLM             | 0306908684 | WLM Std Lists Write Access Role |
# END


  Scenario: I check the groups configuration for ISP-Hong Kong specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter, Out of Hub
    # Group 4
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0108681 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306908681 | TF L1 Analyst Maker             |
      | 0108681 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306908681 | TF L1 Analyst Checker           |
      | 0108681 TF L1 Supervisor Group                   | Transaction Filtering          | 0306908681 | TF L1 Supervisor                |
      | 0108681 TF L1 Local Analyst Maker Group          | Transaction Filtering          | 0306908681 | TF L1 Local Analyst Maker       |
      | 0108681 TF L1 Local Analyst Checker Group        | Transaction Filtering          | 0306908681 | TF L1 Local Analyst Checker     |
      | 0108681 TF L1 Local Supervisor Group             | Transaction Filtering          | 0306908681 | TF L1 Local Supervisor          |
      | 0108681 TF L2 Local Analyst Maker Group          | Transaction Filtering          | 0306908681 | TF L2 Local Analyst Maker       |
      | 0108681 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306908681 | TF L2 Local AML Officer Checker |
      | 0108681 TF Compliance Audit Group                | Transaction Filtering          | 0306908681 | TF Compliance Audit             |
      | 0108681 TF QA Team                               | Transaction Filtering          | 0306908681 | TF QA Team                      |
      | 0108681 TF Competence Center Manager             | Transaction Filtering          | 0306908681 | TF Competence Center Manager    |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0108681 NM L1 Local Analyst Maker Local Group    | Sanctions & PEP | 0306908681 | NM L1 Local Analyst Maker       |
      | 0108681 NM L1 Local Analyst Checker Local Group  | Sanctions & PEP | 0306908681 | NM L1 Local Analyst Checker     |
      | 0108681 NM L1 Local Supervisor Group             | Sanctions & PEP | 0306908681 | NM L1 Local Supervisor          |
      | 0108681 NM L2 AML Officer Group                  | Sanctions & PEP | 0306908681 | NM L2 AML Officer               |
      | 0108681 AML Compliance Audit Group               | Sanctions & PEP | 0306908681 | AML Compliance Audit            |
      | 0108681 NM QA Team Group                         | Sanctions & PEP | 0306908681 | NM QA Team                      |
      | 0108681 NM Exclusion Approver Group              | Sanctions & PEP | 0306908681 | NM Exclusion Approver           |
      | 0108681 WLM Global Watchlists Read Access Group  | WLM             | 0306908681 | WLM Std Lists Read Access Role  |
      | 0108681 WLM Global Watchlists Write Access Group | WLM             | 0306908681 | WLM Std Lists Write Access Role |
# END


  Scenario: I check the groups configuration for ISP-Sydney specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter, Out of Hub
    # Group 4
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0121644 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306921644 | TF L1 Analyst Maker             |
      | 0121644 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306921644 | TF L1 Analyst Checker           |
      | 0121644 TF L1 Supervisor Group                   | Transaction Filtering          | 0306921644 | TF L1 Supervisor                |
      | 0121644 TF L1 Local Analyst Maker Group          | Transaction Filtering          | 0306921644 | TF L1 Local Analyst Maker       |
      | 0121644 TF L1 Local Analyst Checker Group        | Transaction Filtering          | 0306921644 | TF L1 Local Analyst Checker     |
      | 0121644 TF L1 Local Supervisor Group             | Transaction Filtering          | 0306921644 | TF L1 Local Supervisor          |
      | 0121644 TF L2 Local Analyst Maker Group          | Transaction Filtering          | 0306921644 | TF L2 Local Analyst Maker       |
      | 0121644 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306921644 | TF L2 Local AML Officer Checker |
      | 0121644 TF Compliance Audit Group                | Transaction Filtering          | 0306921644 | TF Compliance Audit             |
      | 0121644 TF QA Team                               | Transaction Filtering          | 0306921644 | TF QA Team                      |
      | 0121644 TF Competence Center Manager             | Transaction Filtering          | 0306921644 | TF Competence Center Manager    |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0121644 NM L1 Local Analyst Maker Local Group    | Sanctions & PEP | 0306921644 | NM L1 Local Analyst Maker       |
      | 0121644 NM L1 Local Analyst Checker Local Group  | Sanctions & PEP | 0306921644 | NM L1 Local Analyst Checker     |
      | 0121644 NM L1 Local Supervisor Group             | Sanctions & PEP | 0306921644 | NM L1 Local Supervisor          |
      | 0121644 NM L2 AML Officer Group                  | Sanctions & PEP | 0306921644 | NM L2 AML Officer               |
      | 0121644 AML Compliance Audit Group               | Sanctions & PEP | 0306921644 | AML Compliance Audit            |
      | 0121644 NM QA Team Group                         | Sanctions & PEP | 0306921644 | NM QA Team                      |
      | 0121644 NM Exclusion Approver Group              | Sanctions & PEP | 0306921644 | NM Exclusion Approver           |
      | 0121644 WLM Global Watchlists Read Access Group  | WLM             | 0306921644 | WLM Std Lists Read Access Role  |
      | 0121644 WLM Global Watchlists Write Access Group | WLM             | 0306921644 | WLM Std Lists Write Access Role |
# END


  Scenario: I check the groups configuration for ISP-Shanghai specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter, Out of Hub
    # Group 4
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
# Transaction Filtering groups
      | 0108683 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306908683 | TF L1 Analyst Maker             |
      | 0108683 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306908683 | TF L1 Analyst Checker           |
      | 0108683 TF L1 Supervisor Group                   | Transaction Filtering          | 0306908683 | TF L1 Supervisor                |
      | 0108683 TF L1 Local Analyst Maker Group          | Transaction Filtering          | 0306908683 | TF L1 Local Analyst Maker       |
      | 0108683 TF L1 Local Analyst Checker Group        | Transaction Filtering          | 0306908683 | TF L1 Local Analyst Checker     |
      | 0108683 TF L1 Local Supervisor Group             | Transaction Filtering          | 0306908683 | TF L1 Local Supervisor          |
      | 0108683 TF L2 Local Analyst Maker Group          | Transaction Filtering          | 0306908683 | TF L2 Local Analyst Maker       |
      | 0108683 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306908683 | TF L2 Local AML Officer Checker |
      | 0108683 TF Compliance Audit Group                | Transaction Filtering          | 0306908683 | TF Compliance Audit             |
      | 0108683 TF QA Team                               | Transaction Filtering          | 0306908683 | TF QA Team                      |
      | 0108683 TF Competence Center Manager             | Transaction Filtering          | 0306908683 | TF Competence Center Manager    |
# WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
# Sanctions & PEP groups
      | 0108683 NM L1 Local Analyst Maker Local Group    | Sanctions & PEP | 0306908683 | NM L1 Local Analyst Maker       |
      | 0108683 NM L1 Local Analyst Checker Local Group  | Sanctions & PEP | 0306908683 | NM L1 Local Analyst Checker     |
      | 0108683 NM L1 Local Supervisor Group             | Sanctions & PEP | 0306908683 | NM L1 Local Supervisor          |
      | 0108683 NM L2 AML Officer Group                  | Sanctions & PEP | 0306908683 | NM L2 AML Officer               |
      | 0108683 AML Compliance Audit Group               | Sanctions & PEP | 0306908683 | AML Compliance Audit            |
      | 0108683 NM QA Team Group                         | Sanctions & PEP | 0306908683 | NM QA Team                      |
      | 0108683 NM Exclusion Approver Group              | Sanctions & PEP | 0306908683 | NM Exclusion Approver           |
      | 0108683 WLM Global Watchlists Read Access Group  | WLM             | 0306908683 | WLM Std Lists Read Access Role  |
      | 0108683 WLM Global Watchlists Write Access Group | WLM             | 0306908683 | WLM Std Lists Write Access Role |
# END


  Scenario: I check the groups configuration for ISP-Amsterdam specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
    # Transaction Filtering groups
      | 0136865 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306936865 | TF L1 Analyst Maker                   |
      | 0136865 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306936865 | TF L1 Analyst Checker                 |
      | 0136865 TF L1 Supervisor Group                   | Transaction Filtering          | 0306936865 | TF L1 Supervisor                      |
      | 0136865 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306936865 | TF L2 FIUAC HO Maker                  |
      | 0136865 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306936865 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0136865 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306936865 | TF L2 Local AML Officer Checker Group |
      | 0136865 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 0306936865 | TF L1 Local AML Officer Maker Group   |
      | 0136865 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306936865 | TF L1 Local AML Officer Checker Group |
      | 0136865 TF L3 AML Function Group                 | Transaction Filtering          | 0306936865 | TF L3 AML Function                    |
      | 0136865 TF Compliance Audit Group                | Transaction Filtering          | 0306936865 | TF Compliance Audit                   |
      | 0136865 TF QA Team                               | Transaction Filtering          | 0306936865 | TF QA Team                            |
      | 0136865 TF Competence Center Manager             | Transaction Filtering          | 0306936865 | TF Competence Center Manager          |
      # WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
      # Sanctions & PEP groups
      | 0136865 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306936865 | NM L1 Analyst Maker                   |
      | 0136865 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306936865 | NM L1 Analyst Checker                 |
      | 0136865 NM L1 Supervisor Group                   | Sanctions & PEP | 0306936865 | NM L1 Supervisor                      |
      | 0136865 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306936865 | NM L2 FIUAC HO                        |
      | 0136865 NM L3 AML Officer Group                  | Sanctions & PEP | 0306936865 | NM L3 AML Officer                     |
      | 0136865 AML Compliance Audit Group               | Sanctions & PEP | 0306936865 | AML Compliance Audit                  |
      | 0136865 NM QA Team Group                         | Sanctions & PEP | 0306936865 | NM QA Team                            |
      | 0136865 NM Exclusion Approver Group              | Sanctions & PEP | 0306936865 | NM Exclusion Approver                 |
      | 0136865 WLM Global Watchlists Read Access Group  | WLM             | 0306936865 | WLM Std Lists Read Access Role        |
      | 0136865 WLM Global Watchlists Write Access Group | WLM             | 0306936865 | WLM Std Lists Write Access Role       |
# END


  Scenario: I check the groups configuration for ISP-Dublin specification
    # WLM S&P, Transaction Filtering, IMI CIB perimiter
    # Group 3
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
    # Transaction Filtering groups
      | 0111536 TF L1 Analyst Maker Group                | Transaction Filtering          | 0306911536 | TF L1 Analyst Maker                   |
      | 0111536 TF L1 Analyst Checker Group              | Transaction Filtering          | 0306911536 | TF L1 Analyst Checker                 |
      | 0111536 TF L1 Supervisor Group                   | Transaction Filtering          | 0306911536 | TF L1 Supervisor                      |
      | 0111536 TF L2 FIUAC HO Maker Group               | Transaction Filtering          | 0306911536 | TF L2 FIUAC HO Maker                  |
      | 0111536 TF L2 FIUAC HO Checker Group             | Transaction Filtering          | 0306911536 | TF L2 FIUAC HO Checker                |
#      Only out of sanctions hub
#      | 0111536 TF L2 Local AML Officer Checker Group    | Transaction Filtering          | 0306911536 | TF L2 Local AML Officer Checker Group |
      | 0111536 TF L1 Local AML Officer Maker Group      | Transaction Filtering          | 0306911536 | TF L1 Local AML Officer Maker Group   |
      | 0111536 TF L1 Local AML Officer Checker Group    | Transaction Filtering          | 0306911536 | TF L1 Local AML Officer Checker Group |
      | 0111536 TF L3 AML Function Group                 | Transaction Filtering          | 0306911536 | TF L3 AML Function                    |
      | 0111536 TF Compliance Audit Group                | Transaction Filtering          | 0306911536 | TF Compliance Audit                   |
      | 0111536 TF QA Team                               | Transaction Filtering          | 0306911536 | TF QA Team                            |
      | 0111536 TF Competence Center Manager             | Transaction Filtering          | 0306911536 | TF Competence Center Manager          |
      # WLM Global Watchlist Read/Write Access Groups are defined once for orgunit, per specification
      # Sanctions & PEP groups
      | 0111536 NM L1 Analyst Maker Group                | Sanctions & PEP | 0306911536 | NM L1 Analyst Maker                   |
      | 0111536 NM L1 Analyst Checker Group              | Sanctions & PEP | 0306911536 | NM L1 Analyst Checker                 |
      | 0111536 NM L1 Supervisor Group                   | Sanctions & PEP | 0306911536 | NM L1 Supervisor                      |
      | 0111536 NM L2 FIUAC HO Group                     | Sanctions & PEP | 0306911536 | NM L2 FIUAC HO                        |
      | 0111536 NM L3 AML Officer Group                  | Sanctions & PEP | 0306911536 | NM L3 AML Officer                     |
      | 0111536 AML Compliance Audit Group               | Sanctions & PEP | 0306911536 | AML Compliance Audit                  |
      | 0111536 NM QA Team Group                         | Sanctions & PEP | 0306911536 | NM QA Team                            |
      | 0111536 NM Exclusion Approver Group              | Sanctions & PEP | 0306911536 | NM Exclusion Approver                 |
      | 0111536 WLM Global Watchlists Read Access Group  | WLM             | 0306911536 | WLM Std Lists Read Access Role        |
      | 0111536 WLM Global Watchlists Write Access Group | WLM             | 0306911536 | WLM Std Lists Write Access Role       |
# END


#  Scenario: I check the groups configuration for 0003800000 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 00038 TF L1 Analyst Maker Group             | Transaction Filtering | 0003800000 | TF L1 Analyst Maker               |
#      | 00038 TF L1 Analyst Checker Group           | Transaction Filtering | 0003800000 | TF L1 Analyst Checker             |
#      | 00038 TF L1 Supervisor Group                | Transaction Filtering | 0003800000 | TF L1 Supervisor                  |
#      | 00038 TF L2 FIUAC HO Maker Group            | Transaction Filtering | 0003800000 | TF L2 FIUAC HO Maker              |
#      | 00038 TF L2 FIUAC HO Checker Group          | Transaction Filtering | 0003800000 | TF L2 FIUAC HO Checker            |
#      | 00038 TF L1 Local AML Officer Maker Group   | Transaction Filtering | 0003800000 | TF L1 Local AML Officer Maker     |
#      | 00038 TF L1 Local AML Officer Checker Group | Transaction Filtering | 0003800000 | TF L1 Local AML Officer Checker   |
#      | 00038 TF L3 AML Function Group              | Transaction Filtering | 0003800000 | TF L3 AML Function                |
#      | 00038 TF Compliance Audit Group             | Transaction Filtering | 0003800000 | TF Compliance Audit               |
#      | 00038 TF QA Team                            | Transaction Filtering | 0003800000 | TF QA Team                        |
#      | 00038 TF Competence Center Manager          | Transaction Filtering | 0003800000 | TF Competence Center Manager      |


#  Scenario: I check the groups configuration for 8003000000 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 80030 TF L1 Analyst Maker Group             | Transaction Filtering | 8003000000 | TF L1 Analyst Maker               |
#      | 80030 TF L1 Analyst Checker Group           | Transaction Filtering | 8003000000 | TF L1 Analyst Checker             |
#      | 80030 TF L1 Supervisor Group                | Transaction Filtering | 8003000000 | TF L1 Supervisor                  |
#      | 80030 TF L2 FIUAC HO Maker Group            | Transaction Filtering | 8003000000 | TF L2 FIUAC HO Maker              |
#      | 80030 TF L2 FIUAC HO Checker Group          | Transaction Filtering | 8003000000 | TF L2 FIUAC HO Checker            |
#      | 80030 TF L1 Local AML Officer Maker Group   | Transaction Filtering | 8003000000 | TF L1 Local AML Officer Maker     |
#      | 80030 TF L1 Local AML Officer Checker Group | Transaction Filtering | 8003000000 | TF L1 Local AML Officer Checker   |
#      | 80030 TF L3 AML Function Group              | Transaction Filtering | 8003000000 | TF L3 AML Function                |
#      | 80030 TF Compliance Audit Group             | Transaction Filtering | 8003000000 | TF Compliance Audit               |
#      | 80030 TF QA Team                            | Transaction Filtering | 8003000000 | TF QA Team                        |
#      | 80030 TF Competence Center Manager          | Transaction Filtering | 8003000000 | TF Competence Center Manager      |


#  Scenario: I check the groups configuration for 8003100000 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 80031 TF L1 Analyst Maker Group             | Transaction Filtering | 8003100000 | TF L1 Analyst Maker               |
#      | 80031 TF L1 Analyst Checker Group           | Transaction Filtering | 8003100000 | TF L1 Analyst Checker             |
#      | 80031 TF L1 Supervisor Group                | Transaction Filtering | 8003100000 | TF L1 Supervisor                  |
#      | 80031 TF L2 FIUAC HO Maker Group            | Transaction Filtering | 8003100000 | TF L2 FIUAC HO Maker              |
#      | 80031 TF L2 FIUAC HO Checker Group          | Transaction Filtering | 8003100000 | TF L2 FIUAC HO Checker            |
#      | 80031 TF L1 Local AML Officer Maker Group   | Transaction Filtering | 8003100000 | TF L1 Local AML Officer Maker     |
#      | 80031 TF L1 Local AML Officer Checker Group | Transaction Filtering | 8003100000 | TF L1 Local AML Officer Checker   |
#      | 80031 TF L3 AML Function Group              | Transaction Filtering | 8003100000 | TF L3 AML Function                |
#      | 80031 TF Compliance Audit Group             | Transaction Filtering | 8003100000 | TF Compliance Audit               |
#      | 80031 TF QA Team                            | Transaction Filtering | 8003100000 | TF QA Team                        |
#      | 80031 TF Competence Center Manager          | Transaction Filtering | 8003100000 | TF Competence Center Manager      |


#  Scenario: I check the groups configuration for 8002300000 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 80023 TF L1 Analyst Maker Group             | Transaction Filtering | 8002300000 | TF L1 Analyst Maker               |
#      | 80023 TF L1 Analyst Checker Group           | Transaction Filtering | 8002300000 | TF L1 Analyst Checker             |
#      | 80023 TF L1 Supervisor Group                | Transaction Filtering | 8002300000 | TF L1 Supervisor                  |
#      | 80023 TF L2 FIUAC HO Maker Group            | Transaction Filtering | 8002300000 | TF L2 FIUAC HO Maker              |
#      | 80023 TF L2 FIUAC HO Checker Group          | Transaction Filtering | 8002300000 | TF L2 FIUAC HO Checker            |
#      | 80023 TF L1 Local AML Officer Maker Group   | Transaction Filtering | 8002300000 | TF L1 Local AML Officer Maker     |
#      | 80023 TF L1 Local AML Officer Checker Group | Transaction Filtering | 8002300000 | TF L1 Local AML Officer Checker   |
#      | 80023 TF L3 AML Function Group              | Transaction Filtering | 8002300000 | TF L3 AML Function                |
#      | 80023 TF Compliance Audit Group             | Transaction Filtering | 8002300000 | TF Compliance Audit               |
#      | 80023 TF QA Team                            | Transaction Filtering | 8002300000 | TF QA Team                        |
#      | 80023 TF Competence Center Manager          | Transaction Filtering | 8002300000 | TF Competence Center Manager      |


#  Scenario: I check the groups configuration for 8000700000 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 80007 TF L1 Analyst Maker Group             | Transaction Filtering | 8000700000 | TF L1 Analyst Maker               |
#      | 80007 TF L1 Analyst Checker Group           | Transaction Filtering | 8000700000 | TF L1 Analyst Checker             |
#      | 80007 TF L1 Supervisor Group                | Transaction Filtering | 8000700000 | TF L1 Supervisor                  |
#      | 80007 TF L2 FIUAC HO Maker Group            | Transaction Filtering | 8000700000 | TF L2 FIUAC HO Maker              |
#      | 80007 TF L2 FIUAC HO Checker Group          | Transaction Filtering | 8000700000 | TF L2 FIUAC HO Checker            |
#      | 80007 TF L1 Local AML Officer Maker Group   | Transaction Filtering | 8000700000 | TF L1 Local AML Officer Maker     |
#      | 80007 TF L1 Local AML Officer Checker Group | Transaction Filtering | 8000700000 | TF L1 Local AML Officer Checker   |
#      | 80007 TF L3 AML Function Group              | Transaction Filtering | 8000700000 | TF L3 AML Function                |
#      | 80007 TF Compliance Audit Group             | Transaction Filtering | 8000700000 | TF Compliance Audit               |
#      | 80007 TF QA Team                            | Transaction Filtering | 8000700000 | TF QA Team                        |
#      | 80007 TF Competence Center Manager          | Transaction Filtering | 8000700000 | TF Competence Center Manager      |


#  Scenario: I check the groups configuration for 8002600000 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 80026 TF L1 Analyst Maker Group             | Transaction Filtering | 8002600000 | TF L1 Analyst Maker               |
#      | 80026 TF L1 Analyst Checker Group           | Transaction Filtering | 8002600000 | TF L1 Analyst Checker             |
#      | 80026 TF L1 Supervisor Group                | Transaction Filtering | 8002600000 | TF L1 Supervisor                  |
#      | 80026 TF L2 FIUAC HO Maker Group            | Transaction Filtering | 8002600000 | TF L2 FIUAC HO Maker              |
#      | 80026 TF L2 FIUAC HO Checker Group          | Transaction Filtering | 8002600000 | TF L2 FIUAC HO Checker            |
#      | 80026 TF L1 Local AML Officer Maker Group   | Transaction Filtering | 8002600000 | TF L1 Local AML Officer Maker     |
#      | 80026 TF L1 Local AML Officer Checker Group | Transaction Filtering | 8002600000 | TF L1 Local AML Officer Checker   |
#      | 80026 TF L3 AML Function Group              | Transaction Filtering | 8002600000 | TF L3 AML Function                |
#      | 80026 TF Compliance Audit Group             | Transaction Filtering | 8002600000 | TF Compliance Audit               |
#      | 80026 TF QA Team                            | Transaction Filtering | 8002600000 | TF QA Team                        |
#      | 80026 TF Competence Center Manager          | Transaction Filtering | 8002600000 | TF Competence Center Manager      |


#  Scenario: I check the groups configuration for 0003700000 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 00037 TF L1 Analyst Maker Group             | Transaction Filtering | 0003700000 | TF L1 Analyst Maker               |
#      | 00037 TF L1 Analyst Checker Group           | Transaction Filtering | 0003700000 | TF L1 Analyst Checker             |
#      | 00037 TF L1 Supervisor Group                | Transaction Filtering | 0003700000 | TF L1 Supervisor                  |
#      | 00037 TF L2 FIUAC HO Maker Group            | Transaction Filtering | 0003700000 | TF L2 FIUAC HO Maker              |
#      | 00037 TF L2 FIUAC HO Checker Group          | Transaction Filtering | 0003700000 | TF L2 FIUAC HO Checker            |
#      | 00037 TF L1 Local AML Officer Maker Group   | Transaction Filtering | 0003700000 | TF L1 Local AML Officer Maker     |
#      | 00037 TF L1 Local AML Officer Checker Group | Transaction Filtering | 0003700000 | TF L1 Local AML Officer Checker   |
#      | 00037 TF L3 AML Function Group              | Transaction Filtering | 0003700000 | TF L3 AML Function                |
#      | 00037 TF Compliance Audit Group             | Transaction Filtering | 0003700000 | TF Compliance Audit               |
#      | 00037 TF QA Team                            | Transaction Filtering | 0003700000 | TF QA Team                        |
#      | 00037 TF Competence Center Manager          | Transaction Filtering | 0003700000 | TF Competence Center Manager      |


#  Scenario: I check the groups configuration for 8003200000 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 80032 TF L1 Analyst Maker Group             | Transaction Filtering | 8003200000 | TF L1 Analyst Maker               |
#      | 80032 TF L1 Analyst Checker Group           | Transaction Filtering | 8003200000 | TF L1 Analyst Checker             |
#      | 80032 TF L1 Supervisor Group                | Transaction Filtering | 8003200000 | TF L1 Supervisor                  |
#      | 80032 TF L2 FIUAC HO Maker Group            | Transaction Filtering | 8003200000 | TF L2 FIUAC HO Maker              |
#      | 80032 TF L2 FIUAC HO Checker Group          | Transaction Filtering | 8003200000 | TF L2 FIUAC HO Checker            |
#      | 80032 TF L1 Local AML Officer Maker Group   | Transaction Filtering | 8003200000 | TF L1 Local AML Officer Maker     |
#      | 80032 TF L1 Local AML Officer Checker Group | Transaction Filtering | 8003200000 | TF L1 Local AML Officer Checker   |
#      | 80032 TF L3 AML Function Group              | Transaction Filtering | 8003200000 | TF L3 AML Function                |
#      | 80032 TF Compliance Audit Group             | Transaction Filtering | 8003200000 | TF Compliance Audit               |
#      | 80032 TF QA Team                            | Transaction Filtering | 8003200000 | TF QA Team                        |
#      | 80032 TF Competence Center Manager          | Transaction Filtering | 8003200000 | TF Competence Center Manager      |


#  Scenario: I check the groups configuration for 0003500000 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 00035 TF L1 Analyst Maker Group             | Transaction Filtering | 0003500000 | TF L1 Analyst Maker               |
#      | 00035 TF L1 Analyst Checker Group           | Transaction Filtering | 0003500000 | TF L1 Analyst Checker             |
#      | 00035 TF L1 Supervisor Group                | Transaction Filtering | 0003500000 | TF L1 Supervisor                  |
#      | 00035 TF L2 FIUAC HO Maker Group            | Transaction Filtering | 0003500000 | TF L2 FIUAC HO Maker              |
#      | 00035 TF L2 FIUAC HO Checker Group          | Transaction Filtering | 0003500000 | TF L2 FIUAC HO Checker            |
#      | 00035 TF L1 Local AML Officer Maker Group   | Transaction Filtering | 0003500000 | TF L1 Local AML Officer Maker     |
#      | 00035 TF L1 Local AML Officer Checker Group | Transaction Filtering | 0003500000 | TF L1 Local AML Officer Checker   |
#      | 00035 TF L3 AML Function Group              | Transaction Filtering | 0003500000 | TF L3 AML Function                |
#      | 00035 TF Compliance Audit Group             | Transaction Filtering | 0003500000 | TF Compliance Audit               |
#      | 00035 TF QA Team                            | Transaction Filtering | 0003500000 | TF QA Team                        |
#      | 00035 TF Competence Center Manager          | Transaction Filtering | 0003500000 | TF Competence Center Manager      |


#  Scenario: I check the groups configuration for 8006100000 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 80061 TF L1 Analyst Maker Group             | Transaction Filtering | 8006100000 | TF L1 Analyst Maker               |
#      | 80061 TF L1 Analyst Checker Group           | Transaction Filtering | 8006100000 | TF L1 Analyst Checker             |
#      | 80061 TF L1 Supervisor Group                | Transaction Filtering | 8006100000 | TF L1 Supervisor                  |
#      | 80061 TF L2 FIUAC HO Maker Group            | Transaction Filtering | 8006100000 | TF L2 FIUAC HO Maker              |
#      | 80061 TF L2 FIUAC HO Checker Group          | Transaction Filtering | 8006100000 | TF L2 FIUAC HO Checker            |
#      | 80061 TF L1 Local AML Officer Maker Group   | Transaction Filtering | 8006100000 | TF L1 Local AML Officer Maker     |
#      | 80061 TF L1 Local AML Officer Checker Group | Transaction Filtering | 8006100000 | TF L1 Local AML Officer Checker   |
#      | 80061 TF L3 AML Function Group              | Transaction Filtering | 8006100000 | TF L3 AML Function                |
#      | 80061 TF Compliance Audit Group             | Transaction Filtering | 8006100000 | TF Compliance Audit               |
#      | 80061 TF QA Team                            | Transaction Filtering | 8006100000 | TF QA Team                        |
#      | 80061 TF Competence Center Manager          | Transaction Filtering | 8006100000 | TF Competence Center Manager      |

  @T3_04_02_Group
  Scenario: I check the groups configuration for Group specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | NM Governance 2 Group                     | WLM                         | GRO | NM Governance 2                     |
      | AML Compliance Audit Group                | Sanctions & PEP             | GRO | AML Compliance Audit                |
      | NM Exclusion Approver Group               | Sanctions & PEP             | GRO | NM Exclusion Approver               |
      | ISP Administrator Group                   | Top Level                   | GRO | ISP Administrator Role              |
# In Payment filtering package
#      | TF First Level Control Group              | Transaction Filtering                      | GRO | TF First Level Control              |
#      | TF Second Level Control Group             | Transaction Filtering                      | GRO | TF Second Level Control             |
#      | TF Third Level Control Group              | Transaction Filtering                      | GRO | TF Third Level Control              |
#      | TF Governance 2 Group                     | Transaction Filtering                      | GRO | TF Governance 2                     |
#      | TF Compliance Audit Group                 | Transaction Filtering                      | GRO | TF Compliance Audit                 |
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
      | WLM Global Watchlists Write Access Group  | WLM                         | GRO | WLM Std Lists Write Access Role     |
      | WLM Global Watchlists Read Access Group   | WLM                         | GRO | WLM Std Lists Read Access Role      |


  Scenario: I check the groups configuration for Shared specification
    When I fetch and store all of the groups, with underlying information
    Then I compare the groups configured with the following expected set
      | WLM Global Watchlists Write Access Group         | WLM | SHA | WLM Global Watchlists Access Role |
      | WLM Global Watchlists Read Access Group          | WLM | SHA | WLM Global Watchlists Access Role |
      | 0111536 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0111536 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0136865 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0136865 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0108683 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0108683 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0121644 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0121644 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0108681 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0108681 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0108684 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0108684 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0121222 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0121222 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0114334 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0114334 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0109035 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0109035 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0114336 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0114336 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0111537 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0111537 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0103706 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0103706 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0100788 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0100788 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0100797 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0100797 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0100871 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0100871 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0903296 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0903296 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0101800 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0101800 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 2403239 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 2403239 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 3503385 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 3503385 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0193100 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0193100 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 8037234 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 8037234 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0108685 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0108685 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0109034 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0109034 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |
      | 0100791 WLM Global Watchlists Read Access Group  | WLM | SHA | WLM Global Watchlists Access Role |
      | 0100791 WLM Global Watchlists Write Access Group | WLM | SHA | WLM Global Watchlists Access Role |

#  Scenario: I check the groups configuration for 0306901595 specification
#    When I fetch and store all of the groups, with underlying information
#    Then I compare the groups configured with the following expected set
#      | 01595 TF L1 Analyst Maker Group               | Transaction Filtering          | 0306901595 | TF L1 Analyst Maker               |
#      | 01595 TF L1 Analyst Checker Group             | Transaction Filtering          | 0306901595 | TF L1 Analyst Checker             |
#      | 01595 TF L1 Supervisor Group                  | Transaction Filtering          | 0306901595 | TF L1 Supervisor                  |
#      | 01595 TF Compliance Audit Group               | Transaction Filtering          | 0306901595 | TF Compliance Audit               |
#      | 01595 TF QA Team                              | Transaction Filtering          | 0306901595 | TF QA Team                        |
#      | 01595 TF Competence Center Manager            | Transaction Filtering          | 0306901595 | TF Competence Center Manager      |
#      | 01595 NM L1 Analyst Maker Group               | Sanctions & PEP | 0306901595 | NM L1 Analyst Maker         |
#      | 01595 NM L1 Analyst Checker Group             | Sanctions & PEP | 0306901595 | NM L1 Analyst Checker       |
#      | 01595 NM L1 Local Analyst Maker Local Group   | Sanctions & PEP | 0306901595 | NM L1 Local Analyst Maker   |
#      | 01595 NM L1 Local Analyst Checker Local Group | Sanctions & PEP | 0306901595 | NM L1 Local Analyst Checker |
#      | 01595 NM L1 Supervisor Group                  | Sanctions & PEP | 0306901595 | NM L1 Supervisor            |
#      | 01595 AML Compliance Audit Group              | Sanctions & PEP | 0306901595 | AML Compliance Audit        |
#      | 01595 NM QA Team Group                        | Sanctions & PEP | 0306901595 | NM QA Team                  |
#      | 01595 NM Exclusion Approver Group             | Sanctions & PEP | 0306901595 | NM Exclusion Approver       |
