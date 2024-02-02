package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.menuItems.administration.queuingAndRouting.QueueDefinitionPage;
import com.netreveal.support.Utils;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;
import java.util.Map;

public class AdministrationStepDefs extends BasePage<AdministrationStepDefs> {

    public GenericStepDefs genericStepDefs;

    public AdministrationStepDefs(Utils utils) {
        this.genericStepDefs = new GenericStepDefs(utils);
    }

    @Then("^I validate values from define sort order on Queue Definition Page$")
    public void iValidateValuesFromDefineSortOrderOnQueueDefinitionPage(List<Map<String, String>> valueList) {
        QueueDefinitionPage queueDefinitionPage = QueueDefinitionPage.initQueueDefinitionPage();
        for (Map<String, String> valueRow : valueList) {
            queueDefinitionPage.validationOfDefineSortOrderTable(valueRow.get("ROW"), valueRow.get("DROPDOWN ID"),
                    valueRow.get("EXPECTED VALUE"));
        }
    }

    @When("^I unlock all entities$")
    public void iUnlockAllEntities() throws Throwable {
        genericStepDefs.iSelectMenuOptionToCallScreen("Administration->Operations->Lock Manager");
        genericStepDefs.iSeePageWithTitle("Lock Manager");
        try {
            //unlocking entities when build is successful
            try {
                genericStepDefs.iClickOnCheckBoxWithName("allbox_lock_manager_section_interactiveListTable");
                genericStepDefs.iClickButtonWithLabel("Unlock Entity");
                genericStepDefs.iClickButtonWithLabelinPopup("Save");
                //when something goes wrong with the build, structure of unlocking entities looks different
            } catch (org.openqa.selenium.TimeoutException e) {
                genericStepDefs.iClickOnCheckBoxWithName("allbox_lock_manager_section_interactiveListTable");
                genericStepDefs.iClickButtonWithLabel("button.DNB_lock_manager_unlock_popup.caption");
                genericStepDefs.iClickButtonWithLabelinPopup("button.DNB_lock_manager_save.caption");
            }
        } catch (org.openqa.selenium.TimeoutException e) {
            System.out.println("No entries to unlock");
        }
    }
}
