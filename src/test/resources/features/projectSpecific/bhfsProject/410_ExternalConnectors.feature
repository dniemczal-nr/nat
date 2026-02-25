#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@410_ExternalConnectors
@screenshot

Feature: Project Specific - 410 - External Connectors

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Risk Output - 410 - External Connectors
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Connectivity->External Connectors"
    When I click element by text: "<externalConnector>"
    And I assert that request body contains: "<requestBody>" text on External Connectors Page

    Examples:
      | user  | externalConnector                    | requestBody             |
      | admin | BHFS_CDD_RiskOutputEndpoint          | CDD_RiskOutput          |
#      | admin | BHFS_AdjudicationEndpoint            | Adjudication            |
#      | admin | BHFS_BlockUnblockEndpoint            | BlockUnblock            |
      | admin | BHFS_AlertGenerationOutboundEndpoint | AlertGenerationOutbound |
#      | admin | BHFS_KYB_OutboundEndpoint            | KYB_Outbound            |
      | admin | BHFS_CDD_OutboundEndpoint            | CDD_Outbound            |
      | admin | BHFS_AlertHandlingOutboundEndpoint   | AlertHandlingOutbound   |
      | admin | BHFS_CAAPI_OutboundEndpoint          | CAAPI_Outbound          |
      | admin | BHFS_AlertAssignOutboundEndpoint     | AlertAssignOutbound     |
      | admin | BHFS_EDD_OutboundEndpoint            | EDD_Outbound            |
#      | admin | BHFS_SFW_OutboundEndpoint            | SFW_Outbound            |