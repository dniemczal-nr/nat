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

    public static MyActiveCasesPage initMyActiveCasesPage() {
        return new MyActiveCasesPage().get();
    }

    public void openCaseByName(String caseName) {
        System.out.println("Case Name" + caseName);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(caseNameInput);
        caseNameInput.clear();
        caseNameInput.sendKeys(caseName);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.linkText(caseName)));
    }

}
