package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.time.LocalDateTime;
import java.util.concurrent.TimeUnit;

public class CommonNetRevealPage<T extends CommonNetRevealPage<T>> extends BasePage<T> {

    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    public Utils utils = new Utils();
    public Waits waits = new Waits();

    @FindBy(xpath = "//a[@id=\"back\"]")
    private WebElement backButton;

    @FindBy(xpath = "//span[contains(text(),'Save')]")
    private WebElement saveButton;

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

    @FindBy(xpath = "//button[contains(@id, 'dd-trigger')]")
    private WebElement mainMenu;

    @FindBy(xpath = "//a[contains(@id, 'menu-item.group_work.path')]")
    private WebElement groupWorkLink;

    @FindBy(xpath = "//a[contains(@id, 'menu-item.all_alerts.path')]")
    private WebElement allAlertLink;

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
        waits.waitForElementVisibility(warning);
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
        return utils.isElementPresent(By.linkText(linkText));
    }

    public void clickBackButton() {
        waits.waitForElementToBeClickableAndClick(By.xpath("//img[contains(@src, \"back.png\")]"));
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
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

    public boolean isToolbarButtonWithLabelPresent(String buttonLabel) {
        By xpath = By.xpath("(//div[contains(concat(' ',normalize-space(@class),' '),'cfgButtonRow')])"
                + "/span//a[@title = '" + buttonLabel + "']");
        return utils.isElementPresent(xpath);
    }

    public void waitUntilNewMinuteStarts() throws InterruptedException {
        int timeToWait = 63 - LocalDateTime.now().getSecond();
        System.out.println("Waiting here for " + timeToWait + " seconds before page will be refreshed.");
        Thread.sleep(TimeUnit.SECONDS.toMillis(timeToWait));
    }

    public void waitProcessingToFinish() {
        try {
            waits.waitForElementVisibility(processing, 15);
            waits.waitForElementInvisibility(processing);
        } catch (Exception ignored) {
        }
    }

    public boolean isButtonWithTitlePresent(String title) {
        By xpath = By.xpath("//a[@title = '" + title + "']/span");
        return utils.isElementPresent(xpath);
    }

    public boolean isOptionFromMainActionButtonDropdownClickable(String option) {
        WebElement webElement = driver.findElement(By.xpath("(//img[@alt = 'MainActionButton'])[1]/ancestor::span"
                + "[contains(@class, 'iconButtonDropdown')]//span[text() = '" + option + "']/parent::a"));
        return webElement.getAttribute("onclick") != null
                && !webElement.getAttribute("class").contains("disabled");
    }

    public void goToAllAlertsPage() {
        waits.waitForElementToBeClickableAndClick(mainMenu);
        waits.waitForElementToBeClickableAndClick(groupWorkLink);
        waits.waitForElementVisibility(allAlertLink);
        waits.waitForElementToBeClickableAndClick(allAlertLink);
    }
}