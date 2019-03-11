package com.netreveal.pages.menuItems.BackOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.MainMenuPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CustomersPage extends CommonNetRevealPage {

    @FindBy(id = "EIM_SearchCustomer__EIM_SearchCustomerName_7")
    private WebElement customerNameField;

    @FindBy(xpath = "//td[@class=\" CUSTOMER_NAME\"][1]")
    private WebElement firstMatchingCustomerName;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public static CustomersPage initCustomersPage() {
        MainMenuPage mainMenuPage = new MainMenuPage();
        mainMenuPage.goToPage("Back Office->Subjects->Customers");
        return (CustomersPage)new CustomersPage().get();
    }

    public boolean verifyCustomerExists(String customerName) {
        waits.waitForElementToBeClickable(customerNameField);
        customerNameField.clear();
        customerNameField.sendKeys(customerName.toUpperCase());
        searchButton.click();
        waits.waitForElementVisibility(firstMatchingCustomerName);
        return firstMatchingCustomerName.getText().equals(customerName.toUpperCase());
    }
}
