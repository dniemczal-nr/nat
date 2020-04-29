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

import static com.google.common.truth.Truth.assertThat;

public class CommonNetRevealPage<T extends CommonNetRevealPage<T>> extends BasePage<T> {
    public static CommonNetRevealPage initCommonNetRevealPage() {
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    private static final String sHeaderPath = "//h1";
    private static final String sAlternativeHeaderId = "content";

    @FindBy(xpath = sHeaderPath)
    private WebElement header;

    @FindBy(id = sAlternativeHeaderId)
    private WebElement alternativeHeader;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(xpath = "//div[@class=\"pi-button-body\"]")
    private WebElement ftsSearchButton;

    @FindBy(xpath = "//input[@class=\"nw-search-box-input pi-text-box\"]")
    private WebElement ftsSearchTextBox;

    @FindBy(id = "back")
    private WebElement backButton;

    @FindBy(xpath = "//a[contains(@title, 'Refresh')]")
    private WebElement refreshButton;

    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    public Utils utils = new Utils();
    public Waits waits = new Waits();

    public String getsHeaderPath() {
        return sHeaderPath;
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

    public void checkPageFooterEquals(String title) {
        if (!title.equals("")) {
            assertThat(getFooter().getText().contains(title));
        } else if ((utils.isElementPresent(By.xpath(getsHeaderPath())))
                || (utils.isElementPresent(By.id(getsAlternativeHeaderId())))) {
            assertThat(getFooter().getText().contains(title));
        } else {
            assertThat((getFooter().getText().contains("NRK-HOM")));
        }
    }

    public void checkPageHeaderEquals(String title) {
        if (!title.equals("")) {
            assertThat(getHeader().getText().contains(title));
        } else if ((utils.isElementPresent(By.xpath(getsHeaderPath())))
                || (utils.isElementPresent(By.id(getsAlternativeHeaderId())))) {
            assertThat(getHeader().getText().contains(title));
        } else {
            assertThat((getFooter().getText().contains("NRK-HOM")));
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
}