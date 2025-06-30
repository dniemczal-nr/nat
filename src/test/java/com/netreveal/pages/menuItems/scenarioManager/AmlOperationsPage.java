package com.netreveal.pages.menuItems.scenarioManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AmlOperationsPage extends CommonNetRevealPage<AmlOperationsPage> {

    public static AmlOperationsPage initAmlOperationsPage() {
        return new AmlOperationsPage().get();
    }

    @FindBy(xpath = "//span[contains(@class, 'METRO_AML_Operations_LastProcessingDate')]//span")
    private WebElement lastProcessingDate;

    @FindBy(xpath = "//input[@type='text'][contains(@name, 'PROCESSING_DATE')]")
    private WebElement inputProcessingDate;

    public String getLastProcessingDateFromScreen() {
        return lastProcessingDate.getText();
    }

    public void enterValueInProcessingDate() {
        inputProcessingDate.clear();
        inputProcessingDate.sendKeys(getLastProcessingDateFromScreen());
    }

    public void enterDateInProcessingDate(String date) {
        inputProcessingDate.clear();
        date = date.replaceAll("-", "/");
        System.out.println(date);
        inputProcessingDate.sendKeys(date);
    }
}
