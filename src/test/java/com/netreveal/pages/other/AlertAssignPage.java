package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AlertAssignPage extends CommonNetRevealPage<AlertAssignPage> {
    public static AlertAssignPage initAlertAssignPage() {
        return new AlertAssignPage().get();
    }

    @FindBy(id = "EIM_searchEIMUser__EIM_searchEIMUser_userName")
    private WebElement nameField;

    @FindBy(id = "EIM_searchEIMUser__GROUP_ID")
    private WebElement inGroupDropdown;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    private Logger logger = LogManager.getLogger(AlertAssignPage.class);

    public void enterCredentials(String user) {
        switch (user) {
            case "test_coe_analyst":
                waits.waitForElementToBeClickable(nameField);
                nameField.clear();
                nameField.sendKeys("Coe Analyst_AT");
                break;
            case "test_coe_investigator":
                waits.waitForElementToBeClickable(nameField);
                nameField.clear();
                nameField.sendKeys("Coe Investigator_AT");
                break;
            case "test_cdd_entity_alert_supervisor":
                waits.waitForElementToBeClickable(nameField);
                nameField.clear();
                nameField.sendKeys("Cdd Supervisor_AT");
                break;
            case "test_aml_alert_analyst":
                waits.waitForElementToBeClickable(nameField);
                nameField.clear();
                nameField.sendKeys("AML Analyst_AT");
                break;
            default:
                logger.info("Incorrect user entered or user is not supported yet.");
                break;
        }
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectUserFromFirstRow() {
        By xpath = By.xpath("(//tr[contains(@id, 'EIM_MatchingUserResults')]//a)[1]");
        waits.waitForElementToBeClickableAndClick(driver.findElement(xpath));
    }
}
