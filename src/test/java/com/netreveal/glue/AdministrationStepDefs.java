package com.netreveal.glue;

import com.netreveal.pages.menuItems.administration.queuingAndRouting.QueueDefinitionPage;
import io.cucumber.java.en.Then;

import java.util.List;
import java.util.Map;

public class AdministrationStepDefs {

    @Then("^I validate values from define sort order on Queue Definition Page$")
    public void iValidateValuesFromDefineSortOrderOnQueueDefinitionPage(List<Map<String, String>> valueList) {
        QueueDefinitionPage queueDefinitionPage = QueueDefinitionPage.initQueueDefinitionPage();
        for (Map<String, String> valueRow : valueList) {
            try {
                queueDefinitionPage.validationOfDefineSortOrderTable(valueRow.get("ROW"), valueRow.get("DROPDOWN ID"),
                        valueRow.get("EXPECTED VALUE"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                queueDefinitionPage.validationOfDefineSortOrderTable(valueRow.get("ROW"), valueRow.get("DROPDOWN ID"),
                         valueRow.get("EXPECTED VALUE"));
            }
        }
    }
}
