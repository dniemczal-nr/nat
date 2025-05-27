package com.netreveal.pages.menuItems.administration.connectivity;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ExternalConnectorsPage extends CommonNetRevealPage<ExternalConnectorsPage> {
    public static ExternalConnectorsPage initExternalConnectorsPage() {
        return new ExternalConnectorsPage().get();
    }

    @FindBy(xpath = "//a[contains(text(), 'request')]")
    private WebElement requestLabel;

    @FindBy(xpath = "//textarea[contains(@id, requestBody)]")
    private WebElement requestBody;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextResultPage;

    public boolean isRequestBodyContainsText(String expectedText) {
        if (!utils.isElementPresent(requestLabel)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
        waits.waitForElementToBeClickableAndClick(requestLabel);
        waits.waitForElementVisibility(requestBody);

        String expectedRequestBody = getExpectedRequestBody(expectedText);
        return expectedRequestBody != null && requestBody.getText().contains(expectedRequestBody);
    }

    private String getExpectedRequestBody(String expectedText) {
        switch (expectedText) {
            case "CDD_RiskOutput":
                return "{\n"
                        + "  \"type\": \"notification\",\n"
                        + "  \"data\": {\n"
                        + "    \"process\": \"RISK_UPDATE\",\n"
                        + "    \"subjectID\": \"[SubjectID]\",\n"
                        + "    \"riskLevel\": \"[RiskLevel]\",\n"
                        + "    \"riskScore\": \"[RiskScore]\",\n"
                        + "    \"lastScoredTimestamp\": \"[lastScoredTimestamp]\",\n"
                        + "    \"updatedTimestamp\": \"[UPDATED_TIMESTAMP]\"\n"
                        + "  }\n"
                        + "}";
            case "Adjudication":
                return "{\n" +
                        "    \"type\": \"alert\",\n" +
                        "    \"data\": {\n" +
                        "        \"process\": \"IDV_REVIEW\",\n" +
                        "        \"action\": \"[STATUS_NAME]\",\n" +
                        "        \"reason\": \"[REASON_NAME]\",\n" +
                        "\t\t\"reasonCode\": \"[REASON_CODE]\",\n" +
                        "\t\t\"ResubmitReasonIDV\": [ID_VER_RESUB_REASON],\n" +
                        "        \"ResubmitReasonPOA\": [ADD_VER_RESUB_REASON],\n" +
                        "        \"ResubmitReasonBA\": [BANK_ACC_VER_RESUB_REASON],\n" +
                        "        \"alertID\": \"[ALERT_IDENTIFIER]\",\n" +
                        "        \"subjectID\":\"[CUSTOMER_SOURCE_REF_ID]\" \n" +
                        "    }\n" +
                        "}";
            case "BlockUnblock":
                return "{\n" +
                        "  \"type\": \"notification\",\n" +
                        "   \"data\":\n" +
                        "    {  \n" +
                        "        \"process\": \"EDD_REVIEW\",\n" +
                        "        \"action\": \"[ACTION_NAME]\",\n" +
                        "        \"reason\": \"[REASON_NAME]\",\n" +
                        "\t\t\"reasonCode\": \"[REASON_CODE]\",\n" +
                        "        \"comments\": \"[COMMENT]\",\n" +
                        "        \"alertID\": \"[ALERT_ID]\",\n" +
                        "        \"subjectID\":\"[SUBJECT_ID]\" \n" +
                        "    }\n" +
                        "}";
            case "AlertGenerationOutbound":
                return "{\n" +
                        "  \"type\": \"alert\",\n" +
                        "  \"requestId\": \"[RequestID]\",\n" +
                        "  \"timestamp\": \"[BEGIN_TIMESTAMP_EPOCH]\",\n" +
                        "  \"data\": {\n" +
                        "    \"process\": \"[process]\",\n" +
                        "    \"action\": \"NEW_ALERT\",\n" +
                        "    \"riskLevel\": \"[riskLevel]\",\n" +
                        "    \"riskScore\": \"[riskScore]\",\n" +
                        "    \"alertID\": \"[alertID]\",\n" +
                        "    \"alertCreationTs\": \"[alertTs]\",\n" +
                        "    \"subjectID\": \"[subjectID]\"\n" +
                        "  }\n" +
                        "}";
            case "KYB_Outbound":
                return "{\n" +
                        "  \"type\": \"alert\",\n" +
                        "  \"requestId\": \"[REQUEST_ID]\",\n" +
                        "  \"timestamp\": \"[BEGIN_TIMESTAMP_EPOCH]\",\n" +
                        "  \"data\": {\n" +
                        "    \"process\": \"CDD_KYB\",\n" +
                        "    \"action\": \"[ACTION_NAME]\",\n" +
                        "    \"reason\": \"[REASON_NAME]\",\n" +
                        "    \"alertID\": \"[ALERT_IDENTIFIER]\",\n" +
                        "    \"reasonCode\": [REASONCODE],\n" +
                        "    \"ResubmitReasonKYB\": [KYB_RESUB_REASON],\n" +
                        "    \"subjectID\": \"[CUSTOMER_SOURCE_REF_ID]\"\n" +
                        "  }\n" +
                        "}";
            case "CDD_Outbound":
                return "{\n" +
                        "    \"type\": \"alert\",\n" +
                        "    \"requestId\" : \"[REQUEST_ID]\",\n" +
                        "    \"timestamp\": \"[BEGIN_TIMESTAMP_EPOCH]\",\n" +
                        "    \"data\": {\n" +
                        "        \"process\": \"[PROCESS_NAME]\",\n" +
                        "        \"action\": \"[ACTION_NAME]\",\n" +
                        "        \"reasonCode\": \"[REASON_CODE]\",\n" +
                        "        \"reason\": \"[REASON_NAME]\",\n" +
                        "        \"riskLevel\" : \"[RISK_LEVEL]\",\n" +
                        "        \"riskScore\": \"[RISK_SCORE]\",\n" +
                        "        \"alertID\": \"[ALERT_IDENTIFIER]\",\n" +
                        "        \"subjectID\": \"[CUSTOMER_SOURCE_REF_ID]\"\n" +
                        "    }\n" +
                        "  }";
            case "AlertHandlingOutbound":
                return "{\n" +
                        "  \"type\": \"alert\",\n" +
                        "  \"requestId\": \"[RequestID]\",\n" +
                        "  \"timestamp\": \"[BEGIN_TIMESTAMP]\",\n" +
                        "  \"data\": {\n" +
                        "    \"process\": \"[process]\",\n" +
                        "    \"action\": \"[action]\",\n" +
                        "    \"actionTs\": \"[actionTs]\",\n" +
                        "    \"reason\": \"[reason]\",\n" +
                        "    \"alertID\": \"[alertID]\",\n" +
                        "    \"reasonCode\": \"[reasonCode]\",\n" +
                        "    \"subjectID\": \"[subjectID]\",\n" +
                        "    \"userID\": \"[userID]\"\n" +
                        "  }\n" +
                        "}";
            case "CAAPI_Outbound":
                return "{\n" +
                        "  \"type\": \"notification\",\n" +
                        "  \"data\": {\n" +
                        "    \"process\": \"RISK_UPDATE\",\n" +
                        "    \"subjectID\": \"[SubjectID]\",\n" +
                        "    \"riskLevel\": \"[RiskLevel]\",\n" +
                        "    \"riskScore\": \"[RiskScore]\",\n" +
                        "    \"lastScoredTimestamp\": \"[lastScoredTimestamp]\",\n" +
                        "    \"updatedTimestamp\": \"[UPDATED_TIMESTAMP]\",\n" +
                        "    \"correlationID\": \"[CorrelationID]\"\n" +
                        "  }\n" +
                        "}";
            case "AlertAssignOutbound":
                return "{\n" +
                        "  \"type\": \"alert\",\n" +
                        "  \"requestId\": \"[RequestID]\",\n" +
                        "  \"timestamp\": \"[BEGIN_TIMESTAMP_EPOCH]\",\n" +
                        "  \"data\": {\n" +
                        "    \"process\": \"[process]\",\n" +
                        "    \"action\": \"[action]\",\n" +
                        "    \"actionTs\": \"[actionTs]\",\n" +
                        "    \"reason\": \"[reason]\",\n" +
                        "    \"alertID\": \"[alertID]\",\n" +
                        "    \"reasonCode\": \"[reasonCode]\",\n" +
                        "    \"subjectID\": \"[subjectID]\",\n" +
                        "    \"userID\": \"[userID]\"\n" +
                        "  }\n" +
                        "}";
            case "EDD_Outbound":
                return "[EDD_OUTBOUND_REQUEST]";
            case "SFW_Outbound":
                return "{\n" +
                        "  \"type\": \"alert\",\n" +
                        "  \"requestId\": \"[REQUEST_ID]\",\n" +
                        "  \"timestamp\": \"[BEGIN_TIMESTAMP_EPOCH]\",\n" +
                        "  \"data\": {\n" +
                        "    \"process\": \"CDD_SFW\",\n" +
                        "    \"action\": \"[ACTION_NAME]\",\n" +
                        "    \"reason\": \"[REASON_NAME]\",\n" +
                        "    \"reasonCode\": [REASONCODE],\n" +
                        "    \"resubmitReasonSOW\": [SOW_RESUBMITTAL_CODE],\n" +
                        "    \"resubmitReasonSOF\": [SOF_RESUBMITTAL_CODE],\n" +
                        "    \"alertID\": \"[ALERT_IDENTIFIER]\",\n" +
                        "    \"subjectID\": \"[CUSTOMER_SOURCE_REF_ID]\"\n" +
                        "  }\n" +
                        "}";
            default:
                return null;
        }
    }
}
