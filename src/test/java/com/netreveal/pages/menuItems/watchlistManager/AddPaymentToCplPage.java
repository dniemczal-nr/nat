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

    /**
     * RRR
     * TEMP
     */
    public void addRequestMessageFromSvnFileTemp(String filename) {
        //RRR chwilo na sztywno wklepany msg
        waits.waitForElementToBeClickableAndClick(messageBox);
        SvnClient svnClient = new SvnClient();
        String message2 = svnClient.getMessageFromFileFromSvn(filename, getSvnMessageDirectory());
        String message = "{1:F01NDEACNSHXXXX4543000555}{2:I101UBSWCHZH80AXN}{4:\n"
                + ":20:REFMT101I01\n"
                + ":21R:630720001005A\n"
                + ":28D:1/1\n"
                + ":51A:UBSWCHZH80A\n"
                + ":30:210622\n"
                + ":25:/0250008043\n"
                + ":21:630720001005B\n"
                + ":21F:FX DEAL\n"
                + ":23E:INTC\n"
                + ":32B:CHF50531,17\n"
                + ":50C:NOKFCHGG\n"
                + ":50G:/US991111200000001\n"
                + "WUFICHZZXXX\n"
                + ":52A:NDEACNSH\n"
                + ":56D:/04413603\n"
                + "DEUTSCHE BANK TRUST CO AMERICAS\n"
                + "60 WALL STREET NEW YORK, NY 10005\n"
                + "USA\n"
                + "SWIFT BKTRUS33XXX\n"
                + ":57D:/SC205123\n"
                + "BARCLAYS BANK PLC\n"
                + "1 CHURCHILL PLACE LONDON E14 5HP\n"
                + "GB\n"
                + "SWIFT BUKBGB22\n"
                + ":70:SEE PAYMENT ADVICE\n"
                + ":77B:/ORDERRES/ACME CO\n"
                + "//LONDON\n"
                + "//GB\n"
                + ":33B:USD13837,72\n"
                + ":71A:SHA\n"
                + ":36:1,0000000\n"
                + "-}";
        messageBox.sendKeys(message);
        System.out.println("RRR 01");
        waits.waitForElementToBeClickableAndClick(processButton);
        System.out.println("RRR 02");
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