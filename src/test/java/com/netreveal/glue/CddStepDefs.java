package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.other.ViewXmlReportPage;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class CddStepDefs extends BasePage<CddStepDefs> {

    private final GenericStepDefs genericStep;

    public CddStepDefs(GenericStepDefs genericStep) {
        this.genericStep = genericStep;
    }

    /* Group step for performing searching customer score
     * @param customerID - id of a customer
     */
    @When("^I am searching score for customer with id: \"([^\"]*)\"$")
    public void iAmSearchingScoreForCustomerWithId(String customerID) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Back Office->Search Customer Score");
        genericStep.iEnterValueToTextField(customerID, "CUSTOMER_SOURCE_REF_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnFirstUnlockedLinkInFieldInSectionName("CUSTOMER_SOURCE_REF_ID", "Result");
        genericStep.iSeePageWithTitle("Customer Score History");
    }

    @Then("^I am validating Weighted Score column$")
    public void iAmValidatingWeightedScoreColumn() {
        String rowsXpath = "//div[contains(@id,'outerSectionDNB_CRR_PillarOvrDetailsWithCasesColumn')]"
                + "//tr[@class='even' or @class='odd'] | "
                + "//div[contains(@id,'outerSectionDNB_CRR_AlertScoreContributionListOvr')]//tr[@class='even'"
                + "or @class='odd']";
        List<WebElement> rows = driver.findElements(By.xpath(rowsXpath));

        for (int i = 1; i < rows.size(); i++ ) {
            String initialScoreXpath = "(//td[contains(@class,'cell_DNB_CRR_OriginalScore')])[" + i + "]";
            String weightXpath = "(//td[contains(@class,'cell_DNB_CRR_ContributionScoreWeight')])[" + i + "]";
            String weightedScoreXpath = "(//td[contains(@class,'cell_DNB_CRR_WeightedContributionScore')])[" + i + "]";
            String initialScore = driver.findElement(By.xpath(initialScoreXpath)).getText();
            String weight = driver.findElement(By.xpath(weightXpath)).getText();
            String weightedScore = driver.findElement(By.xpath(weightedScoreXpath)).getText();
            // parsing weightedScore from screen to double
            double weightedScoreFromScreen = Double.parseDouble(weightedScore);
            double weightedScoreFromOp;
            try {
                double initialScoreInt = Double.parseDouble(initialScore);
                double weightInt = Double.parseDouble(weight);
                weightedScoreFromOp = Math.round(initialScoreInt * weightInt) / 100.0;
            } catch (NumberFormatException e) {
                weightedScoreFromOp = 0;
            }
            assertThat(weightedScoreFromOp).isEqualTo(weightedScoreFromScreen);
        }
    }

    @Then("^I assert that value under field: \"([^\"]*)\" is \"([^\"]*)\" on View XML Report Page$")
    public void iAssertThatValueUnderFieldIsOnViewXmlReportPage(String field, String value) {
        ViewXmlReportPage viewXmlReportPage = ViewXmlReportPage.initViewXmlReportPage();
        assertThat(viewXmlReportPage.getXmlValue(field).equals(value)).isTrue();
    }

    /** Method which validates elements after <br> tag in the source page. Is very similar to
     * iSeeValueInFieldWithMultipleLinesInTheTableWithGivenFirstValueAndRowNo() but here we use Scenario name
     * to localize the element. */
    @Then("^I see line of information with text: \"([^\"]*)\" under scenario with name: \"([^\"]*)\" on CDD Risk Page$")
    public void iSeeLineOfInformationWithTextUnderScenarioWithNameOnCddRiskPage(String text, String scenarioName) {
        String xpathTdClass = String.format("//td[contains(@class, 'cell_CDD_ContributionCheckName_1')]"
                        + "[contains(text(), '%s')]//following-sibling::td[contains(@class, "
                        + "'cell_CDD_ContributionInfo_1')]", scenarioName);
        String[] texts = driver.findElement(By.xpath(xpathTdClass)).getText().split("\n");
        List<String> textStr = new ArrayList<String>(Arrays.asList(texts));
        assertThat(textStr.contains(text)).isTrue();
    }

    /** Method which validates weighted score for the given scenario name on CDD Risk Page. */
    @Then("^I see score: \"([^\"]*)\" under scenario with name: \"([^\"]*)\" on CDD Risk Page$")
    public void iSeeScoreUnderScenarioWithNameOnCddRiskPage(String givenScore, String scenarioName) {
        String xpathTdClass = String.format("//td[contains(@class, 'cell_CDD_ContributionCheckName_1')]"
                + "[contains(text(), '%s')]//following-sibling::td[contains(@class, "
                + "'cell_DNB_CRR_WeightedContributionScore')]", scenarioName);
        String weightedScore = driver.findElement(By.xpath(xpathTdClass)).getText();
        assertThat(weightedScore.equals(givenScore)).isTrue();
    }

    /** Method which validates weight(%) for the given scenario name on CDD Risk Page. */
    @Then("^I see weight: \"([^\"]*)\" under scenario with name: \"([^\"]*)\" on CDD Risk Page$")
    public void iSeeWeightUnderScenarioWithNameOnCddRiskPage(String givenScore, String scenarioName) {
        String xpathTdClass = String.format("//td[contains(@class, 'cell_CDD_ContributionCheckName_1')]"
                + "[contains(text(), '%s')]//following-sibling::td[contains(@class, "
                + "'cell_DNB_CRR_ContributionScoreWeight')]", scenarioName);
        String weightedScore = driver.findElement(By.xpath(xpathTdClass)).getText();
        assertThat(weightedScore.equals(givenScore)).isTrue();
    }
}
