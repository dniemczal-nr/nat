package com.netreveal.pages;

import com.netreveal.support.pages.EimSearchSubjects;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.customerId;
import static com.netreveal.support.ScenarioDataContainer.Property.customerName;

public class EimSearchSubjectsPage extends CommonNetRevealPage<EimSearchSubjectsPage> {

    @FindBy(xpath = "//span[text()='Search']")
    private WebElement searchButton;

    @FindBy(xpath = "//select[contains(@id, 'CUSTOMER_TYPE')]")
    private WebElement customerTypeSelect;

    @FindBy(xpath = "//table[contains(@id, 'SearchCustomer')]//tbody")
    private WebElement customerSearchTableBody;

    public static EimSearchSubjectsPage initEimSearchSubjectsPage() {
        return new EimSearchSubjectsPage().get();
    }

    public void fillSearchForSubject(EimSearchSubjects eimSearchSubjects) {
        waits.waitForElementVisibility(customerTypeSelect);
        utils.selectElementByVisibleText(customerTypeSelect, eimSearchSubjects.getCustomerType());
        searchButton.click();
        utils.waitForTableProcessingToFinish();
    }

    public void saveFirstMatchedCustomerName() {
        waits.waitForElementVisibility(customerSearchTableBody.findElement(By.xpath(".//tr")));
        scenarioDataContainer.putValue(customerName, customerSearchTableBody.findElement(By.xpath(".//tr[1]//a"))
                .getText().replace("Select:", "").trim());
    }

    public void selectFirstMatchedCustomer() {
        waits.waitForElementVisibility(customerSearchTableBody.findElement(By.xpath(".//tr")));
        scenarioDataContainer.putValue(customerId, customerSearchTableBody
                .findElement(By.xpath("(//td[contains(@class, 'CUSTOMER_SOURCE')])[1]")).getText());
        customerSearchTableBody.findElement(By.xpath(".//tr[1]//a")).click();
    }
}