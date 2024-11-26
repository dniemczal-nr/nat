package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AllScreeningBatchesPage extends CommonNetRevealPage<AllScreeningBatchesPage> {

    public static AllScreeningBatchesPage initAllScreeningBatchesPage() {
        return new AllScreeningBatchesPage().get();
    }

    @FindBy(xpath = "(//td[contains(@class, 'BATCH_NAME')]//a)[1]")
    private WebElement firstAvailableBatch;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')][1]/a")
    private WebElement firstMatchingAlertIdentifier;

    public void openFirstAvailableBatch() {
        waits.waitForElementToBeClickable(firstAvailableBatch);
        firstAvailableBatch.click();
    }

    public boolean allBatchAlertsTabHasAtLeastOneRecord() {
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(firstMatchingAlertIdentifier);
    }
}
