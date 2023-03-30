@all
@common
@P2
@CasesMigration_NavigationToUnmappedAccounts

Feature: [CASES MIGRATION][P2] Processing - User should not be able to navigate to Unmapped Accounts

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    @DNBPLATMIG-4296_1
  Scenario Outline: [AC S12] User should not be able to navigate to Unmapped Accounts - executing SQL Queries
    When I run DB update: "<query>"
    And I select value: "<selectedValues>" from "<fromValues>" where "1=1"
    And I logout from application

    Examples:
      | query                                                                                    | selectedValues                        | fromValues                                                            | caseName       | caseName2     | accountNo | accountNo2           |
      # AltInn
      | update H_MT2_ACCOUNTS set account_id_77=null where ACT_NO='CC2222'                       | hc.case_identifier, hc.case_name,ha.* | H_MT2_ACCOUNTS ha inner join h_cases hc on ha.case_key=hc.case_key    | (H) Leiv Erdal | (H) RANA RANA | CC2222    | REFACCTEST7620090105 |
       # Non-AltInn
      | update H_LINKED_ACCOUNTS set account_id_77=null where case_key=44058 and account_id='10' | hc.case_identifier,hc.case_name, ha.* | H_LINKED_ACCOUNTS ha inner join h_cases hc on ha.case_key=hc.case_key | (H) Leiv Erdal | (H) RANA RANA | CC2222    | REFACCTEST7620090105 |


  @DNBPLATMIG-4296_2
  Scenario Outline: [AC S12] User should not be able to navigate to Unmapped Accounts - navigating Accounts - NO customer in DB
    And I go to Case with name: "<caseName>"
    And I click on tab with part of label: "Accounts"
    And I click on link with text: "<accountNo>"
    Then I see value: "Error:" in field: "EIM__NoAccountInDatabase__EIM__ErrorNoAccount"
    Then I see part of value: "find this account in our database" in field: "pairRight fieldspan_EIM__ErrorNoAccount "
    And I logout from application

    Examples:
      | caseName        | accountNo |
      # AltInn
      | (H) Leiv Erdal  | CC2222    |
      # Non-AltInn
      | (H) CASE_LF_002 | 10        |

  @DNBPLATMIG-4296_3
  Scenario Outline: [AC S12] User should not be able to navigate to Unmapped Accounts - navigating Accounts - Customer in DB
    When I go to Case with name: "<caseName>"
    And I click on tab with part of label: "Accounts"
    And I click on link with text: "<accountNo>"
    Then I see page with title: "<pageTitle>"
    And I logout from application

    Examples:
      | caseName        | accountNo            | pageTitle                                   |
      # AltInn
      | (H) RANA RANA   | REFACCTEST7620090105 | EIM: Account: RANA                          |
      # Non-AltInn
      | (H) CASE_LF_002 | AA1111               | EIM: Account: MOHAMED AOUADI AL-AOUADI(192) |




