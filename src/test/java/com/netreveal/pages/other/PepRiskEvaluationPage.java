package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

public class PepRiskEvaluationPage extends CommonNetRevealPage<PepRiskEvaluationPage> {

    public static PepRiskEvaluationPage initPepRiskEvaluationPage() {
        return new PepRiskEvaluationPage().get();
    }

    public boolean isReEvaluationCompletedEnabledInRow(int rowNo) {
        String checkboxXpath = String.format("(//td[contains(@class, 'ReEval_Completed')]//input[contains(@type, "
                + "'checkbox')])[%d]", rowNo);
        return driver.findElement(By.xpath(checkboxXpath)).isEnabled();
    }

    public void clickCheckboxEvaluationCompletedInRow(int rowNo) {
        String checkboxXpath = String.format("(//td[contains(@class, 'ReEval_Completed')]//input[contains(@type, "
                + "'checkbox')])[%d]", rowNo);
        driver.findElement(By.xpath(checkboxXpath)).click();
    }
}
