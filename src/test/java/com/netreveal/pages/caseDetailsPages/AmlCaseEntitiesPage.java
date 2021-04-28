package com.netreveal.pages.caseDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AmlCaseEntitiesPage extends CommonNetRevealPage<AmlCaseEntitiesPage> {

    @FindBy(xpath = "//img[contains(@id,'Unlink')]")
    private WebElement unlinkButton;

    public static AmlCaseEntitiesPage initAmlCaseEntitiesPage() {
        return new AmlCaseEntitiesPage().get();
    }

    public boolean isAnyActiveWorkflowActionButtonPresentInTab(String tabName) {
        switch (tabName) {
            case "Current Alerts": case "Related Alerts":
                return utils.isElementPresent(By.xpath("//div[contains(@id,'topButtons')][contains(@id,'Alerts')]"
                        + "//a[not(contains(@class,'disabled'))][not(contains(@id,'ExportToExcel'))]"));
            case "Related Cases":
                return utils.isElementPresent(By.xpath("//div[contains(@id,'topButtons')][contains(@id,'Cases')]"
                        + "//a[not(contains(@class,'disabled'))][not(contains(@id,'ExportExcel'))]"));
            case "Accounts":
                return utils.isElementPresent(By.xpath("//div[contains(@id,'topButtons')][contains(@id,'Accounts')]"
                        + "//a[not(contains(@class,'disabled'))][not(contains(@id,'ExportToFile'))]"));
            case "Cards":
                return utils.isElementPresent(By.xpath("//div[contains(@id,'topButtons')][contains(@id,'Cards')]"
                        + "//a[not(contains(@class,'disabled'))][not(contains(@id,'ExportToExcel'))]"));
            case "Transactions":
                return utils.isElementPresent(By.xpath("//div[contains(@id,'topButtons')][contains(@id,'Transactions')]"
                        + "//a[not(contains(@class,'disabled'))][not(contains(@id,'Excel'))]"));
            case "Events":
                return utils.isElementPresent(By.xpath("//div[contains(@id,'topButtons')][contains(@id,'Events')]"
                        + "//a[not(contains(@class,'disabled'))][not(contains(@id,'ExportCSV'))]"));
            case "Minor Groups":
                return utils.isElementPresent(By.xpath("//div[contains(@id,'topButtons')][contains(@id,'MinorGroups')]"
                        + "//a[not(contains(@class,'disabled'))][not(contains(@id,'Export'))]"));
            default:
                System.out.println("Invalid tab name");
                throw new IllegalArgumentException();
        }
    }

    public boolean isUnlinkActionButtonActive() {
        return !unlinkButton.getAttribute("class").contains("disabled");
    }

    public void clickOnFirstValueInResultsTable(String value) {
        switch (value) {
            case "Alert Identifier":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"));
                break;
            case "Case Name":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'CASE_NAME')]/a)[1]"));
                break;
            case "Account ID":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'REF_ID')]/a)[1]"));
                break;
            case "Transaction ID":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'TXN_NUM')]/a)[1]"));
                break;
            default:
                System.out.println("Invalid value");
                throw new IllegalArgumentException();
        }
    }
}