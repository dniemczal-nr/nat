package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class OperationAlertDetailsPage extends CommonNetRevealPage<OperationAlertDetailsPage> {
    public static OperationAlertDetailsPage initOperationAlertDetailsPage() {
        return new OperationAlertDetailsPage().get();
    }

    @FindBy(id = "INS_OperationSummaryAlertstab")
    private WebElement alertsListSection;

    @FindBy(id = "INS_ViewOperationSummaryCasestab")
    private WebElement casesTab;

    public boolean checkIfPageContainsFields(List<String> listOfFields) {
        boolean result = false;
        for (String element : listOfFields) {
            result = utils.isElementPresent(By.xpath("//label[text() = '" + element + "']"));
            if (!result) {
                return false;
            }
        }
        return result;
    }

    public boolean isSectionAlertsListPresent() {
        return utils.isElementPresent(alertsListSection);
    }

    public void goToCasesTab() {
        waits.waitForElementToBeClickableAndClick(casesTab);
    }
}
