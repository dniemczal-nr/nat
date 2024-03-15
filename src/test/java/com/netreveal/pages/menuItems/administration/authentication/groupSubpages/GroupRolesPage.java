package com.netreveal.pages.menuItems.administration.authentication.groupSubpages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.helperRecords.Role;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.HashSet;
import java.util.List;

public final class GroupRolesPage extends CommonNetRevealPage<GroupRolesPage> {

    @FindBy(xpath = "//table[contains(@id, 'base_GroupRoles')]/tbody/tr")
    private List<WebElement> rolesRows;

    public static GroupRolesPage initGroupRolesPage() {
        return new GroupRolesPage().get();
    }

    public HashSet<Role> getRolesForThisGroup() {
        HashSet<Role> roles = new HashSet<>();
        for (var roleRow : rolesRows) {
            String role = getRole(roleRow);
            String domain = getDomain(roleRow);
            String orgunit = getOrgunit(roleRow);
            if (!roles.add(new Role(role, domain, orgunit))) {
                throw new IllegalArgumentException("Duplicated group found");
            }
        }
        return roles;
    }

    private String getOrgunit(WebElement roleRow) {
        return roleRow.findElement(By.xpath(".//td[contains(@class, 'ORG_NAME')]")).getText();
    }

    private String getDomain(WebElement roleRow) {
        return roleRow.findElement(By.xpath(".//td[contains(@class, 'DOMAIN')]")).getText();
    }

    private String getRole(WebElement roleRow) {
        return roleRow.findElement(By.xpath(".//td[contains(@class, 'ROLE')]")).getText();
    }

}
