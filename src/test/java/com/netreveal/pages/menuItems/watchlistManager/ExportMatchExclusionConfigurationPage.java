package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ExportMatchExclusionConfigurationPage extends CommonNetRevealPage<ExportMatchExclusionConfigurationPage> {
    public static ExportMatchExclusionConfigurationPage initExportMatchExclusionConfigurationPage() {
        return new ExportMatchExclusionConfigurationPage().get();
    }

    @FindBy(xpath = "//span[text()='Export']")
    private WebElement exportButton;

    @FindBy(xpath = "//table[contains(@id, 'selectRulesets') and contains(@id, 'interactiveListTable')]")
    private WebElement listOfRulesToExport;

    public void selectRulesToExport(int numberOfRulesToExport) {
        waits.waitForElementVisibility(listOfRulesToExport);
        for (int i = 1; i <= numberOfRulesToExport; i++) {
            waits.waitForElementToBeClickableAndClick(listOfRulesToExport.findElement(By
                    .xpath(".//tr[" + i + "]//td[1]/input")));
        }
    }

    public void exportConfiguration() {
        waits.waitForElementToBeClickableAndClick(exportButton);
        waits.waitForElementVisibility(By.xpath(
                "//b[text()='Wlm MatchExclusion Configuration exported successfully']"));
    }
}