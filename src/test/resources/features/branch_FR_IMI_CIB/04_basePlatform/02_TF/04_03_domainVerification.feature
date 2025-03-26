#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF_03 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF_03

Feature: 04 Base platform - 03 - Domains configuration

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if the specific domain is configured
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Domains"
    Then I open the expected "<Domain>"
    Then I check for presence of the following domain with its parent on edit domain screen
      | <ParentDomain> | <Domain> |

    Examples:
      | Domain                 | ParentDomain          |
      | Top Level              | -                     |
      | WLM                    | Top Level             |
      | Sanctions & PEP        | WLM                   |
      | Transaction Filtering  | WLM                   |
      | TF Sanctions           | Transaction Filtering |
      | Armament               | Transaction Filtering |
      | Western Union          | Transaction Filtering |
      | Money Transfer and IOR | Transaction Filtering |
