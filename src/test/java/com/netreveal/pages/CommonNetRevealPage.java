package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.text.SimpleDateFormat;
import java.util.Date;

public class CommonNetRevealPage<T extends CommonNetRevealPage<T>> extends BasePage<T> {

    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    public Utils utils = new Utils();
    public Waits waits = new Waits();

    @FindBy(xpath = "//a[@id=\"back\"]")
    private WebElement backButton;

    @FindBy(xpath = "//div[@class=\"warning\"]")
    private WebElement warning;

    @FindBy(xpath = "//h1[contains(@id, \"content\")]")
    private WebElement header;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(xpath = "//button[@title=\"Search\"]")
    private WebElement ftsSearchButton;

    @FindBy(name = "FTS_SEARCH_TEXT")
    private WebElement ftsSearchTextBox;

    @FindBy(xpath = "//div[contains(@class,\"error\")]")
    private WebElement error;

    @FindBy(xpath = "//div[contains(@class,\"success\")]")
    private WebElement success;

    @FindBy(xpath = "//div[contains(@class,\"processing\")]")
    private WebElement processing;

    @FindBy(xpath = "//a[contains(@title,\"Refresh\")]")
    private WebElement refreshButton;

    @FindBy(xpath = "//div[contains(text(), 'Workflow')]")
    private WebElement statusOfWorkflowAction;

    public static CommonNetRevealPage initCommonNetRevealPage() {
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    public WebElement getBackButton() {
        return backButton;
    }

    public WebElement getHeader() {
        return header;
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

    public WebElement getError() {
        return error;
    }

    public String getErrorText() {
        waits.waitForElementVisibility(error);
        return error.getText();
    }

    public WebElement getSuccess() {
        return success;
    }

    public String getSuccessText() {
        waits.waitForElementVisibility(success);
        return success.getText();
    }

    public WebElement getProcessing() {
        return processing;
    }

    public WebElement getWarning() {
        return warning;
    }

    public void refreshPage() {
        waits.waitForElementToBeClickableAndClick(refreshButton);
    }

    public boolean isWarningOrErrorMsgDisplayed() {
        return utils.isElementPresent(warning) || utils.isElementPresent(error);
    }

    public void searchUsingFreeTextSearch(String name) {
        getFtsSearchButton().click();
        getFtsSearchTextBox().clear();
        getFtsSearchTextBox().sendKeys(name);
        getFtsSearchButton().click();
    }

    public boolean isButtonVisible(String label) {
        return utils.isElementPresent(By.xpath(String.format("//span[text()='%s']", label)));
    }

    public boolean isLabelVisible(String label) {
        return utils.isElementPresent(By.xpath(String.format("//label[text()='%1$s'] | //span[text()='%1$s']", label)));
    }

    public boolean isLinkVisible(String linkText) {
        return utils.isElementPresent(By.partialLinkText(linkText));
    }

    public void clickBackButton() {
        waits.waitForElementToBeClickableAndClick(By.xpath("//img[contains(@src, \"back.png\")]"));
    }

    public String getPageFooter() {
        return getFooter().getText();
    }

    public String getStatusOfWorkflowAction() {
        utils.isElementPresent(statusOfWorkflowAction);
        return statusOfWorkflowAction.getAttribute("class");
    }

    public void goToThePreviousPage() {
        waits.waitForElementToBeClickableAndClick(backButton);
    }

    public void clickToolbarButton(String button) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//a[contains(@id, 'Toolbar')]"
                + "/span[contains(text(), '" + button + "')]"));
    }

    public void clickButton(String button) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//span[text() = '" + button + "']"));
    }

    public boolean isToolbarButtonPresent(String buttonName) {
        By xpath = By.xpath("(//div[contains(concat(' ',normalize-space(@class),' '),'cfgButtonRow')])[1]"
                + "/a/span[contains(text(), '" + buttonName + "')]");
        return utils.isElementPresent(xpath);
    }

    public void waitUntilNewMinuteStarts() throws InterruptedException {
        SimpleDateFormat formatter = new SimpleDateFormat("ss");
        Date date = new Date();
        int seconds = Integer.parseInt(formatter.format(date));
        System.out.println("\n");
        System.out.println("\n");
        System.out.println("\n");
        System.out.println("\n");
        System.out.println("Here are actual seconds:");
        System.out.println(seconds);
        System.out.println("\n");
        System.out.println("\n");
        System.out.println("\n");
        System.out.println("\n");
        int timeTillNewMinuteAndOneSecond = 61 - seconds;
        String timeToWait = Integer.toString(timeTillNewMinuteAndOneSecond);
        Thread.sleep(1000 * Integer.parseInt(timeToWait));
    }
}