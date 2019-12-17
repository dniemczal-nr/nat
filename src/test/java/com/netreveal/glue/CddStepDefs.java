package com.netreveal.glue;

import com.netreveal.pages.menuItems.Cdd.SharedListsManagementPage;
import com.netreveal.pages.other.CddConfigurationDetailsPage;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class CddStepDefs {

    private SharedListsManagementPage sharedListsManagementPage;
    private CddConfigurationDetailsPage cddConfigurationDetailsPage;

    @When("^I open Configuration with Id: \"(.*)\" on CDD Page$")
    public void iOpenConfigurationWithIdOnCddPage(String id) {
        sharedListsManagementPage = SharedListsManagementPage.initSharedListsManagementPage();
        sharedListsManagementPage.openConfigurationDetails(id);
    }

    @When("^I open production Configuration on CDD Page$")
    public void iOpenProductionConfigurationOnCddPage() {
        sharedListsManagementPage = SharedListsManagementPage.initSharedListsManagementPage();
        sharedListsManagementPage.openNewestConfigurationDetails();
    }

    @When("^I open \"(.*)\" list details on CDD Configuration details page$")
    public void iOpenListDetailsOnCddConfigurationDetailsPage(String listName) {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        cddConfigurationDetailsPage.openListWithName(listName);
    }

    @Then("^I assert that RISK_WEIGHT of row with CODE: \"(.*)\" is equal to \"(.*)\" "
            + "on CDD Configuration details page$")
    public void iAssertThatRiskWeightOfRowWithCodeIsEqualToOnCddConfigurationDetailsPage(String code, String weight) {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatRowHasCorrectRiskWeight(code, weight)).isTrue();
    }

    @Then("^I assert that row with CODE: \"(.*)\" is not present on CDD Configuration details page$")
    public void iAssertThatRowWithCodeIsNotPresentOnCddConfigurationDetailsPage(String code) {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatRowWithCodeExists(code)).isFalse();
    }

    @Then("^I assert that RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatRiskWeightIsCorrectUsingSavedDataOnCddConfigurationDetailsPage()
            throws Exception {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatRowHasCorrectSavedRiskWeight()).isTrue();
    }

    @Then("^I assert that saved data is not on the list on CDD Configuration details page$")
    public void iAssertThatSavedDataIsNotOnTheListOnCddConfigurationDetailsPage() throws Exception {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.isSavedCountryOnTheList()).isFalse();
    }

    @Then("^I assert that VariableRSF saved value is equal to \"(.*)\" on CDD Configuration details page$")
    public void iAssertThatVariableRsfSavedValueIsEqualToOnCddConfigurationDetailsPage(String value) throws Exception {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.isVariableRsfEqualTo(value)).isTrue();
    }

    @Then("^I assert that country list RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatCountryListRiskWeightIsCorrectUsingSavedDataOnCddConfigurationDetailsPage()
            throws Exception {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatCountryListRowsHaveCorrectSavedRiskWeight()).isTrue();
    }

    @Then("^I assert that previously saved addresses are not displayed on CDD Configuration details page$")
    public void iAssertThatPreviouslySavedAddressesAreNotDisplayedOnCddConfigurationDetailsPage() throws Throwable {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatAddressCountryListAreNotPresent()).isTrue();
    }

    @Then("^I assert that sanction RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatSanctionRiskWeightIsCorrectUsingSavedDataOnCddConfigurationDetailsPage() throws Throwable {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkIfSanctionRowHasCorrectSavedRiskWeight()).isTrue();
    }

    @Then("^I assert that surveillance RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatSurveillanceRiskWeightIsCorrectUsingSavedDataOnCDDConfigurationDetailsPage()
            throws Throwable {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkIfSurveillanceRowHasCorrectSavedRiskWeight()).isTrue();
    }

    @Then("^I assert that previously saved countries are not displayed on CDD Configuration details page$")
    public void iAssertThatPreviouslySavedCountriesAreNotDisplayedOnCddConfigurationDetailsPage() throws Throwable {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatCountryListAreNotPresent()).isTrue();
    }

    @Then("^I assert that tracfin RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatTracfinRiskWeightIsCorrectUsingSavedDataOnCddConfigurationDetailsPage()
            throws Throwable {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkIfTracfinRowHasCorrectSavedRiskWeight()).isTrue();
    }

    @Then("^I assert that age RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatAgeRiskWeightIsCorrectUsingSavedDataOnCddConfigurationDetailsPage()
            throws Exception {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkIfAgeRowHasCorrectSavedRiskWeight()).isTrue();
    }

    @Then("^I assert that ORGUNIT_CODE is restricted to one specific ORGUNIT on CDD Configuration details page$")
    public void iAssertThatOrgUnitCodeIsRestrictedToOneSpecificOrgUnitOnCddConfigurationDetailsPage() {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.isOrgUnitCodeRestrictedToOneSpecific()).isTrue();
    }
}