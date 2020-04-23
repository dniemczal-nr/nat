package com.netreveal.pages.workflows.alertsWorkflows;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

/**
 * This class is used in workflow screens for assigning and reopening alerts.
 */
public class SelectReasonAndCommentPage extends CommonNetRevealPage<SelectReasonAndCommentPage> {
    public static SelectReasonAndCommentPage initSelectReasonAndCommentPage() {
        return new SelectReasonAndCommentPage().get();
    }

    @FindBy(xpath = "//textarea[contains(@name,\'COMMENT\')]")
    private WebElement commentField;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "//span[@id = \'screenId\']/a")
    private WebElement screenId;

    @FindBy(xpath = "//select[contains(@name,\'REASON_CODE\')]")
    private WebElement reasonsDropdown;

    @FindBy(xpath = "//select[contains(@name,\'PEP_TYPE\')]")
    private WebElement pepTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,\'PEP_TYPE\')]")
    private WebElement pepType;

    @FindBy(xpath = "//label[text() = \'Stay on this alert\']")
    private WebElement stayOnThisAlertRadioButton;

    @FindBy(xpath = "//select[contains(@name,\'EXCLUSION_LIST_ID\')]")
    private WebElement exclusionListSelect;

    public void enterCommentAndClickSaveButton(String text) {
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys(text);
        waits.waitForElementVisibility(saveButton);
        saveButton.click();
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void performLinkToExistingCaseWorkflow() {
        waits.waitForElementVisibility(screenId);
        waits.waitForElementToBeClickableAndClick(saveButton);
        waits.waitForElementVisibility(screenId);
        if (screenId.getText().equals("WLM__SelectReasonAndComment_Edit")) {
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public List<String> getAvailableReasons() {
        waits.waitForElementVisibility(reasonsDropdown);
        By xpath = By.xpath("//select[@name = \'REASON_CODE\']//option");
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        List<String> reasonsList = new ArrayList<>();
        for (WebElement element : listOfWebElements) {
            reasonsList.add(element.getText());
        }
        return reasonsList;
    }

    public List<String> getAvailablePepType() {
        waits.waitForElementVisibility(reasonsDropdown);
        By xpath = By.xpath("//select[@name = \'PEP_TYPE\']//option");
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        List<String> reasonsList = new ArrayList<>();
        for (WebElement element : listOfWebElements) {
            reasonsList.add(element.getText());
        }
        return reasonsList;
    }

    public void selectReason(String reason) {
        waits.waitForElementVisibility(reasonsDropdown);
        utils.selectElementByVisibleText(reasonsDropdown, reason);
    }

    public void giveDefaultComment() {
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("AutoTest");
    }

    public void selectPepType(String reason) {
        waits.waitForElementVisibility(pepTypeDropdown);
        utils.selectElementByVisibleText(pepTypeDropdown, reason);
    }

    public void selectCheckboxByLabelList(List<String> stringList) {
        waits.waitForElementVisibility(reasonsDropdown);
        for (String label : stringList) {
            WebElement element = driver.findElement(By.xpath(xpathFactoryForCheckboxByLabel(label)));
            if (!(element.isSelected())) {
                element.sendKeys(Keys.SPACE);
            }
        }
    }

    private String xpathFactoryForCheckboxByLabel(String label) {
        String xpathPrefix = "//td[span[contains(.,\'";
        String xpathSuffix = "')]]//span/input[contains(@id,\'ReasonComment\')][contains(@id,\'checkbox\')]";
        return xpathPrefix + label + xpathSuffix;
    }

    public void selectStayOnThisAlertOption() {
        waits.waitForElementToBeClickableAndClick(stayOnThisAlertRadioButton);
    }

    public void saveExclusionListName() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        String selectedOption = exclusionListSelect.findElement(By.xpath("//option")).getText();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.excludedStatusesList,selectedOption);
    }
}
