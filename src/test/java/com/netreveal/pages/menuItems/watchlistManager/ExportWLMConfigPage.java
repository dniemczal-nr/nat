package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ExportWlmConfigPage extends CommonNetRevealPage<ExportWlmConfigPage> {
    public static ExportWlmConfigPage initExportWlmConfigPage() {
        return new ExportWlmConfigPage().get();
    }

    @FindBy(xpath = "//input[@type='checkbox']")
    private WebElement exportAllConfigurationsCheckbox;

    @FindBy(xpath = "//table[contains(@id, 'ExportWLMConfig') and contains(@id, 'listTable')]")
    private WebElement listOfElementsToExport;

    @FindBy(xpath = "//span[text()='Next']")
    private WebElement nextButton;

    @FindBy(xpath = "//span[text()='Export']")
    private WebElement exportButton;

    public void clickNextButton() {
        waits.waitForElementToBeClickableAndClick(nextButton);
    }

    public void checkExportAllConfigurations() {
        waits.waitForElementToBeClickableAndClick(exportAllConfigurationsCheckbox);
    }

    public void selectDataSourcesFromTheListAndClickExportButton(int numberOfDataSourcesToExport) {
        waits.waitForElementVisibility(listOfElementsToExport);
        for (int i = 2; i <= numberOfDataSourcesToExport + 1; i++) {
            waits.waitForElementToBeClickableAndClick(listOfElementsToExport.findElement(By
                    .xpath("//tr[" + i + "]//td[1]/input")));
        }
    }

    public void selectListDataFromTheList(int numberOfLists) {
        waits.waitForElementVisibility(listOfElementsToExport);
        for (int i = 2; i <= numberOfLists + 1; i++) {
            waits.waitForElementToBeClickableAndClick(listOfElementsToExport.findElement(By
                    .xpath("//tr[" + i + "]//td[1]/input")));
        }
    }

    public void exportConfiguration() {
        waits.waitForElementToBeClickableAndClick(exportButton);
        waits.waitForElementVisibility(By.xpath("//b[text()='Wlm Configuration exported successfully']"),120);
    }
}