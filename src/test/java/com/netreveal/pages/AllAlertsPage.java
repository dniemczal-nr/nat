package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class AllAlertsPage extends BasePage<AllAlertsPage> {
    protected Waits waits = new Waits();

    @FindBy(xpath = "//*[@id=\"main-content\"]")
    private WebElement header;

    @FindBy(css = "body > div.footer")
    private WebElement footer;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable")
    private WebElement alertsSearchResultsTable;

    public void clickSearch() {
        searchButton.click();
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }
}
