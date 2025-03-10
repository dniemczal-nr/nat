#mvn clean verify -Dcucumber.filter.tags="@Metro_Detection_AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Metro_DetectionAML_Alerts
@Metro_AML
@MBV9-1640

Feature: Test for AML detection

  # TO DO:
  # - transfer alertTexts to CSV file

  @Metro_DetectionAML_Alerts_Positive
  Scenario Outline: Checking AML generated alerts in database - positive cases
      Then I assert that aml alerts have correct alert text
    Examples:
      | scenarioName | scenarioVariant | alertText                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
    #MBV9-322 MBV9-1063 overriden by MBV9-1541 MBV9-1573
      | SS004        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
    #MBV9-322 MBV9-1064 overriden by MBV9-1541 MBV9-1573
      | SS004        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-322 MBV9-1065 overriden by MBV9-1541 MBV9-1573
      | SS004        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-330 MBV9-1107
      | SS057        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
    #MBV9-330 MBV9-1108
      | SS057        | P%2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-330 MBV9-1109
      | SS057        | P%3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-323 MBV9-1085
      | DS09a        | P1              |                                                                                                                                                                                                                                          |
    #MBV9-323 MBV9-1086
      | DS09a        | P2              |                                                                                                                                                                                                                                       |
    #MBV9-326 MBV9-1079
      | SS061        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                 |
    #MBV9-326 MBV9-1080 overriden by MBV9-1541 MBV9-1573
      | SS061        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-329 MBV9-1098
      | SS060        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
    #MBV9-329 MBV9-1099 overriden by MBV9-1541 MBV9-1573
      | SS060        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-329 MBV9-1100
      | SS060        | P3              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
    #MBV9-329 MBV9-1101 overriden by MBV9-1541 MBV9-1573
      | SS060        | P%4              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-307 MBV9-998
      | DS04a        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
    #MBV9-307 MBV9-1007
      | DS04a        | P2              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
    #MBV9-319 MBV9-1000
      | DS26a        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
    #MBV9-319 MBV9-1001
      | DS26a        | P2              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
    #MBV9-319 MBV9-1002
      | DS26a        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-319 MBV9-1004
      | DS26a        | P5              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-320 MBV9-990
      | DS25a        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
    #MBV9-320 MBV9-991
      | DS25a        | P2              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
    #MBV9-320 MBV9-992
      | DS25a        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-320 MBV9-993
      | DS25a        | P4              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
    #MBV9-320 MBV9-994
      | DS25a        | P5              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-321 MBV9-1017
      | SS042        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-321 MBV9-1018
      | SS042        | P2              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-324 MBV9-1072
      | DS11a        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
    #MBV9-324 MBV9-1073
      | DS11a        | P2              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-325 MBV9-1025
      | DS13a        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-325 MBV9-1027
      | DS13a        | P%2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-327 MBV9-1038
      | SS054        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
    #MBV9-327 MBV9-1039
      | SS054        | P2              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
    #MBV9-328 MBV9-1043
      | SS058        | P1              |  |
    #MBV9-328 MBV9-1044
      | SS058        | P2              |                |
    #MBV9-328 MBV9-1050
      | SS058        | P3              |  |
    #MBV9-328 MBV9-1051
      | SS058        | P4              |                  |
    #MBV9-331 MBV9-1059 overriden by MBV9-1541 MBV9-1573
      | SS031        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
    #MBV9-305 MBV9-901
      | DS02a        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
    #MBV9-306 MBV9-881
      | DS06a        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
    #MBV9-306 MBV9-882
      | DS06a        | P2              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
    #MBV9-273 MBV9-454
      | SS001        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
    #MBV9-273 MBV9-456
      | SS001        | P2              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
    #MBV9-273 MBV9-458
      | SS001        | P3              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
    #MBV9-273 MBV9-459
     | SS001        | P4              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
    #MBV9-273 MBV9-461
      | SS001        | P5              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
    #MBV9-273 MBV9-463
      | SS001        | P6              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
    #MBV9-273 MBV9-566
      | SS001        | P7              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
    #MBV9-272 MBV9-1011
      | SS052        | P1              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
    #MBV9-272 MBV9-1012
      | SS052        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-272 MBV9-1013
      | SS052        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
    #MBV9-272 MBV9-1014
      | SS052        | P4              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |

  #MBV9-1160 DS13a missing space
  @Metro_DetectionAML_Alerts_Negative
  Scenario Outline: Checking AML alerts in database - negative cases
    Then I assert that alert is not generated for scenario name "<scenarioName>" with variant "<scenarioVariant>" and customer

    Examples:
      | scenarioName | scenarioVariant |
    #MBV9-322 MBV9-1067
      | SS004        | N2              |
    #MBV9-322 MBV9-1068
      | SS004        | N3              |
    #MBV9-322 MBV9-1069
      | SS004        | N4              |
    #MBV9-322 MBV9-1070
      | SS004        | N5              |
    #MBV9-330 MBV9-1111
      | SS057        | N2              |
    #MBV9-330 MBV9-1112
      | SS057        | N3              |
    #MBV9-323 MBV9-1088
      | DS09a        | N1              |
    #MBV9-323 MBV9-1089
      | DS09a        | N2              |
    #MBV9-326 MBV9-1081
      | SS061        | N1              |
    #MBV9-326 MBV9-1082
      | SS061        | N2              |
    #MBV9-326 MBV9-1083
      | SS061        | N3              |
    #MBV9-326 MBV9-1084
      | SS061        | N4              |
    #MBV9-329 MBV9-1104
      | SS060        | N1              |
    #MBV9-329 MBV9-1105
      | SS060        | N2              |
    #MBV9-307 MBV9-1008
      | DS04a        | N1              |
    #MBV9-307 MBV9-1009
      | DS04a        | N2              |
    #MBV9-319 MBV9-1005
      | DS26a        | N1              |
    #MBV9-319 MBV9-1006
      | DS26a        | N2              |
    #MBV9-320 MBV9-995
      | DS25a        | N1              |
    #MBV9-320 MBV9-997
      | DS25a        | N2              |
    #MBV9-321 MBV9-1019
      | SS042        | N1              |
    #MBV9-321 MBV9-1020
      | SS042        | N2              |
    #MBV9-324 MBV9-1074
      | DS11a        | N1              |
    #MBV9-324 MBV9-1075
      | DS11a        | N2              |
    #MBV9-325 MBV9-1026
      | DS13a        | N2              |
    #MBV9-325 MBV9-1029
      | DS13a        | N1              |
    #MBV9-327 MBV9-1040
      | SS054        | N1              |
    #MBV9-327 MBV9-1041
      | SS054        | N2              |
    #MBV9-328 MBV9-1045
      | SS058        | N1              |
    #MBV9-328 MBV9-1046
      | SS058        | N2              |
    #MBV9-328 MBV9-1047
      | SS058        | N3              |
    #MBV9-328 MBV9-1048
      | SS058        | N4              |
    #MBV9-328 MBV9-1049
      | SS058        | N5              |
    #MBV9-328 MBV9-1052
      | SS058        | N6              |
    #MBV9-328 MBV9-1053
      | SS058        | N7              |
    #MBV9-328 MBV9-1054
      | SS058        | N8              |
    #MBV9-328 MBV9-1055
      | SS058        | N9              |
    #MBV9-328 MBV9-1056
      | SS058        | N0              |
    #MBV9-331 MBV9-1060
      | SS031        | N1              |
    #MBV9-331 MBV9-1061
      | SS031        | N2              |
    #MBV9-331 MBV9-1062
      | SS031        | N3              |
    #MBV9-305 MBV9-902
      | DS02a        | N1              |
    #MBV9-306 MBV9-883
      | DS06a        | N1              |
    #MBV9-306 MBV9-884
      | DS06a        | N2              |
    #MBV9-306 MBV9-885
      | DS06a        | N3              |
    #MBV9-273 MBV9-455
      | SS001        | N1              |
    #MBV9-273 MBV9-457
      | SS001        | N2              |
    #MBV9-273 MBV9-460
      | SS001        | N3              |
    #MBV9-273 MBV9-462
      | SS001        | N4              |
    #MBV9-273 MBV9-568
      | SS001        | N5              |
    #MBV9-273 MBV9-569
      | SS001        | N6              |
    #MBV9-273 MBV9-570
      | SS001        | N7              |
    #MBV9-273 MBV9-571
      | SS001        | N8              |
    #MBV9-272 MBV9-1015
      | SS052        | N1              |
    #MBV9-272 MBV9-1016
      | SS052        | N2              |

  Scenario Outline: Checking alert visibility on the UI mechanism
    When I am getting first aml alert identifier which is not visible on UI
    And I update first aml alert identifier to be visible on UI
    And I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search first AML Alert which was previously not on UI on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I logout

    Examples:
      | user  |
      | admin |

  Scenario Outline: Reverting alert visibility
    When I update first aml alert identifier to be invisible on UI
    And I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search first AML Alert which was previously not on UI on All Alerts Page
    Then I assert that Matching Alerts table is empty on All Alerts Page
    And I logout

    Examples:
      | user  |
      | admin |
