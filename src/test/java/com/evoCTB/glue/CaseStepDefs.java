package com.evoCTB.glue;

import com.evoCTB.pages.other.CaseDetailsPage;
import io.cucumber.java.en.Then;

import static com.google.common.truth.Truth.assertThat;

public class CaseStepDefs {

    @Then("^I see successfully created Case on case Details Page$")
    public void iSeeSuccessfullyCreatedCaseOnCaseDetailsPage() {
        CaseDetailsPage caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.verifyCaseCreatedSuccessfully());
    }
}