package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class OperationCaseDetailsPage extends CommonNetRevealPage<OperationCaseDetailsPage> {
    public static OperationCaseDetailsPage initOperationCaseDetailsPage() {
        return new OperationCaseDetailsPage().get();
    }

    @FindBy(id = "INS_OperationSummaryCasestab")
    private WebElement casesListSection;

    public boolean checkIfPageContainsFields(List<String> listOfFields) {
        boolean result = false;
        for (String element : listOfFields) {
            result = utils.isElementPresent(By.xpath("//label[text() = '" + element + "']"));
            if (!result) {
                return false;
            }
        }
        return result;
    }

    public boolean isSectionCasesListPresent() {
        return utils.isElementPresent(casesListSection);
    }
}
