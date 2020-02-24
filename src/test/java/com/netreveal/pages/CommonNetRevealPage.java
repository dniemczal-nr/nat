package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.*;
import com.util.ExceptionHelper;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CommonNetRevealPage<T extends CommonNetRevealPage<T>> extends BasePage<T> {
    public static CommonNetRevealPage initCommonNetRevealPage() {
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    private static final String sHeaderId = "main-content";
    private static final String sAlternativeHeaderId = "content";

    @FindBy(id = sHeaderId)
    private WebElement header;

    @FindBy(id = sAlternativeHeaderId)
    private WebElement alternativeHeader;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(xpath = "//div[@class=\"pi-button-body\"]")
    private WebElement ftsSearchButton;

    @FindBy(xpath = "//input[@class=\"nw-search-box-input pi-text-box\"]")
    private WebElement ftsSearchTextBox;

    @FindBy(xpath = "//div[@class=\'success\']")
    private WebElement successPrompt;

    public CommonDataContainer commonDataContainer = CommonDataContainer.getInstance();
    public Utils utils = new Utils();
    public Waits waits = new Waits();
    public DateFromServer dateFromServer = new DateFromServer();
    public MapFunction mapFunction = new MapFunction();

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

    protected void selectElementByVisibleText(WebElement elementDropdown, String value) {
        waits.waitForElementVisibility(elementDropdown);
        new Select(elementDropdown).selectByVisibleText(value);
    }


    protected boolean checkIsPromptVisibleByWebElementAndMessage(WebElement element, String text) {
        waits.waitForElementVisibility(element);
        return isElementPresentHasText(element,text);
    }

    public boolean isElementPresentHasText(WebElement element, String textValue) {
        return element.getText().contains(textValue);
    }

    public boolean checkIsSuccessPromptVisible() {
        try {
            waits.waitForElementVisibility(header);
            isElementPresentHasText(successPrompt,"CFG-20009");
            return true;
        } catch (NoSuchElementException ex) {
            ExceptionHelper.noSuccessPromptExc(getHeader().getText());
            return false;
        }
    }

    public WebElement returnButtonByName(String buttonName) {
        return driver.findElement(By.xpath("//a[descendant::*[text()[normalize-space()=\'"
                + buttonNameFactory(buttonName) + "\']]]"));
    }

    public WebElement returnButtonByNamePart(String buttonName) {
        return driver.findElement(By.xpath("//a[descendant::*[contains(text(),\'"
                + buttonName + "\')]]"));
    }

    public WebElement returnButtonByLinkName(String name) {
        return driver.findElement((By.partialLinkText(name)));
    }


    private String buttonNameFactory(String buttonName) {
        String secondPart = buttonName.substring(1).toLowerCase();
        String firstPart = buttonName.substring(0,1).toUpperCase();
        return firstPart + secondPart;
    }

    public void addDefaultComment(WebElement element) {
        waits.waitForElementVisibility(element);
        String time = "Automatic Test " + dateFromServer.getTime();
        waits.waitForTime();
        element.clear();
        element.sendKeys(time);
    }

    public void selectElementFromDropdownByOption(String value) {
        try {
            String path = "//select/option/text()[normalize-space()=\'" + value + "\']/parent::option/parent::select";
            WebElement element = driver.findElement(By.xpath(path));
            new Select(element).selectByVisibleText(value);
            element.click();
        } catch (NoSuchElementException ex) {
            ExceptionHelper.elementNotFoundInDropdown(value);
        }
    }

    public void addCustomComment(WebElement element,String comment) {
        waits.waitForElementVisibility(element);
        String time = "" + dateFromServer.getTime();
        waits.waitForTime();
        element.sendKeys(comment + time);
    }

    protected void enterValueToFieldOnPage(String value, WebElement element) {
        waits.waitForElementVisibility(element);
        element.clear();
        element.sendKeys(value);
    }

    protected boolean doesElementHaveDropdown(WebElement element) {
        try {
            element.findElement(By.xpath(".//option"));
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void clickClear() {
        WebElement clearButton = returnButtonByName("Clear");
        if (utils.isElementPresent(clearButton)) {
            clearButton.click();
        }
    }

    public void clickCancel() {
        WebElement cancelButton = returnButtonByName("Cancel");
        if (utils.isElementPresent(cancelButton)) {
            cancelButton.click();
        }
    }
}