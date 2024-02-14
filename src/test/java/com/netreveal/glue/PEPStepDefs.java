package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.other.PepRiskEvaluationPage;
import com.netreveal.support.Utils;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.Arrays;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class PEPStepDefs extends BasePage<PEPStepDefs> {

    private final GenericStepDefs genericStep;
    public PepRiskEvaluationPage pepRiskEvaluationPage;
    public Utils utils;

    public PEPStepDefs(GenericStepDefs genericStep) {
        this.genericStep = genericStep;
    }

    @When("^I run PEP Exclusion with data: label: \"([^\"]*)\", PEP Exclusion List: \"([^\"]*)\", Category: \"([^\"]*)"
            + "\" and Comment$")
    public void iRunPEPExclusionWithDataLabelPEPExclusionListCategoryAndComment(String label,
                                                                                String pepExclusionValue,
                                                                                String categoryValue) throws Throwable {
        genericStep.iClickOnTabWithPartOfLabel(label);
        List<WebElement> exclusionListDropdowns = driver.findElements(By.xpath(
                "//select[contains(@name,'EXCLUSION_LIST_ID')]"));
        for (int i = 1; i <= exclusionListDropdowns.size(); i++) {
            genericStep.iSelectValueFromDropdownListForRow(pepExclusionValue, "EXCLUSION_LIST_ID", i);
            genericStep.iSelectValueFromDropdownListForRow(categoryValue, "CATEGORY", i);
            genericStep.iEnterValueToTextFieldForRow("AT Comment", "COMMENT", i);
        }
        genericStep.iClickButtonWithLabel("Exclude");
    }

    //put the range of rows you want to fullfill i.e.
    // 1-1 - only first row
    // 2-3 - rows 2nd and 3rd
    @When("^I run PEP Risk Relationship Evaluation with data: rows: \"(\\d*)\" - \"(\\d*)\", PEP Risk: \"([^\"]*)\" "
            + "and Comment$")
    public void iRunPEPRiskRelationshipEvaluationWithDataRowNoPEPRiskAndComment(int begin, int end, String riskValue)
            throws Throwable {
        genericStep.iClickOnTabWithLabel("PEP Risk Relationship Evaluation");
        for (int i = begin; i <= end; i++) {
            genericStep.iSelectValueFromDropdownListForRow(riskValue, "ROLE_PEP_TYPE", i);
            genericStep.iEnterValueToTextFieldForRow("AT Comment", "COMMENT_TEXT", i);
        }
        genericStep.iClickButtonWithLabel("Update");
    }

    @When("^I verify if following values are in the table PEP Risk Relationship Evaluation$")
    public void iVerifyIfFollowingValuesAreInTheTable() {
        String [] values = {"OWNER", "Close business associate", "Close family member", "PEP by himself", "Beneficial"
                + " owner"};
        List<WebElement> rows = driver
                .findElements(By.xpath("//table[@id='DNB_WLM_PEPRiskRelationshipEvaluation_2_listTable']"
                        + "//tr[@class='even' or @class='odd']"));
        for (int i = 1; i <= rows.size(); i++) {
            String xpath = "(//td[@class='cell_DNB_WLM_PEPRiskRelEv_RoleDesc_1'])[" + i + "]";
            String desiredString = driver.findElement(By.xpath(xpath)).getText();
            assertThat(Arrays.asList(values).contains(desiredString)).isTrue();
        }
    }

    @When("^I clear all exclusions for label: \"([^\"]*)\"$")
    public void iClearAllExclusionsForLabel(String label) throws Throwable {
        genericStep.iClickOnTabWithPartOfLabel(label);
        genericStep.iClickOnCheckBoxWithName("allbox");
        genericStep.iClickButtonWithLabel("Clear Exclusion");
    }

    @Then("I verify if checkbox Re-Evaluation Completed in rowNo: \"(\\d*)\" is enabled "
            + "and expect \"([true|false]*)\" on Pep Risk Evaluation Page$")
    public void iVerifyIfCheckboxReEvaluationCompletedInRowNoIsEnabledAndExpectOnPepRiskEvaluationPage(
            int rowNo, String expectation) {
        pepRiskEvaluationPage = PepRiskEvaluationPage.initPepRiskEvaluationPage();
        assertThat(pepRiskEvaluationPage.isReEvaluationCompletedEnabledInRow(rowNo)).isEqualTo(
                Boolean.valueOf(expectation));
    }

    @When("^I click on checkbox Re-Evaluation Completed in rowNo: \"(\\d*)\" on Pep Risk Evaluation Page$")
    public void iClickOnCheckboxReEvaluationCompletedInRowNoOnPepRiskEvaluationPage(int rowNo) {
        pepRiskEvaluationPage = PepRiskEvaluationPage.initPepRiskEvaluationPage();
        pepRiskEvaluationPage.clickCheckboxEvaluationCompletedInRow(rowNo);
    }
}
