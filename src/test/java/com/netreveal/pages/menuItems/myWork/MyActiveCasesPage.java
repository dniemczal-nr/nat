package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class MyActiveCasesPage extends CommonNetRevealPage<MyActiveCasesPage> {
    @FindBy(xpath = "//input[contains(@id, 'MyCases_NAME')]")
    private WebElement caseNameInput;

    @FindBy(xpath = "//div[contains(@id, 'processing')]")
    private WebElement processing;

    @FindBy(xpath = "//a[@class=\"minMaxButton\" and @title=\"Maximise\"]")
    private WebElement maximiseButton;

    @FindBy(xpath = "//select[@name=\"ORGUNIT_ID\" and contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    public static MyActiveCasesPage initMyActiveCasesPage() {
        return new MyActiveCasesPage().get();
    }

    public void openCaseByName(String caseName) {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(caseNameInput);
        caseNameInput.clear();
        caseNameInput.sendKeys(caseName);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.linkText(caseName)));
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        if (utils.isElementPresent(maximiseButton)) {
            maximiseButton.click();
        }
        waits.waitForElementToBeClickable(orgUnitDropdown);
    }
}
