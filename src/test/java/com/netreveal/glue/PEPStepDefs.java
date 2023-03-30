package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.Arrays;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class PEPStepDefs extends BasePage<PEPStepDefs> {

    private final GenericStepDefs genericStep;
    public Utils utils;

    public PEPStepDefs(GenericStepDefs genericStep) {
        this.genericStep = genericStep;
    }

    @And("^I run PEP Exclusion with data: label: \"([^\"]*)\", PEP Exclusion List: \"([^\"]*)\", Category: \"([^\"]*)"
            + "\" and Comment$")
    public void iRunPEPExclusionWithDataLabelPEPExclusionListCategoryAndComment(String label,
                                                                                String pepExclusionValue,
                                                                                String categoryValue) throws Throwable {
        genericStep.iClickOnTabWithPartOfLabel(label);
        genericStep.iSelectValueFromDropdownList(pepExclusionValue, "EXCLUSION_LIST_ID");
        genericStep.iSelectValueFromDropdownList(categoryValue, "CATEGORY");
        genericStep.iEnterValueToTextField("AT Comment", "COMMENT");
        genericStep.iClickButtonWithLabel("Exclude");
    }

    //put the range of rows you want to fullfill i.e.
    // 1-1 - only first row
    // 2-3 - rows 2nd and 3rd
    @And("^I run PEP Risk Relationship Evaluation with data: rows: \"(\\d*)\" - \"(\\d*)\", PEP Risk: \"([^\"]*)\" and "
            + "Comment$")
    public void iRunPEPRiskRelationshipEvaluationWithDataRowNoPEPRiskAndComment(int begin, int end, String riskValue)
            throws Throwable {
        genericStep.iClickOnTabWithLabel("PEP Risk Relationship Evaluation");
        for (int i = begin; i <= end; i++) {
            genericStep.iSelectValueFromDropdownListForRow(riskValue, "ROLE_PEP_TYPE", i);
            genericStep.iEnterValueToTextFieldForRow("AT Comment", "COMMENT_TEXT", i);
        }
        genericStep.iClickButtonWithLabel("Update");
    }

    @And("^I verify if following values are in the table PEP Risk Relationship Evaluation$")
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

    @And("^I clear all exclusions for label: \"([^\"]*)\"$")
    public void iClearAllExclusionsForLabel(String label) throws Throwable {
        genericStep.iClickOnTabWithPartOfLabel(label);
        genericStep.iClickOnCheckBoxWithName("allbox");
        genericStep.iClickButtonWithLabel("Clear Exclusion");
    }
}
