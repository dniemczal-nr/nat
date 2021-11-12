#mvn clean test -Dcucumber.filter.tags="@Login" -DreuseBrowser=false -Denv=http://iedc1nkmdevv0657:9081/netreveal/loginPerform.do -Dbrowser=Chrome -Dworkspace="D:\Users\maciej.turon\repo\beast" -DprojectName="DNB_UPGRADE_LOT3" -Dthreads=1 -Dmaximise=true -Dresolution=1920x1080 -DbuildNo="-1" -DappVersion=7.7 -DcustomBrowserImpl=com.util.ChromeOptionsImpl
#
@all
@common
@P1
@Login
Feature: [BASE][P1] Login verification

  Background:
    Given I open environment

  @DNBPLATMIG-34
  @DNBPLATMIG-test
  Scenario: A test for NetReveal Login
    When I am on login page
    When I log into application by login: "admin" and password: "password"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-34
#  Scenario: A test for NetReveal Login failed - For test creation usage only
#    When I am on login page
#    When I log into application by login: "admin" and password: "test"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-34
  Scenario: A test for NetReveal Login failed
    When I am on login page
    When I log into application by login: "admin" and password: "test"
    And I see warning containing message: "CBP-10012 - Login authentication failed."