package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class MyActiveCasesPage extends CommonNetRevealPage<MyActiveCasesPage> {
    @FindBy(xpath = "//input[contains(@id, 'MyCases_NAME')]")
    private WebElement caseNameInput;

    @FindBy(xpath = "//div[contains(@id, 'processing')]")
    private WebElement processing;

    @FindBy(xpath = "//a[@class=\"minMaxButton\" and @title=\"Maximise\"]")
    private WebElement maximiseButton;

    @FindBy(xpath = "//select[@name=\"ORGUNIT_ID\" and contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//table[contains(@id,\"interactiveListTable\")]/tbody")
    private WebElement casesTable;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_previous\")]")
    private WebElement previousPage;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_next\")]")
    private WebElement nextPage;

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

    private boolean isCaseUnlocked(WebElement row) {
        return row.findElements(By.xpath(".//td[2]//img")).isEmpty();
    }

    private void findUnlockedCase() {
        List<WebElement> tableRows = casesTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isCaseUnlocked(tableRows.get(i))) {
                tableRows.get(i).findElement(By.xpath(".//td[3]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = casesTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void openUnlockedCaseFromMyCasesScreen() {
        utils.waitForTableProcessingToFinish();
        boolean found = false;
        while (!found) {
            findUnlockedCase();
            waits.waitForElementVisibility(By.xpath("//h1[contains(text(), \"EIM:\")]"));
            if (utils.isElementPresent(By.xpath("//div[@class='warning']"))) {
                driver.findElement(By.xpath("//img[contains(@src, \"back.png\")]")).click();
            } else {
                found = true;
            }
        }
    }
}