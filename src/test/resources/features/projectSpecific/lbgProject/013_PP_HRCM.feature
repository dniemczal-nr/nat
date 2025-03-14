Feature: Validate the navigations of Netreveal application

@TMENDURE-7811
Scenario: HRCMVerify All 4 tabs are available.
    Given User logs into Netreveal Application PP HRCM
    When Navigate to group work -> HRCM cases
    And Verify major 4 tabs
	And Logout

 
@TMENDURE-10155 @Regression
Scenario: VerifyHRCMcasesTerminateListTabColumnOrder
     Given User logs into Netreveal Application PP HRCM
     When Navigate to group work -> HRCM cases
     And VerifyHRCMcasesTerminateListTabColumnOrder
     And Logout



