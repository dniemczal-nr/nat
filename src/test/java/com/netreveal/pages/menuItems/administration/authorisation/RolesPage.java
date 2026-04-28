package com.netreveal.pages.menuItems.administration.authorisation;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class RolesPage extends CommonNetRevealPage<RolesPage> {
    @FindBy(xpath = "//input[contains(@id, 'RoleName')]")
    private WebElement roleNameTextbox;

    @FindBy(xpath = "//table[contains(@id, 'interactiveListTable')]")
    private WebElement rolesTable;

    @FindBy(xpath = "//select[contains(@id, 'toList')]/option")
    private List<WebElement> assignedPermissions;

    public static RolesPage initRolesPage() {
        return new RolesPage().get();
    }

    public void searchRoleWithName(String roleName) {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickable(roleNameTextbox);
        roleNameTextbox.clear();
        utils.fillTextField(roleNameTextbox, roleName);
        utils.waitForTableProcessingToFinish();
    }

    public void selectRoleWithName(String roleName) {
        rolesTable.findElement(By.xpath("//td[contains(@class, 'NAME')]/a[text()='" + roleName + "']")).click();
    }

    public List<String> getAssignedPermissions() {
        return assignedPermissions.stream()
                .map(e -> e.getText().trim())
                .collect(Collectors.toList());
    }
}
