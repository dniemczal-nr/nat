#mvn clean verify -Dtags="@TC_PERMISSION_06" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@NetReveal
#@NetRevealSanity
#@P1
#@NoWLM
#@MainMenu
#@PnC
#@Permission


Feature: Verify groups for user

  Background:
    Given I open NetReveal Environment


  #@TC_ADMIN_IT_01 - naming to verify
  Scenario: TC_ADMIN_IT_01
    When I log into NetReveal as "Administrateur IT"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    # By.linkText() "admin"
    And I am going to User Create Role Tab
    #need to verify if all the role are included [table]
    # verify if admin group is available
    #And I am going to User Create Role Tab // change to Groups
    #need to verify if all the groups are included Members of[select]
      #verify if admin effective permissions is available
    #And I am going to User Create Role Tab // change to effective permissions
    #need to verify if all the effective permissions are included [table with search text box]
    #| View Alerts                                    |
    #| Work Alerts                                    |
    #| View Cases                                     |
    #| Case Groups                                    |
    #| Work Cases                                     |
    #| Mass Clone Alerts                              |
    #| Core Investigator Framework Tools              |
    #| Assign Alerts                                  |
    #| Assign Cases                                   |
    #| Delegate Tasks                                 |
    #| EIM Admin Role                                 |
    #| Command and Control Reporting Administrator    |
    #| Command and Control Reporting Builder          |
    #| EIM Org/Domanis Filtering                      |
    #| Queue Supervisor                               |
    #| Queue Subscriber                               |
    #| nrsearch_search                                |
    #| nrsearch_admin                                 |
    #| nvm_user                                       |
    #| nvm_admin                                      |
    And I am on Main Menu
    And I am logging out