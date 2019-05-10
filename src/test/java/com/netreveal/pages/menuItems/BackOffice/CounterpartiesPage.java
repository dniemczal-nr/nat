package com.netreveal.pages.menuItems.BackOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;


public class CounterpartiesPage extends CommonNetRevealPage<CounterpartiesPage> {

    @FindBy(id = "EIM_SearchCustomer__EIM_ClosingDate__FROM")
    private WebElement dateFrom;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherFr;

    public static CounterpartiesPage initCounterpartiesPage() {
        return new CounterpartiesPage().get();
    }

    public void clickSearch() {
        rechercherFr.click();
    }

    public void setDateFrom(String value) {
        waits.waitForElementVisibility(dateFrom);
        dateFrom.sendKeys(value);
    }
}
