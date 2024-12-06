Feature: Validate the navigations of Netreveal application

@TMENDURE-7811
Scenario: HRCMVerify All 4 tabs are available.
    Given User logs into Netreveal Application PP HRCM
    When NavigateToGroupWorkAndHRCMcases
    And VerifyMajor4Tabs
	And Logout

 
@TMENDURE-10155 @Regression
Scenario: VerifyHRCMcasesTerminateListTabColumnOrder
     Given User logs into Netreveal Application PP HRCM
     When NavigateToGroupWorkAndHRCMcases
     And VerifyHRCMcasesTerminateListTabColumnOrder
     And Logout



