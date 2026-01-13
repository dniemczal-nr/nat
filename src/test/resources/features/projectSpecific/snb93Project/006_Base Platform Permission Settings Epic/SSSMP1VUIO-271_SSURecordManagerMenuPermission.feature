#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-271 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background

@snb_apps_93
@SSSMP1VUIO-271
@snb_apps_93_1.6.0
@snb_apps_93_006

Feature: SSSMP1VUIO-271-Verify SSU Record Manager user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify SSU Record Manager user can access expected Standard Lists
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I see the following values in field-value pairs in Lists section
      | Expected Key             | Expected Value |
      | SSU Block Exclusion List | Generic List   |
      | SSU Block List           | Generic List   |
      | SSU Non Dealing List     | Generic List   |

    Examples:
      | user               |
      | ssu_record_manager |


  Scenario Outline: Verify if SSU SSU Record Manager user does not see unpermitted menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                              | False | False |
      | Group Work                           | False | False |
      | Back Office                          | False | False |
      | Administration                       | False | False |
      | Application Builder                  | False | False |
      | Workflow Configurator                | False | False |
      | Scenario Manager - IETWLMTF          | False | False |
      | Scenario Manager - IETWLMSP          | False | False |
      | Services Manager                     | False | False |
      | Command And Control                  | False | False |
      | Compliance Simulation                | False | False |
      | Watchlist Manager->Administration    | False | False |
      | Watchlist Manager->Lists->Worldcheck | False | False |
      | Watchlist Manager->Business Areas    | False | False |
      | Watchlist Manager->Processing        | False | False |

    Examples:
      | users              |
      | ssu_record_manager |