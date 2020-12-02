package com.netreveal.pages.historicalAlertPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class HistoricalAmlAlertEntitiesPage extends CommonNetRevealPage<HistoricalAmlAlertEntitiesPage> {

    @FindBy(xpath = "//table[contains(@id,'Alerts')]")
    private WebElement alertsTable;

    public static HistoricalAmlAlertEntitiesPage initHistoricalAmlAlertEntitiesPage() {
        return new HistoricalAmlAlertEntitiesPage().get();
    }

    public void openTab(String tabName) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//a[contains(text(),'" + tabName + "')]"));
    }

    public List<String> getColumnNamesFromAlertsTable() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(alertsTable);
        return alertsTable.findElements(By.xpath(".//tr/th/div")).stream().map(WebElement::getText)
                .collect(Collectors.toList());
    }
}