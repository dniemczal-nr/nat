#not a test!
# ??? mvn clean test -Dtags="@CreateUserGroups" -Dbrowser=Chrome
# mvn clean test -Dtags="@CreateRoles" -Denv="http://iedc1nkmdevv0630:9081/netreveal"
Feature: Common - User - Creating user groups

  Background:
    Given I open environment

  @allSCRIPTS
    @UC
  Scenario Outline: Users Creation and assign them to different groups
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I click icon button with hint: "Create User"
#    And I generate random value in variable: "USER_NAME" with prefix: "<PREFIX>"
    And I enter value: "<LOGIN>" to text field: "LOGIN"
    And I click button with label: "Cancel"
    And I select menu option: "Logout" to call screen
#    And I click on link with text: "Users"
#    And I select menu option: "Logout" to call screen
#    Then I log into application by login: "<LOGIN>" and password: "<PASSWORD>"
    Examples:
      | LOGIN    | PASSWORD  | CONFIRM_PASSWORD | TEST_USER_FIRST_NAME              | TEST_USER_LAST_NAME | GROUP_NAME                      |
      | xlogin1  | Password1 | Password1        | test_dnb_Group_Security           | test_lastname       | DNB_NR_Group_Security           |
      | xlogin2  | Password1 | Password1        | test_dnb_Norway_Payment           | test_lastname       | DNB_NR_Norway_Payment           |
      | xlogin3  | Password1 | Password1        | test_dnb_United_Kingdom_Payment   | test_lastname       | DNB_NR_United_Kingdom_Payment   |
      | xlogin4  | Password1 | Password1        | test_dnb_Denkmark_Payment         | test_lastname       | DNB_NR_Denkmark_Payment         |
      | xlogin5  | Password1 | Password1        | test_dnb_Finland_Payment          | test_lastname       | DNB_NR_Finland_Payment          |
      | xlogin6  | Password1 | Password1        | test_dnb_Germany_Payment          | test_lastname       | DNB_NR_Germany_Payment          |
      | xlogin7  | Password1 | Password1        | test_dnb_Singapore_Payment        | test_lastname       | DNB_NR_Singapore_Payment        |
      | xlogin8  | Password1 | Password1        | test_dnb_Sweden_Payment           | test_lastname       | DNB_NR_Sweden_Payment           |
      | xlogin9  | Password1 | Password1        | test_dnb_Shangai_Payment          | test_lastname       | DNB_NR_Shangai_Payment          |
      | xlogin10 | Password1 | Password1        | test_dnb_IT                       | test_lastname       | DNB_NR_IT                       |
      | xlogin11 | Password1 | Password1        | test_dnb_Norway_Bank_CDD_ODD      | test_lastname       | DNB_NR_Norway_Bank_CDD_ODD      |
      | xlogin12 | Password1 | Password1        | test_dnb_Norway_Bank_AML          | test_lastname       | DNB_NR_Norway_Bank_AML          |
      | xlogin13 | Password1 | Password1        | test_dnb_Norway_Bank_WLM_Batch    | test_lastname       | DNB_NR_Norway_Bank_WLM_Batch    |
      | xlogin14 | Password1 | Password1        | test_dnb_Norway_Bank_IUP          | test_lastname       | DNB_NR_Norway_Bank_IUP          |
      | xlogin15 | Password1 | Password1        | test_dnb_United_Kingdom_CDD_ODD   | test_lastname       | DNB_NR_United_Kingdom_CDD_ODD   |
      | xlogin16 | Password1 | Password1        | test_dnb_United_Kingdom_AML       | test_lastname       | DNB_NR_United_Kingdom_AML       |
      | xlogin17 | Password1 | Password1        | test_dnb_United_Kingdom_WLM_Batch | test_lastname       | DNB_NR_United_Kingdom_WLM_Batch |
      | xlogin18 | Password1 | Password1        | test_dnb_United_Kingdom_IUP       | test_lastname       | DNB_NR_United_Kingdom_IUP       |
      | xlogin19 | Password1 | Password1        | test_dnb_Denmark_CDD_ODD          | test_lastname       | DNB_NR_Denmark_CDD_ODD          |
      | xlogin20 | Password1 | Password1        | test_dnb_Denmark_AML              | test_lastname       | DNB_NR_Denmark_AML              |
      | xlogin21 | Password1 | Password1        | test_dnb_Denmark_WLM_Batch        | test_lastname       | DNB_NR_Denmark_WLM_Batch        |
#      | login22 | Password1 | Password1        | test_dnb_Denmark__IUP                      | test_lastname       | DNB_NR_Denmark__IUP                      |
#      | login23 | Password1 | Password1        | test_dnb_Finland_CDD_ODD                   | test_lastname       | DNB_NR_Finland_CDD_ODD                   |
#      | login24 | Password1 | Password1        | test_dnb_Finland_AML                       | test_lastname       | DNB_NR_Finland_AML                       |
#      | login25 | Password1 | Password1        | test_dnb_Finland_WLM_Batch                 | test_lastname       | DNB_NR_Finland_WLM_Batch                 |
#      | login26 | Password1 | Password1        | test_dnb_Finland_IUP                       | test_lastname       | DNB_NR_Finland_IUP                       |
#      | login27 | Password1 | Password1        | test_dnb_Germany_CDD_ODD                   | test_lastname       | DNB_NR_Germany_CDD_ODD                   |
#      | login28 | Password1 | Password1        | test_dnb_Germany_AML                       | test_lastname       | DNB_NR_Germany_AML                       |
#      | login29 | Password1 | Password1        | test_dnb_Germany_WLM_Batch                 | test_lastname       | DNB_NR_Germany_WLM_Batch                 |
#      | login30 | Password1 | Password1        | test_dnb_Germany__IUP                      | test_lastname       | DNB_NR_Germany__IUP                      |
#      | login31 | Password1 | Password1        | test_dnb_Sweden_CDD_ODD                    | test_lastname       | DNB_NR_Sweden_CDD_ODD                    |
#      | login32 | Password1 | Password1        | test_dnb_Sweden_AML                        | test_lastname       | DNB_NR_Sweden_AML                        |
#      | login33 | Password1 | Password1        | test_dnb_Sweden_WLM_Batch                  | test_lastname       | DNB_NR_Sweden_WLM_Batch                  |
#      | login34 | Password1 | Password1        | test_dnb_Sweden_IUP                        | test_lastname       | DNB_NR_Sweden_IUP                        |
#      | login35 | Password1 | Password1        | test_dnb_Singapore_CDD_ODD                 | test_lastname       | DNB_NR_Singapore_CDD_ODD                 |
#      | login36 | Password1 | Password1        | test_dnb_Singapore_AML                     | test_lastname       | DNB_NR_Singapore_AML                     |
#      | login37 | Password1 | Password1        | test_dnb_Singapore_WLM_Batch               | test_lastname       | DNB_NR_Singapore_WLM_Batch               |
#      | login38 | Password1 | Password1        | test_dnb_Singapore_IUP                     | test_lastname       | DNB_NR_Singapore_IUP                     |
#      | login39 | Password1 | Password1        | test_dnb_Shangai_CDD_ODD                   | test_lastname       | DNB_NR_Shangai_CDD_ODD                   |
#      | login40 | Password1 | Password1        | test_dnb_Shangai_AML                       | test_lastname       | DNB_NR_Shangai_AML                       |
#      | login41 | Password1 | Password1        | test_dnb_Shangai_WLM_Batch                 | test_lastname       | DNB_NR_Shangai_WLM_Batch                 |
#      | login42 | Password1 | Password1        | test_dnb_Shangai_IUP                       | test_lastname       | DNB_NR_Shangai_IUP                       |
#      | login43 | Password1 | Password1        | test_dnb_Sweden_Asset_Management_CDD_ODD   | test_lastname       | DNB_NR_Sweden_Asset_Management_CDD_ODD   |
#      | login44 | Password1 | Password1        | test_dnb_Sweden_Asset_Management_AML       | test_lastname       | DNB_NR_Sweden_Asset_Management_AML       |
#      | login45 | Password1 | Password1        | test_dnb_Sweden_Asset_Management_WLM_Batch | test_lastname       | DNB_NR_Sweden_Asset_Management_WLM_Batch |
#      | login46 | Password1 | Password1        | test_dnb_Sweden_Asset_Management_IUP       | test_lastname       | DNB_NR_Sweden_Asset_Management_IUP       |
#      | login47 | Password1 | Password1        | test_dnb_Sweden_Finans_CDD_ODD             | test_lastname       | DNB_NR_Sweden_Finans_CDD_ODD             |
#      | login48 | Password1 | Password1        | test_dnb_Sweden_Finans_AML                 | test_lastname       | DNB_NR_Sweden_Finans_AML                 |
#      | login49 | Password1 | Password1        | test_dnb_Sweden_Finans_WLM_Batch           | test_lastname       | DNB_NR_Sweden_Finans_WLM_Batch           |
#      | login50 | Password1 | Password1        | test_dnb_Sweden_Finans_IUP                 | test_lastname       | DNB_NR_Sweden_Finans_IUP                 |
#      | login51 | Password1 | Password1        | test_dnb_Sweden_Kort_CDD_ODD               | test_lastname       | DNB_NR_Sweden_Kort_CDD_ODD               |
#      | login52 | Password1 | Password1        | test_dnb_Sweden_Kort_AML                   | test_lastname       | DNB_NR_Sweden_Kort_AML                   |
#      | login53 | Password1 | Password1        | test_dnb_Sweden_Kort_WLM_Batch             | test_lastname       | DNB_NR_Sweden_Kort_WLM_Batch             |
#      | login54 | Password1 | Password1        | test_dnb_Sweden_Kort_IUP                   | test_lastname       | DNB_NR_Sweden_Kort_IUP                   |
#      | login55 | Password1 | Password1        | test_dnb_Norway_Asset_Management_CDD_ODD   | test_lastname       | DNB_NR_Norway_Asset_Management_CDD_ODD   |
#      | login56 | Password1 | Password1        | test_dnb_Norway_Asset_Management_AML       | test_lastname       | DNB_NR_Norway_Asset_Management_AML       |
#      | login57 | Password1 | Password1        | test_dnb_Norway_Asset_Management_WLM_Batch | test_lastname       | DNB_NR_Norway_Asset_Management_WLM_Batch |
#      | login58 | Password1 | Password1        | test_dnb_Norway_Asset_Management_IUP       | test_lastname       | DNB_NR_Norway_Asset_Management_IUP       |
#      | login59 | Password1 | Password1        | test_dnb_Norway_Finans_CDD_ODD             | test_lastname       | DNB_NR_Norway_Finans_CDD_ODD             |
#      | login60 | Password1 | Password1        | test_dnb_Norway_Finans_AML                 | test_lastname       | DNB_NR_Norway_Finans_AML                 |
#      | login61 | Password1 | Password1        | test_dnb_Norway_Finans_WLM_Batch           | test_lastname       | DNB_NR_Norway_Finans_WLM_Batch           |
#      | login62 | Password1 | Password1        | test_dnb_Norway_Finans_IUP                 | test_lastname       | DNB_NR_Norway_Finans_IUP                 |
#      | login63 | Password1 | Password1        | test_dnb_Norway_Kort_CDD_ODD               | test_lastname       | DNB_NR_Norway_Kort_CDD_ODD               |
#      | login64 | Password1 | Password1        | test_dnb_Norway_Kort_AML                   | test_lastname       | DNB_NR_Norway_Kort_AML                   |
#      | login65 | Password1 | Password1        | test_dnb_Norway_Kort_WLM_Batch             | test_lastname       | DNB_NR_Norway_Kort_WLM_Batch             |
#      | login66 | Password1 | Password1        | test_dnb_Norway_Kort_IUP                   | test_lastname       | DNB_NR_Norway_Kort_IUP                   |
#      | login67 | Password1 | Password1        | test_dnb_Norway_Eiendom_CDD_ODD            | test_lastname       | DNB_NR_Norway_Eiendom_CDD_ODD            |
#      | login68 | Password1 | Password1        | test_dnb_Norway_Livsforsikring_CDD_ODD     | test_lastname       | DNB_NR_Norway_Livsforsikring_CDD_ODD     |
#      | login69 | Password1 | Password1        | test_dnb_Norway_Livsforsikring_AML         | test_lastname       | DNB_NR_Norway_Livsforsikring_AML         |
#      | login70 | Password1 | Password1        | test_dnb_Norway_Livsforsikring_WLM_Batch   | test_lastname       | DNB_NR_Norway_Livsforsikring_WLM_Batch   |
#      | login71 | Password1 | Password1        | test_dnb_Norway_Livsforsikring_IUP         | test_lastname       | DNB_NR_Norway_Livsforsikring_IUP         |
#      | login72 | Password1 | Password1        | test_dnb_Norway_Skadeforsikring_CDD_ODD    | test_lastname       | DNB_NR_Norway_Skadeforsikring_CDD_ODD    |
#      | login73 | Password1 | Password1        | test_dnb_Norway_Skadeforsikring_AML        | test_lastname       | DNB_NR_Norway_Skadeforsikring_AML        |
#      | login74 | Password1 | Password1        | test_dnb_Norway_Skadeforsikring_WLM_Batch  | test_lastname       | DNB_NR_Norway_Skadeforsikring_WLM_Batch  |
#      | login75 | Password1 | Password1        | test_dnb_Norway_Skadeforsikring_IUP        | test_lastname       | DNB_NR_Norway_Skadeforsikring_IUP        |
##      |	login76	|	Password1	|	Password1	|	test_dnb_Norway_Næringsmegling_CDD_ODD	|	test_lastname	|	DNB_NR_Norway_Næringsmegling_CDD_ODD	|