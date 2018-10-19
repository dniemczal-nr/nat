package com.google.glue;

import com.google.pages.GooglePage;
import cucumber.api.java.en.*;
import io.qameta.allure.Step;

import static com.google.common.truth.Truth.assertThat;

public class GoogleStepDefs {

    @Step
    @Given("^I am on the Google web page$")
    public void iAmOnTheGoogleWebPage() {
        GooglePage.open();
    }

    @When("^I search for \"([^\"]*)\"$")
    public void iSearchFor(String query) {
        new GooglePage().get().search(query);
    }

    @Then("^the page title should start with \"([^\"]*)\"$")
    public void thePageTitleShouldStartWith(String searchTerm) {
        assertThat(new GooglePage().get().getInfoHeaderText())
                .isEqualTo(searchTerm);
    }
}
