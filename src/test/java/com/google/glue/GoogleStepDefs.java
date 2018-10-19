package com.google.glue;

import com.google.pages.GooglePage;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import io.qameta.allure.Step;

import java.time.Duration;

import static com.google.common.truth.Truth.assertThat;

public class GoogleStepDefs {

    @Step
    @Given("^I am on the Google web page$")
    public void iAmOnTheGoogleWebPage () {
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
