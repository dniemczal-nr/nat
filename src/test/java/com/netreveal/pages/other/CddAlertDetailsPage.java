package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CddAlertDetailsPage extends CommonNetRevealPage<CddAlertDetailsPage> {

    public static CddAlertDetailsPage initCddAlertDetailsPage() {
        return new CddAlertDetailsPage().get();
    }

    @FindBy(xpath = "//span[contains(text(), 'CDD Risk')]//strong//span[contains(text(), 'High') "
            + "or contains(text(), 'Medium') or contains(text(), 'Low')]")
    private WebElement cddRiskInScoresSection;

    public void checkIfScoreDashboardIsPresent() {
        waits.waitForElementVisibility(cddRiskInScoresSection);
    }
}
