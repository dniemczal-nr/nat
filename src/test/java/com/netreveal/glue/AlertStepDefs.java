package com.netreveal.glue;

import com.netreveal.pages.Alert.CreateAlertStepOnePage;
import com.netreveal.pages.Alert.CreateAlertStepTwoPage;
import com.netreveal.pages.Alert.SearchEimUserToAssignAlertPage;
import com.netreveal.pages.other.AlertEntitiesPage;
import com.netreveal.pages.other.AmlAlertDetailsPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class AlertStepDefs {
    private AlertEntitiesPage alertEntitiesPage;
    private AmlAlertDetailsPage amlAlertDetailsPage;
    private CreateAlertStepOnePage createAlertStepOnePage;
    private CreateAlertStepTwoPage createAlertStepTwoPage;
    private SearchEimUserToAssignAlertPage searchEimUserToAssignAlertPage;
    private SimpleSupport simpleSupport;

    @When("^I choose group: \"(.*)\", fill description: \"(.*)\" and score: \"(.*)\"")
    public void iChooseGroupFillDescriptionAndScore(String group, String description, String score) {
        searchEimUserToAssignAlertPage = SearchEimUserToAssignAlertPage.initSearchEimUserToAssignAlertPage();
        searchEimUserToAssignAlertPage.chooseUserGroup(group);
        searchEimUserToAssignAlertPage.chooseUser();
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.fillAlertDescription(description);
        createAlertStepOnePage.clickNextPageButton();
        createAlertStepTwoPage = CreateAlertStepTwoPage.initCreateAlertStepTwoPage();
        createAlertStepTwoPage.fillScore(score);
        createAlertStepTwoPage.clickNextPageButton();
    }

    @Then("^The alert status should be \"(.*)\"$")
    public void theAlertStatusShouldBe(String status) {
        amlAlertDetailsPage.selectManagementOfTheAlertTab();
        assertThat(amlAlertDetailsPage.getAlertStatus().contains(status)).isTrue();
    }

    @Then("^The alert is assigned to: \"(.*)\"$")
    public void theAlertIsAssignedTo(String user) {
        assertThat(amlAlertDetailsPage.getAssignedTo().contains(user)).isTrue();
    }

    @Then("^I assert that there is \"(.*)\" button displayed$")
    public void iAssertThatThereIsButtonDisplayed(String buttonName) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        assertThat(amlAlertDetailsPage.isButtonDisplayed(buttonName)).isTrue();
    }

    @When("^I select action type: \"(.*)\"$")
    public void iSelectActionType(String action) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectAlertAction(action);
    }

    @When("^I select action type: \"(.*)\" to save$")
    public void iSelectActionTypeToSave(String action) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectAlertAction(action, simpleSupport.getAlertDetails());
    }

    @When("^I select value: \"(.*)\" from \"(.*)\" dropdown list on aml Alert Details Page$")
    public void iSelectValueFromDropdownListOnAmlAlertDetailsPage(String value, String dropdownName) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectElementFromDropdown(amlAlertDetailsPage.hoverOverDropdown(dropdownName), value);
    }

    @When("^I open Alert Management tab on the Alert details screen$")
    public void iOpenAlertManagementTabOnTheAlertDetailsScreen() {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectManagementOfTheAlertTab();
        amlAlertDetailsPage.openPeoplesAndDates();
    }

    @Then("^I save value of \"(.*)\" field on Alert details screen$")
    public void iSaveValueOfFieldOnAlertDetailsScreen(String userValueType) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        simpleSupport = new SimpleSupport();
        switch (userValueType) {
            case "Assigné à":
                simpleSupport.setAlertDetails(userValueType, amlAlertDetailsPage.getAssignedToValue());
                break;
            case "Mis à jour par":
                simpleSupport.setAlertDetails(userValueType, amlAlertDetailsPage.getUpdatedByValue());
                break;
            case "Assigné par":
                simpleSupport.setAlertDetails(userValueType, amlAlertDetailsPage.getAssignedByValue());
                break;
            default:
                break;
        }
    }

    @Then("^I assert that \"(.*)\" user haven't change$")
    public void iAssertThatUserHaventChange(String userValueType) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectManagementOfTheAlertTab();
        switch (userValueType) {
            case "Assigné à":
                assertThat(amlAlertDetailsPage.getAssignedToValue()
                        .equals(simpleSupport.getAlertDetails().getAssignedTo())).isTrue();
                break;
            case "Mis à jour par":
                assertThat(amlAlertDetailsPage.getUpdatedByValue()
                        .equals(simpleSupport.getAlertDetails().getUpdatedBy())).isTrue();
                break;
            case "Assigné par":
                assertThat(amlAlertDetailsPage.getAssignedByValue()
                        .equals(simpleSupport.getAlertDetails().getAssignedBy())).isTrue();
                break;
            default:
                break;
        }
    }

    @Then("^I assert that Accounting Date from Alert Entities for first transaction is in correct format$")
    public void iAssertThatAccountingDateFromAlertEntitiesForFirstTransactionIsInCorrectFormat() {
        alertEntitiesPage = AlertEntitiesPage.initAlertEntitiesPage();
        alertEntitiesPage.waitForTransactionToBeDisplayed();
        assertThat(alertEntitiesPage.utils.checkDateFormat(
                alertEntitiesPage.getFirstAccountingOriginDate())).isTrue();
    }

    @Then("^I assert that Value Date from Alert Entities for transaction: \"(.*)\" is in correct format$")
    public void iAssertThatValueDateFromAlertEntitiesForTransactionIsInCorrectFormat(String transactionId) {
        assertThat(alertEntitiesPage.utils.checkDateFormat(
                alertEntitiesPage.getValueDateByTransactionId(transactionId))).isTrue();
    }
}
