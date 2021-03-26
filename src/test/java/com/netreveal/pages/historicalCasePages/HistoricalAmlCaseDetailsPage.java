package com.netreveal.pages.historicalCasePages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class HistoricalAmlCaseDetailsPage extends CommonNetRevealPage<HistoricalAmlCaseDetailsPage> {

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'CaseIdentifier')]")
    private WebElement caseIdentifierValue;

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'CaseName')]")
    private WebElement caseNameValue;

    public static HistoricalAmlCaseDetailsPage initHistoricalAmlCaseDetailsPage() {
        return new HistoricalAmlCaseDetailsPage().get();
    }

    public boolean isPageTitleCorrect() {
        return getHeader().getText().contains("Details for Historical Case");
    }

    public boolean isSectionPresent(String sectionName) {
        return utils.isElementPresent(By.xpath("//div[contains(@id,'outerSection')]//a[contains(text(),'"
                + sectionName + "')]"));
    }

    public void clickOnButtonInAssembleAndViewCaseInformationSection(String buttonName) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//span[contains(@id,'CaseInformation')][text()='"
                + buttonName + "']"));
    }

    public boolean isStoredValueEqualToActualValue(String value) throws Exception {
        switch (value) {
            case "Case Identifier": case "Case ID":
                return scenarioDataContainer.getValue(caseId).toLowerCase()
                        .equals(caseIdentifierValue.getText().toLowerCase());
            case "Case Name":
                return scenarioDataContainer.getValue(caseName).toLowerCase()
                        .equals(caseNameValue.getText().toLowerCase());
            default:
                return false;
        }
    }
}