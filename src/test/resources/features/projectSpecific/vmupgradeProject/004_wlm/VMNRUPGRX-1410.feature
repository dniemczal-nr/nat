#mvn clean verify -Dcucumber.filter.tags="@wlm_regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1410
@wlm_regression
@full_regression
@zn_testing
Feature: [VMNRUPGRX-1410] Ensure VM Users have correct screen access for IET Scenario Manager
#Feature: Test of accessibility of NetReveal menu items for users

 Background:
  Given I open NetReveal Environment

 @MenuItemsAreAvailableAsExpected
 Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
  When I log into NetReveal as "<user>"
  And I am on Main Menu
  Then I assert that menu item: "<page>" "<isItemAvailable>" available
  When I open menu item: "<page>" - step "<isStepActive>" active
  Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active
  And I assert that I can see any element with text "<string1>"
  And I assert that I can see any element with text "<string2>"

  @MenuItems_Admin
  @OOTB_Permissions
  Examples:
   | user  | page                                                                     | title                                    | isItemAvailable | isStepActive | string1 | string2 |
#Scenario Manager - IETWLMSP
   |  test_lpe_risksysmgr | Scenario Manager - IETWLMSP->Scenario Manager             | Configurations                         | is              | is           | Production | Development |
   |  test_lpe_risksysmgr | Scenario Manager - IETWLMSP->Shared List Management       | Sanctions & PEP Configurations                   | is              | is           | Production | Development |
   |  test_lpe_risksysmgr | Scenario Manager - IETWLMSP->System Log                   | System Log                               | is              | is           | Search System Log  | System Log  |
   |  test_lpe_risksysmgr | Scenario Manager - IETWLMSP->Bulk Operations              | Bulk Operations                        | is              | is           | Bulk Operations      | New Bulk Operation |
#
   |  test_lpe_fraudtech | Scenario Manager - IETWLMSP->Scenario Manager             | Configurations                         | is              | is           | Production | Development |
   |  test_lpe_fraudtech | Scenario Manager - IETWLMSP->Shared List Management       | Sanctions & PEP Configurations                   | is              | is           | Production | Development |
   |  test_lpe_fraudtech | Scenario Manager - IETWLMSP->System Log                   | System Log                               | is              | is           | Search System Log  | System Log  |
   |  test_lpe_fraudtech | Scenario Manager - IETWLMSP->Bulk Operations              | Bulk Operations                        | is              | is           | Bulk Operations      | New Bulk Operation |
#
   |  test_live_fraudtech | Scenario Manager - IETWLMSP->Scenario Manager             | Configurations                         | is              | is           | Production | Development |
   |  test_live_fraudtech | Scenario Manager - IETWLMSP->Shared List Management       | Sanctions & PEP Configurations                   | is              | is           | Production | Development |
   |  test_live_fraudtech | Scenario Manager - IETWLMSP->System Log                   | System Log                               | is              | is           | Search System Log  | System Log  |
   |  test_live_fraudtech | Scenario Manager - IETWLMSP->Bulk Operations              | Bulk Operations                        | is              | is           | Bulk Operations      | New Bulk Operation |
   #