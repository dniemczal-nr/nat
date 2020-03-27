package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CustomerDetailsPage extends CommonNetRevealPage<CustomerDetailsPage> {

    public static CustomerDetailsPage initCustomerDetailsPage() {
        return new CustomerDetailsPage().get();
    }

    @FindBy(xpath = "//a[contains(@id,'AssocInfo')][contains(text(),'Associated Information')]")
    private WebElement associatedInformationTab;

    public void accessAssociatedInformationTab() {
        waits.waitForElementToBeClickableAndClick(associatedInformationTab);
    }
}
