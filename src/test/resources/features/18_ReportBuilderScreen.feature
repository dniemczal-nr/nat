##mvn clean verify -Dtags="@18" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@18
#
#Feature: 18 Report Builder screen
#
#  Background:
#    Given I open NetReveal Environment
#
#  @18-2
#  @Sanity
#  @Sanity18-2
#  @ReportBuilder
#  @Permissions
#  @WLM
#  @BasePlat
#  @Visibility
#  @Positive
#  Scenario Outline: Verify that it is possible to configure a report based on given conditions - (Category, X-axis, Y-axis, Series) dropdowns need to contain correct options
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Command And Control->Report Builder"
#    And I provide following criteria on Report Builder screen:
#      | field       | value         |
#      | Channel     | <Channel>     |
#      | Data Source | <Data Source> |
#    Then I assert that I can see following options in Category dropdown on Report Builder screen:
#      | <Category Options> |
#    And I assert that I can see following options in X-axis dropdown on Report Builder screen:
#      | <X-axis Options> |
#    And I assert that I can see following options in Y-axis dropdown on Report Builder screen:
#      | <Y-axis Options> |
#    And I assert that I can see following options in Series dropdown on Report Builder screen:
#      | <Series Options> |
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-2287
#    @EBE000320-2287UC1
#    @EBE000320-3441Regression
#    Examples:
#      | User                       | Channel | Data Source                   | Category Options                                                          | X-axis Options                                                                                                                  | Y-axis Options                                                              | Series Options                                                                                                             |
#      | L1 TSS Supervisor DK group | WLM     | Cases                         | Open WLM Cases,Previous 12 months closed cases,WLM Cases,WLM Closed Cases | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Orgunit,Sub Type,Time | Count of Cases                                                              | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Orgunit,Sub Type |
#      | L1 TSS Supervisor DK group | WLM     | Alerted Subjects by Watchlist |                                                                           | Subject ID,Subject Name,Subject Type,Watchlist                                                                                  | Count of Subject ID                                                         | Subject ID,Subject Name,Subject Type,Watchlist                                                                             |
#      | L2 TSS Supervisor DK group | WLM     | Cases                         | Open WLM Cases,Previous 12 months closed cases,WLM Cases,WLM Closed Cases | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Orgunit,Sub Type,Time | Count of Cases                                                              | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Orgunit,Sub Type |
#      | L2 TSS Supervisor DK group | WLM     | Alerted Subjects by Watchlist |                                                                           | Subject ID,Subject Name,Subject Type,Watchlist                                                                                  | Count of Subject ID                                                         | Subject ID,Subject Name,Subject Type,Watchlist                                                                             |
#      | L3 TSS Supervisor DK group | WLM     | Cases                         | Open WLM Cases,Previous 12 months closed cases,WLM Cases,WLM Closed Cases | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Orgunit,Sub Type,Time | Count of Cases                                                              | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Orgunit,Sub Type |
#      | L3 TSS Supervisor DK group | WLM     | Alerted Subjects by Watchlist |                                                                           | Subject ID,Subject Name,Subject Type,Watchlist                                                                                  | Count of Subject ID                                                         | Subject ID,Subject Name,Subject Type,Watchlist                                                                             |
#      | WLM Reporting GB group     | WLM     | Cases                         | Open WLM Cases,Previous 12 months closed cases,WLM Cases,WLM Closed Cases | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Orgunit,Sub Type,Time | Count of Cases                                                              | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Orgunit,Sub Type |
#      | WLM Reporting GB group     | WLM     | Alerted Subjects by Watchlist |                                                                           | Subject ID,Subject Name,Subject Type,Watchlist                                                                                  | Count of Subject ID                                                         | Subject ID,Subject Name,Subject Type,Watchlist                                                                             |
#      | WLM Reporting GB group     | WLM     | SSU CI Alerts                 |                                                                           | Check Name,Customer Orgunit Id,Event Date                                                                                       | Alert Identifier,Alert Key,Check Name,Customer Orgunit Id,Number Of Matches | Check Name                                                                                                                 |