package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Iterator;
import java.util.List;

public class CommonNetRevealPage<T extends CommonNetRevealPage<T>> extends BasePage<T> {
    public static CommonNetRevealPage initCommonNetRevealPage() {
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    private static final String sHeaderId = "main-content";
    private static final String sHeaderPath = "//h1";
    private static final String sAlternativeHeaderId = "content";

    @FindBy(id = sHeaderId)
    private WebElement header;

    @FindBy(id = sAlternativeHeaderId)
    private WebElement alternativeHeader;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(xpath = "//div[@class='pi-button-body']")
    private WebElement ftsSearchButton;

    @FindBy(xpath = "//input[@class='nw-search-box-input pi-text-box']")
    private WebElement ftsSearchTextBox;

    @FindBy(id = "back")
    private WebElement backButton;

    @FindBy(xpath = "//a[contains(@title,'Refresh')]")
    private WebElement refreshButton;

    @FindBy(xpath = "//span[contains(text(),'Cancel')]")
    private WebElement cancelButton;

    @FindBy(xpath = "(//div[contains(@class,'error') or contains(@class,'warning')])")
    private WebElement errorOrWarningMessage;

    @FindBy(xpath = "//div[contains(@class,'ab-notification')]")
    private WebElement notificationMessage;

    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "//td[contains(text(),'No records found')]")
    private WebElement noRecordsFoundLabel;

    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    public Utils utils = new Utils();
    public Waits waits = new Waits();

    public String getsHeaderPath() {
        return sHeaderPath;
    }

    public String getsHeaderId() {
        return sHeaderId;
    }

    public String getsAlternativeHeaderId() {
        return sAlternativeHeaderId;
    }

    public WebElement getHeader() {
        if (utils.isElementPresent(header)) {
            return header;
        } else if (utils.isElementPresent(alternativeHeader)) {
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

    public String getPageFooter() {
        return getFooter().getText();
    }

    public String getPageHeader() {
        return getHeader().getText();
    }

    public void clickBackButton() {
        waits.waitForElementToBeClickableAndClick(backButton);
    }

    public WebElement getBackButton() {
        return backButton;
    }

    public void clickRefreshButton() {
        waits.waitForElementToBeClickableAndClick(refreshButton);
    }

    public void clickCancelButton() {
        waits.waitForElementToBeClickableAndClick(cancelButton);
    }

    public void expandAllCollapsedElementsOnPageWithIterator() {
        String xpath = "//a[contains(@class,'collapsed')]";
        List<WebElement> elements = driver.findElements(By.xpath(xpath));
        Iterator itr = elements.iterator();
        waits.waitForElementToBeClickable(elements.get(0));
        itr.next();
        for (WebElement element : elements) {
            waits.waitForElementToBeClickableAndClick(element);
            if (itr.hasNext()) {
                waits.waitForElementVisibility((WebElement) itr.next());
            }
        }
    }

    public void expandAllCollapsedElementsOnPage() {
        waits.waitForElementVisibility(By.xpath("//table[contains(@class, 'mainScreenTable')]"));
        By xpath = By.xpath("//a[contains(@class,'collapsed')]");
        List<WebElement> elements = driver.findElements(xpath);
        for (WebElement element : elements) {
            try {
                Thread.sleep(500);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
            waits.waitForElementToBeClickableAndClick(element);
        }
    }

    public boolean isErrorOrWarningMessagePresent() {
        return utils.isElementPresent(errorOrWarningMessage);
    }

    public boolean isNoRowsFoundLabelPresent() {
        return utils.isElementPresent(noRowsFoundLabel);
    }

    public boolean isNoRecordsFoundLabelPresent() {
        return utils.isElementPresent(noRecordsFoundLabel);
    }

    public String getNotificationMessage() {
        return notificationMessage.getText();
    }
}