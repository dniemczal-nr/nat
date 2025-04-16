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

    @FindBy(xpath = "//input[contains(@title,'Start Date From')]")
    private WebElement startFromDateInput;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')][1]/a")
    private WebElement firstMatchingAlertIdentifierSubject;

    @FindBy(xpath = "//td[contains(@class,'NO_OF_ALERTS')][1]/a")
    private WebElement firstMatchingAlertIdentifierSwift;

    public void openFirstAvailableBatch() {
        waits.waitForElementToBeClickable(firstAvailableBatch);
        firstAvailableBatch.click();
    }

    public boolean allBatchAlertsTabHasAtLeastOneRecord(String datasource) {
        waits.waitForElementVisibility(getHeader());
        if (datasource.equalsIgnoreCase("subject")) {
            return utils.isElementPresent(firstMatchingAlertIdentifierSubject);
        } else if (datasource.equalsIgnoreCase("swift")) {
            return utils.isElementPresent(firstMatchingAlertIdentifierSwift);
        } else {
            logger.info("Different datasource used");
            return false;
        }
    }

    public void setTodaysDateInStartFromDateInput() {
        waits.waitForElementToBeClickable(startFromDateInput);
        startFromDateInput.click();
        startFromDateInput.clear();
        startFromDateInput.sendKeys(utils.getCurrentDateFormatted("dd/MM/YYYY"));
    }
}
