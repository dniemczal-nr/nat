package com.netreveal.pages.menuItems.BackOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.MainMenuPage;

public class CustomersPage extends CommonNetRevealPage {
    public static CustomersPage initCustomersPage() {
        MainMenuPage mainMenuPage = new MainMenuPage();
        mainMenuPage.goToPage("Back Office->Subjects->Customers");
        return new CustomersPage();
    }
}
