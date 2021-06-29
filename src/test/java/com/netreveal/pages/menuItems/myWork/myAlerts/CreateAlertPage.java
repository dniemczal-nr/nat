package com.netreveal.pages.menuItems.myWork.myAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CreateAlert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

public class CreateAlertPage extends CommonNetRevealPage<CreateAlertPage> {
    public static CreateAlertPage initCreateAlertPage() {
        return new CreateAlertPage().get();
    }

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement description;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement domainType;

    @FindBy(xpath = "//select[contains(@id,'ORGUNIT_ID')]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@name,'USER_NAME')]")
    private WebElement assignmentNameField;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'AlertUserNameResults')]/a)[1]")
    private WebElement firstUserOnMatchingUsersList;

    @FindBy(xpath = "//textarea[contains(@id,'Description')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//input[contains(@name,'ALERT_SCORE')]")
    private WebElement scoreField;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]")
    private WebElement alertTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,'ORGUNIT_ID')]")
    private WebElement orgUnitDropdown;

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void fillCreateAlertFirstFields(CreateAlert createAlert, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Assignment":
                        waits.waitForElementVisibility(assignmentNameField);
                        assignmentNameField.clear();
                        assignmentNameField.sendKeys("%" + createAlert.getAssignmentName() + "%");
                        searchButton.click();
                        waits.waitForElementToBeClickableAndClick(firstUserOnMatchingUsersList);
                        break;
                    case "Description":
                        waits.waitForElementVisibility(descriptionField);
                        descriptionField.clear();
                        descriptionField.sendKeys(createAlert.getDescription());
                        break;
                    case "Score":
                        waits.waitForElementVisibility(scoreField);
                        scoreField.clear();
                        scoreField.sendKeys(createAlert.getScore());
                        break;
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(alertTypeDropdown);
                        utils.selectElementByVisibleText(alertTypeDropdown, createAlert.getDomainType());
                        break;
                    case "Organization Unit":
                        waits.waitForElementVisibility(orgUnitDropdown);
                        utils.selectElementByVisibleText(orgUnitDropdown, createAlert.getOrgUnit());
                        waits.waitForElementToBeClickableAndClick(continueButton);
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
