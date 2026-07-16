#mvn clean verify -Dcucumber.filter.tags="@374_Verify_Successful_Services_Manager_Error_Suppression"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#TO-DO Add-Again
#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@000_VerifySuccessfullRestAPI

Feature: Project Specific - 000 - Verify successful REST API - MS CP CCL

  Background:
    Given I open NetReveal Environment

  @BHFS-0000
  Scenario Outline: Verify successful REST API - MS CP CCL
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
    #1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"
#1
	And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml" and store Response Info
   And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_MS.xml"
          And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CP.xml"
#    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml" and store Response Info
#    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_0_CCL.xml"

    Examples:
      | user    |
      | admin   |
