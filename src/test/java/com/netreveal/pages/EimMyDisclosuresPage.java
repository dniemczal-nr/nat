package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

public class EimMyDisclosuresPage extends CommonNetRevealPage<EimMyDisclosuresPage> {
    public static EimMyDisclosuresPage initEimMyDisclosuresPage() {
        return new EimMyDisclosuresPage().get();
    }

    @FindBy(xpath = "//tr[contains(@id, 'HeaderRow')]")
    private WebElement tableHeaderRow;

    public List<String> getListOfToolbarButtons() {
        By buttons = By.xpath("//div[@id = 'topButtons-NORDEIM_MyPendingDisclosures']/a/span");
        List<WebElement> list = driver.findElements(buttons);
        List<String> buttonsList = new ArrayList<>();
        list.forEach(webElement -> buttonsList.add(webElement.getText()));
        return buttonsList;
    }

    public List<String> getListOfToolbarButtonsLabels() {
        By labels = By.xpath("//div[@id = 'topButtons-NORDEIM_MyPendingDisclosures']/a/span/img");
        List<WebElement> list = driver.findElements(labels);
        List<String> labelsList = new ArrayList<>();
        list.forEach(webElement -> labelsList.add(webElement.getAttribute("alt")));
        return labelsList;
    }

    public void goToTab(String tabName) {
        By xpath = By.xpath("//a[text() = '" + tabName + "']");
        waits.waitForElementToBeClickableAndClick(driver.findElement(xpath));
    }

    public List<String> getListOfTableColumns() {
        waits.waitForElementVisibility(tableHeaderRow);
        By columns = By.xpath("//table[contains(@id, 'Disclosures')]//th/a/img[not(contains(@alt,  'Edit'))]/parent::a"
                + " | //table[contains(@id, 'Disclosures')]//th/a[not(img)]");
        List<WebElement> list = driver.findElements(columns);
        List<String> columnsList = new ArrayList<>();
        list.forEach(webElement -> columnsList.add(webElement.getText()));
        return columnsList;
    }
}
