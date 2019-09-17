package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CommonNetRevealPage<T extends CommonNetRevealPage<T>> extends BasePage<T> {
    private static final String sHeaderId = "main-content";
    private static final String sAlternativeHeaderId = "content";

    @FindBy(id = sHeaderId)
    private WebElement header;

    @FindBy(id = sAlternativeHeaderId)
    private WebElement alternativeHeader;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(xpath = "//button[@title=\"Search\"]")
    private WebElement ftsSearchButton;

    @FindBy(name = "FTS_SEARCH_TEXT")
    private WebElement ftsSearchTextBox;

    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    public Utils utils = new Utils();

    public Waits waits = new Waits();

    public static CommonNetRevealPage initCommonNetRevealPage() {
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    public String getsHeaderId() {
        return sHeaderId;
    }

    public String getsAlternativeHeaderId() {
        return sAlternativeHeaderId;
    }

    public WebElement getHeader() {
        if (utils.isElementPresent(By.id(sHeaderId))) {
            return header;
        } else if (utils.isElementPresent(By.id(sAlternativeHeaderId))) {
            return alternativeHeader;
        } else {
            return null;
        }
    }

    public WebElement getFooter() {
        return footer;
    }

    private WebElement getFtsSearchButton() {
        return ftsSearchButton;
    }

    private WebElement getFtsSearchTextBox() {
        waits.waitForElementToBeClickable(ftsSearchTextBox);
        return ftsSearchTextBox;
    }

    public void searchUsingFreeTextSearch(String name) {
        getFtsSearchButton().click();
        getFtsSearchTextBox().clear();
        getFtsSearchTextBox().sendKeys(name);
        getFtsSearchButton().click();
    }

    public void sortByColumnInOrder(String columnLabel, String order) {
        String columnLabelXpath = ".//div[@class='DataTables_sort_wrapper'][text()='";
        waits.waitForElementVisibility(By.xpath(".//div[@class='DataTables_sort_wrapper'][text()='"
                + columnLabel + "']"));
        String currentSortOrder = driver.findElement(By.xpath(columnLabelXpath + columnLabel
                + "']/..")).getAttribute("aria-sort");
        order = order.toLowerCase();
        if (currentSortOrder == null) {
            if (order.contains("asc")) {
                driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
            } else {
                driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
                driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
            }
        } else if (currentSortOrder.contains("ascending") && order.contains("desc")) {
            driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
        } else if (currentSortOrder.contains("descending") && order.contains("asc")) {
            driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
        }
    }
}