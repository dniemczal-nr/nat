package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ExportConfigurationPage extends CommonNetRevealPage<ExportConfigurationPage> {
    public static ExportConfigurationPage initExportConfigurationPage() {
        return new ExportConfigurationPage().get();
    }

    @FindBy(xpath = "//table[contains(@id, 'base_configuration_export') and contains(@id, 'listTable')]")
    private WebElement listOfApplicationsToExport;

    @FindBy(xpath = "//span[text()='Export']")
    private WebElement exportButton;

    public void selectApplicationsFromTheList(int numberOfApplcations) {
        waits.waitForElementVisibility(listOfApplicationsToExport);
        for (int i = 3; i <= numberOfApplcations + 2; i++) {
            waits.waitForElementToBeClickableAndClick(listOfApplicationsToExport.findElement(By
                    .xpath("//tr[" + i + "]//td[1]/input")));
        }
    }

    public void exportConfiguration() {
        waits.waitForElementToBeClickableAndClick(exportButton);
        waits.waitForElementVisibility(By.xpath("//b[text()='Export Complete.']"));
    }
}