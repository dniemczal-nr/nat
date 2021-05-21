package com.netreveal.pages.caseDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AmlCaseNarrativePage extends CommonNetRevealPage<AmlCaseNarrativePage> {

    @FindBy(xpath = "//a[contains(@id,'UpdateNarrative')]")
    private WebElement saveButton;

    public static AmlCaseNarrativePage initAmlCaseNarrativePage() {
        return new AmlCaseNarrativePage().get();
    }

    public boolean isSaveButtonActive() {
        return !saveButton.getAttribute("class").contains("disabled");
    }
}