package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(id = "EIM_CaseEntitiesRelatedAlertstab")
    private WebElement relatedAlertsTab;

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    public void selectTheFirstRelatedAlert() {
        waits.waitForElementToBeClickableAndClick(relatedAlertsTab);
        waits.waitForElementVisibility(
                By.xpath("//table[@id=\"EIM_CaseEntitiesRelatedAlerts_interactiveListTable\"]/tbody"));
        List<WebElement> relatedAlerts = driver.findElements(
                By.xpath("//table[@id=\"EIM_CaseEntitiesRelatedAlerts_interactiveListTable\"]/tbody"
                        + "//td[contains(@class,'ALERT_IDENTIFIER')]/a"));
        if (relatedAlerts.isEmpty()) {
            //throw exception
        }
        waits.waitForElementToBeClickableAndClick(relatedAlerts.get(0));
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
