package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.*;
import com.netreveal.support.mapHelper.MapHelper;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Iterator;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class CommonNetRevealPage<T extends CommonNetRevealPage<T>> extends BasePage<T> {
    public static CommonNetRevealPage initCommonNetRevealPage() {
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    private static final String sHeaderId = "main-content";
    private static final String sAlternativeHeaderId = "content";
    private static final String sHeaderNavigationBarXpath = "//div[contains(@class,\'cs-heading-navigation\')]";

    @FindBy(id = sHeaderId)
    private WebElement header;

    @FindBy(id = sAlternativeHeaderId)
    private WebElement alternativeHeader;

    @FindBy(xpath = sHeaderNavigationBarXpath)
    private WebElement headerNavigationBar;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(xpath = "//div[@class=\"pi-button-body\"]")
    private WebElement ftsSearchButton;

    @FindBy(xpath = "//input[@class=\"nw-search-box-input pi-text-box\"]")
    private WebElement ftsSearchTextBox;

    @FindBy(xpath = "//div[contains(@class,\'success\')]")
    private WebElement successPrompt;

    @FindBy(id = "back")
    private WebElement backButton;

    @FindBy(xpath = "//a[contains(@title, 'Refresh')]")
    private WebElement refreshButton;

    @FindBy(xpath = "//div[contains(@class,\'warning\')]")
    public WebElement warning;

    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    public Utils utils = new Utils();
    public Waits waits = new Waits();
    public MapHelper mapHelper = new MapHelper();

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
        } else if (utils.isElementPresent(headerNavigationBar)) {
            return headerNavigationBar;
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

    public void checkPageFooterEquals(String title) {
        if (!title.equals("")) {
            assertThat(getFooter().getText().contains(title));
        } else if ((utils.isElementPresent(By.id(getsHeaderId())))
                || (utils.isElementPresent(By.id(getsAlternativeHeaderId())))) {
            assertThat(getHeader().getText().contains(title));
        } else {
            assertThat((getFooter().getText().contains("NRK-HOM")));
        }
    }

    public void checkPageHeaderEquals(String title) {
        if (!title.equals("")) {
            assertThat(getHeader().getText().contains(title));
        } else if ((utils.isElementPresent(By.id(getsHeaderId())))
                || (utils.isElementPresent(By.id(getsAlternativeHeaderId())))) {
            assertThat(getHeader().getText().contains(title));
        } else {
            assertThat((getFooter().getText().contains("NRK-HOM")));
        }
    }

    public boolean checkIsSuccessPromptVisible() {
        try {
            waits.waitForElementVisibility(getHeader());
            waits.waitForElementVisibility(successPrompt);
            PromptHandler.isElementPresentHasText(successPrompt, "CFG-20009");
            return true;
        } catch (NoSuchElementException ex) {
            ExceptionHelper.noSuccessPromptExc(getHeader().getText());
            return false;
        }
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

    public boolean checkIsPromptVisibleByWebElementAndMessage(WebElement element, String text) {
        try {
            waits.waitForElementVisibility(getHeader());
            waits.waitForElementVisibility(element);
            PromptHandler.isElementPresentHasText(element, text);
            return true;
        } catch (NoSuchElementException ex) {
            ExceptionHelper.noPromptExc(getHeader().getText());
            return false;
        }
    }

    public void expandAllCollapsedElementsOnPage() {
        String xpath = "//a[contains(@class,\'collapsed\')]";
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

    public boolean isNotLoginPage() {
        try {
            driver.findElement(By.xpath("//body[contains(@class,\'loginPage\')]"));
            return false;
        } catch (Exception e) {
            return true;
        }
    }

    public void clickOnButtonWithText(String title) {
        String xpath = "//a[contains(@role,'button')][contains(.,\'"
                + title + "\')]";
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath(xpath)));
    }
}