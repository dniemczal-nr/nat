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

    public boolean isRequestBodyContainsText(String expectedText) {
        waits.waitForElementToBeClickableAndClick(requestLabel);
        waits.waitForElementVisibility(requestBody);

        switch (expectedText) {
            case "CDD_RiskOutput":
                String expectedRequestBody = "{\n"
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
                return requestBody.getText().contains(expectedRequestBody);

            default:
                return false;
        }
    }
}
