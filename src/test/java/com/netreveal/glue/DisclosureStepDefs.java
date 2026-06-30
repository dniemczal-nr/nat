package com.netreveal.glue;

import com.netreveal.pages.menuItems.groupWork.AllDisclosuresPage;
import com.netreveal.pages.other.DisclosureDetailsPage;
import io.cucumber.java.en.Then;

public class DisclosureStepDefs {
    private final AllDisclosuresPage allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
    private final DisclosureDetailsPage disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();

    @Then("I verify user is present on edit disclosure page")
    public  void iVerifyUserIsPresentOnEditDisclosurePage() {
        allDisclosuresPage.verifyUserIsPresentOnEditDisclosurePage();
    }
}
