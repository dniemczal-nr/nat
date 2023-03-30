package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import io.cucumber.java.en.And;

public class CddStepDefs extends BasePage<CddStepDefs> {

    private final GenericStepDefs genericStep;

    public CddStepDefs(GenericStepDefs genericStep) {
        this.genericStep = genericStep;
    }

    /* Group step for performing searching customer score
     *
     * @param customerID - id of a customer
     */
    @And("^I am searching score for customer with id: \"([^\"]*)\"$")
    public void iAmSearchingScoreForCustomerWithId(String customerID) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Back Office->Search Customer Score");
        genericStep.iEnterValueToTextField(customerID, "CUSTOMER_SOURCE_REF_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnFirstUnlockedLinkInFieldInSectionName("CUSTOMER_SOURCE_REF_ID", "Result");
        genericStep.iSeePageWithTitle("Customer Score History");
    }
}
