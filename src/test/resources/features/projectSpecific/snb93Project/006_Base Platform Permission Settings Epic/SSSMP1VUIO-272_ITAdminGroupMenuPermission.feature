#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-272 -Dheadless=false




@snb_apps_93
@SSSMP1VUIO-272
@snb_apps_93_1.8.0
@snb_apps_93_006
@list_permission_1

Feature: SSSMP1VUIO-272-Verify IT Admin user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1- Verify IT Admin user can access expected Standard Lists and Worldcheck

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I see the following values in field-value pairs in Lists section
      | Expected Key                            | Expected Value |
      | AML Monitoring Exclusion List-SARIE     | Generic List   |
      | AML Monitoring Exclusion List-SWIFT     | Generic List   |
      | AML Monitoring Exclusion List-MoneyGram | Generic List   |
      | AML Monitoring Exclusion List-QuickPay  | Generic List   |
      | AML Monitoring List - SARIE             | Generic List   |
      | AML Monitoring List-QuickPay            | Generic List   |
      | AML Monitoring List-MoneyGram           | Generic List   |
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
    And I filter results by "List Name" column with "WC_SANCTIONS" value
    Then I see the following values in field-value pairs in Lists section
      | Expected Key           | Expected Value |
      | WC_SANCTIONS_MONEYGRAM | Group List     |
      | WC_SANCTIONS_QUICKPAY  | Group List     |
      | WC_SANCTIONS_SARIE     | Group List     |
      | WC_SANCTIONS_SWIFT     | Group List     |
    Then I am logging out
    Examples:

      | user         |
      | snb_it_admin |

  Scenario Outline: 2- Verify if IT Admin can navigate to all required Administration menu items
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    #Test Main Menu Administration accessibility
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | Administration->Authentication->Users                   | True | False |
      | Administration->Authentication->Create User             | True | False |
      | Administration->Authentication->Groups                  | True | False |
      | Administration->Authentication->Create Group            | True | False |
      | Administration->Authentication->Home Page Editor        | True | False |
      | Administration->Authentication->LDAP Servers            | True | False |
      | Administration->User Monitoring->User Trace Results     | True | False |
      | Administration->Authorisation->Roles                    | True | False |
      | Administration->Authorisation->Permission Editor        | True | False |
      | Administration->Authorisation->Domains                  | True | False |
      | Administration->Authorisation->Organizational Units     | True | False |
      | Administration->Auditing->Audit Log Search              | True | False |
      | Administration->Auditing->Audit Configuration           | True | False |
      | Administration->Auditing->User Summary                  | True | False |
      | Administration->Auditing->Permission Analysis           | True | False |
      | Administration->Auditing->Role Analysis                 | True | False |
      | Administration->Security->Security Classifications      | True | False |
      | Administration->Security->Authentication Control        | True | False |
      | Administration->Session Management->Active Sessions     | True | False |
      | Administration->Session Management->Session Parameters  | True | False |
      | Administration->Scheduler->Job Schedules                | True | False |
      | Administration->Connectivity->Dynamic DataSources       | True | False |
      | Administration->Connectivity->DataSource Parameters     | True | False |
      | Administration->Connectivity->External Connectors       | True | False |
      | Administration->Maintenance->Account Statuses           | True | False |
      | Administration->Maintenance->Product Source Types       | True | False |
      | Administration->Maintenance->Branches                   | True | False |
      | Administration->Maintenance->Countries                  | True | False |
      | Administration->Maintenance->Currencies                 | True | False |
      | Administration->Maintenance->Customer Statuses          | True | False |
      | Administration->Maintenance->Customer Types             | True | False |
      | Administration->Maintenance->Lookup List                | True | False |
      | Administration->Maintenance->Lookup Range List          | True | False |
      | Administration->Maintenance->Transaction Types          | True | False |
      | Administration->System->Installed Modules               | True | False |
      | Administration->System->System Parameters               | True | False |
      | Administration->System->Licencing                       | True | False |
      | Administration->Config Management->Menu Editor          | True | False |
      | Administration->Config Management->Import Configuration | True | False |
      | Administration->Config Management->Export Configuration | True | False |
      | Administration->Operations->Lock Manager                | True | False |
      | Administration->Operations->System Metrics              | True | False |
      | Administration->Operations->Server States               | True | False |
      | Administration->Operations->User Activity Traces        | True | False |
      | Administration->Operations->Tracing Parameters          | True | False |
      | Administration->Operations->Database Release History    | True | False |
      | Administration->Operations->Login Notices               | True | False |
      | Administration->Batch Process Monitor                   | True | False |
      | Application Builder->Import Application                 | True | False |
      | Application Builder->Reload Applications                | True | False |
      | Application Builder->SQL Test Results                   | True | False |
      | Workflow Configurator->Import Workflows                 | True | False |
      | Workflow Configurator->Export Workflows                 | True | False |
      | Workflow Configurator->Reload Workflows                 | True | False |
    Then I am logging out

    Examples:
      | user         |
      | snb_it_admin |

  Scenario Outline: 3- Verify if IT Admin can navigate to all required WLM Administration menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
        #Test WLM Administration accessibility
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I see page with title: "Standard List Manager"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    Then I see page with title: "Worldcheck List Manager"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    Then I see page with title: "Model Repository"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Manager"
    Then I see page with title: "DataSource Manager"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    Then I see page with title: "Detection Check Manager"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Labels"
    Then I see page with title: "Data Label Manager"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Export WLM config"
    Then I see page with title: "Export WLM Configuration"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Import WLM config"
    Then I see page with title: "Import WLM Configuration"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Detection Algorithm Manager"
    Then I see page with title: "Detection Algorithm Manager"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Check Reason Manager"
    Then I see page with title: "Check Reason Manager"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Rule Sets"
    Then I see page with title: "Normalization Rule Sets"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Data Source Rules"
    Then I see page with title: "Text Normalization Data Source Rules"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Watch List Rules"
    Then I see page with title: "Text Normalization Watch List Rules"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Test"
    Then I see page with title: "Text Normalization Test"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Normalization Manager"
    Then I see page with title: "Normalization Manager"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->View Coverage Report"
    Then I see page with title: "WLM Coverage Report"
    #test WLM Business area accessibility
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Business Areas->Business Area Listing"
    Then I see page with title: "Business Area Listing"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Business Areas->Create Business Area"
    Then I see page with title: "Create Business Area"
    #test WLM processing accessibility
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Processing->Batch Processing"
    Then I see page with title: "Batch Processing"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Processing->Business Area processing"
    Then I see page with title: "Business Area Processing"
    And I click button with label: "Cancel"
    #test match exclusion accessibility
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    Then I see page with title: "Match Exclusion Rules"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Recorded Match Exclusions"
    Then I see page with title: "Recorded Match Exclusions"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Groups"
    Then I see page with title: "Match Exclusion Groups"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration"
    Then I see page with title: "Reload Match Exclusion Configuration"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration"
    Then I see page with title: "Export Match Exclusion Configuration"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration"
    Then I see page with title: "Import Match Exclusion Configuration"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker"
    Then I see page with title: "Match Exclusion Rule Checker"
    Then I am logging out

    Examples:
      | users        |
      | snb_it_admin |

  Scenario Outline: 4- Verify if IT Admin does not see unpermitted menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                             | False | False |
      | Group Work                          | False | False |
      | Back Office                         | False | False |
      | Administration->Queuing and Routing | False | False |
      | Scenario Manager - IETWLMTF         | False | False |
      | Scenario Manager - IETWLMSP         | False | False |
      | Services Manager                    | False | False |
      | Command And Control                 | False | False |
      | Compliance Simulation               | False | False |
    Then I am logging out


    Examples:
      | users        |
      | snb_it_admin |