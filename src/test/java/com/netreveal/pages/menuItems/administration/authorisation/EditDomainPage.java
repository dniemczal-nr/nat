package com.netreveal.pages.menuItems.administration.authorisation;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.helperRecords.Domain;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class EditDomainPage extends CommonNetRevealPage<EditDomainPage> {

    @FindBy(xpath = "//select[contains(@name, 'PARENT')]")
    WebElement parentDomainOption;

    @FindBy(id = "base_DomainEdit__base_DomainName")
    WebElement domainNameTextField;

    @FindBy(id = "base_DomainEdit__base_DomainCode")
    WebElement domainCodeTextField;

    public static EditDomainPage initEditDomainPage() {
        return new EditDomainPage().get();
    }

    private String getSelectedDomainParent() {
        Select selectElement = new Select(parentDomainOption);
        WebElement selectedOption = selectElement.getFirstSelectedOption();
        if (selectedOption != null) {
            selectElement = new Select(parentDomainOption);
            selectedOption = selectElement.getFirstSelectedOption();
            return selectedOption.getText();
        } else {
            // Optionally, you can return an empty string or null if that's the expected behavior when nothing is selected.
            return selectElement.getOptions().get(0).getText();
        }
    }

    private String getSelectedDomainName() {
        return domainNameTextField.getAttribute("value");
    }

    private String getSelectedDomainCode() {
        return domainCodeTextField.getAttribute("value");
    }

    public Domain getDomainInformation() {
        return new Domain(getSelectedDomainParent(), getSelectedDomainName(), getSelectedDomainCode());
    }
}
