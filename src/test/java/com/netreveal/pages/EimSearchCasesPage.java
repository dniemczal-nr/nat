package com.netreveal.pages;

import com.netreveal.support.EimSearchCases;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.caseId;

public class EimSearchCasesPage extends CommonNetRevealPage<EimSearchCasesPage> {
    public static EimSearchCasesPage initEimSearchCasesPage() {
        return new EimSearchCasesPage().get();
    }

    @FindBy(xpath = "//select[contains(@id,'DOMAIN')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//input[contains(@id, 'CaseName')]")
    private WebElement caseName;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id,'LinkAlertToCase__2')]")
    private WebElement stayOnThisAlert;

    public void selectFirstCaseAndSaveItsId() {
        waits.waitForElementToBeClickable(By.xpath("(//td[contains(@class, 'SELECT_CASE')])[1]//a"));
        WebElement caseLink = driver.findElement(By.xpath("(//td[contains(@class, 'SELECT_CASE')])[1]//a"));
        saveCaseId(caseLink.getText());
        caseLink.click();
    }

    private void saveCaseId(String id) {
        ScenarioDataContainer.getInstance().putValue(caseId, id.replace("Select:", "").trim());
    }

    public void fillSearchForCase(EimSearchCases eimSearchCases) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(typeSubTypeDropDown, eimSearchCases.getTypeSubType());
        caseName.sendKeys(eimSearchCases.getCaseName());
        searchButton.click();
        System.out.println("Searched for case");
    }
}