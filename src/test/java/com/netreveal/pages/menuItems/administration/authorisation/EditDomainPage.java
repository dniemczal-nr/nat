package com.netreveal.pages.menuItems.administration.authorisation;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.helperRecords.Domain;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EditDomainPage extends CommonNetRevealPage<EditDomainPage> {

    @FindBy(xpath = "//select[contains(@name, 'PARENT')]/option[contains(@selected, 'selected')]")
    WebElement parentDomainOption;

    @FindBy(id = "base_DomainEdit__base_DomainName")
    WebElement domainNameTextField;

    public static EditDomainPage initEditDomainPage() {
        return new EditDomainPage().get();
    }

    private String getSelectedDomainParent() {
        return parentDomainOption.getAttribute("innerText");
    }

    private String getSelectedDomainName() {
        return domainNameTextField.getAttribute("value");
    }

    public Domain getDomainInformation() {
        return new Domain(getSelectedDomainParent(), getSelectedDomainName());
    }
}
