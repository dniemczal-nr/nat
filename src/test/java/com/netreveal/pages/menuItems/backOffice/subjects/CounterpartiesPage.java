package com.netreveal.pages.menuItems.backOffice.subjects;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;


public class CounterpartiesPage extends CommonNetRevealPage<CounterpartiesPage> {

    public static CounterpartiesPage initCounterpartiesPage() {
        return new CounterpartiesPage().get();
    }

    @FindBy(id = "EIM_SearchCustomer__EIM_ClosingDate__FROM")
    private WebElement dateFrom;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherFr;

    public void clickSearch() {
        rechercherFr.click();
    }

    public void setDateFrom(String value) {
        waits.waitForElementVisibility(dateFrom);
        dateFrom.sendKeys(value);
    }
}
