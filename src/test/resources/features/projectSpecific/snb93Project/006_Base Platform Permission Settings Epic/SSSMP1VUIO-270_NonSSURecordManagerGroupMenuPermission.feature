#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-270 -Dheadless=false




@snb_apps_93
@SSSMP1VUIO-270
@snb_apps_93_1.8.0
@snb_apps_93_006
@list_permission_1

Feature: SSSMP1VUIO-270-Verify Non SSU Record Manager user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Non SSU Record Manager user can access expected Standard Lists

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I see the following values in field-value pairs in Lists section
      | Expected Key                            | Expected Value |
      | AML Monitoring Exclusion List-SARIE     | Generic List   |
      | AML Monitoring Exclusion List-SWIFT     | Generic List   |
      | AML Monitoring Exclusion List-MoneyGram | Generic List   |
      | AML Monitoring Exclusion List-QuickPay  | Generic List   |
      | AML Monitoring List-QuickPay            | Generic List   |
      | AML Monitoring List-MoneyGram           | Generic List   |
      | AML Monitoring List - SARIE             | Generic List   |
      | AML Monitoring List - SWIFT             | Generic List   |
      | High Risk Countries List-QPMG           | Generic List   |
      | High Risk Countries List                | Generic List   |
      | Internal BIC Codes List                 | Generic List   |
      | Internal Currency list                  | Generic List   |
      | Internal Keywords list                  | Generic List   |
      | OFAC Country List                       | Generic List   |
      | SNB Internal Exclusion List             | Generic List   |
      | SNB Internal list                       | Generic List   |
      | Worldcheck SARIE Exclusion List         | Generic List   |
      | Worldcheck SWIFT Exclusion list         | Generic List   |
      | Worldcheck MoneyGram Exclusion List     | Generic List   |
      | Worldcheck QuickPay Exclusion List      | Generic List   |
      | Worldcheck PreScreening Exclusion List  | Generic List   |
      | AML Restricted Clients List             | Generic List   |
      | Fraud List                              | Generic List   |
      | Legal List                              | Generic List   |
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I filter results by "List Name" column with "WC_Sanctions" value
    And I wait for end of the processing
    Then I see the following values in field-value pairs in Lists section
      | Expected Key           | Expected Value |
      | WC_SANCTIONS_MONEYGRAM | Group List     |
      | WC_SANCTIONS_QUICKPAY  | Group List     |
      | WC_SANCTIONS_SARIE     | Group List     |
      | WC_SANCTIONS_SWIFT     | Group List     |
    Then I am logging out

    Examples:

      | user                   |
      | non_ssu_record_manager |

  Scenario Outline: Verify if Non SSU Record Manager can navigate to all required menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    #test match exclusion accessibility
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I see page with title: "Standard List Manager"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    Then I see page with title: "Worldcheck List Manager"
    Then I am logging out

    Examples:
      | users                  |
      | non_ssu_record_manager |

  Scenario Outline: Verify if Non SSU Record Manager does not see unpermitted menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #| path to menu item | is path expected | is submenu |
      | My Work                            | False | False |
      | Group Work                         | False | False |
      | Back Office                        | False | False |
      | Dashboards                         | False | False |
      | Administration                     | False | False |
      | Application Builder                | False | False |
      | Workflow Configurator              | False | False |
      | Scenario Manager - IETWLMTF        | False | False |
      | Scenario Manager - IETWLMSP        | False | False |
      | Services Manager                   | False | False |
      | Command And Control                | False | False |
      | Compliance Simulation              | False | False |
      | Watchlist Manager->Administration  | False | False |
      | Watchlist Manager->Business Areas  | False | False |
      | Watchlist Manager->Processing      | False | False |
      | Watchlist Manager->Match Exclusion | False | False |
    Then I am logging out


    Examples:
      | users                  |
      | non_ssu_record_manager |