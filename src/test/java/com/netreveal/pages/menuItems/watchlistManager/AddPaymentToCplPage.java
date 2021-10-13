package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SvnClient;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.util.Config.getSvnMessageDirectory;

public class AddPaymentToCplPage extends CommonNetRevealPage<AddPaymentToCplPage> {

    @FindBy(xpath = "//textarea[@name='MESSAGE_TEXT']")
    private WebElement messageBox;

    @FindBy(xpath = "//span[text()='Process']")
    private WebElement processButton;

    @FindBy(xpath = "//span[text()='Cancel']")
    private WebElement cancelButton;

    @FindBy(xpath = "//span[text()='Submit']")
    private WebElement submitButton;

    @FindBy(xpath = "//textArea[@name='CONTENT']")
    private WebElement inputDataBox;

    @FindBy(xpath = "//textArea[@name='CPL_COMMENT']")
    private WebElement commentBox;

    @FindBy(xpath = "//select[contains(@name,'DATA_SOURCE')]")
    private WebElement datasourceDropdown;

    @FindBy(xpath = "//input[contains(@value,'Request created successfully')]")
    private WebElement requestCreatedSuccessfullyLabel;

    public static AddPaymentToCplPage initAddPaymentToCplPage() {
        return new AddPaymentToCplPage().get();
    }

    public void clickButton(String button) {
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.linkText(button)));
    }

    public void addRequestMessageFromSvnFile(String filename) {
        waits.waitForElementToBeClickableAndClick(messageBox);
        SvnClient svnClient = new SvnClient();
        String message = svnClient.getMessageFromFileFromSvn(filename, getSvnMessageDirectory());
        messageBox.sendKeys(message);
        waits.waitForElementToBeClickableAndClick(processButton);
    }


    public void addRequestComment(String comment) {
        waits.waitForElementVisibility(commentBox);
        waits.waitForElementToBeClickableAndClick(commentBox);
        commentBox.sendKeys(comment);
    }

    public void selectDatasource(String datasource) {
        String dataSourcePath = "//select[contains(@name,'DATA_SOURCE')]/option[@value='" + datasource + "_CPL']";
        waits.waitForElementVisibility(datasourceDropdown);
        waits.waitForElementToBeClickableAndClick(datasourceDropdown);
        waits.waitForElementToBeClickableAndClick(By.xpath(dataSourcePath));
    }

    public boolean isRequestCreatedSuccessfully() {
        return utils.isElementPresent(requestCreatedSuccessfullyLabel);
    }
}