package com.netreveal.pages.menuItems.administration.authorisation;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.helperRecords.Orgunit;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;


public class EditOrgUnitPage extends CommonNetRevealPage<EditOrgUnitPage> {

    @FindBy(id = "checkbox_base_OrgUnitEdit__base_OrgUnitDeleted")
    WebElement orgUnitchkboxDeleted;

    @FindBy(id = "base_OrgUnitEdit__base_OrgUnitCode")
    WebElement orgUnitCodeTextField;

    @FindBy(id = "base_OrgUnitEdit__base_OrgUnitName")
    WebElement orgUnitNameTextField;

    @FindBy(id = "base_OrgUnitEdit__base_OrgUnitDescription")
    WebElement orgUnitDescriptionTextField;

    public static EditOrgUnitPage initEditOrgUnitPage() {
        return new EditOrgUnitPage().get();
    }
    
    private String getSelectedDomainName() {
        return orgUnitNameTextField.getAttribute("value");
    }

    private String getSelectedDomainCode() {
        return orgUnitCodeTextField.getAttribute("value");
    }

    private String getSelectedOrgUnitDescrition() {
        return orgUnitDescriptionTextField.getAttribute("value");
    }

    private String isorgUnitEnable() {
        return orgUnitchkboxDeleted.getAttribute("checked");
    }

    public Orgunit getOrgUnitInformation() {
        return new Orgunit(getSelectedDomainName(), getSelectedDomainCode(), getSelectedOrgUnitDescrition(), isorgUnitEnable());
    }
}
