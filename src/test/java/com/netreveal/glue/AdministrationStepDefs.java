package com.netreveal.glue;

import com.netreveal.pages.menuItems.administration.authentication.GroupsPage;

import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class AdministrationStepDefs {

    private GroupsPage groupsPage;

    //FORBEASTCORE
    @When("I search group {string} on Groups Page")
    public void iSearchGroupOnGroupPage(String expectedGroupName) {
        groupsPage = GroupsPage.initGroupsPage();
        groupsPage.searchGroupWithName(expectedGroupName);
    }

    //FORBEASTCORE
    @Then("I assert that group {string} is present in the Groups table on Groups Page")
    public void iAssertThatGroupIsPresentInTheGroupsTableOnGroupsPage(String expectedGroupName) {
        groupsPage = GroupsPage.initGroupsPage();
        assertThat(groupsPage.doesGroupExistOnPage(expectedGroupName)).isTrue();
    }

    //FORBEASTCORE
    @When("^I select a group with name: \"(.*)\" on Groups Page$")
    public void iSelectAGroupWithNameOnTheGroupsPage(String groupName) {
        groupsPage = GroupsPage.initGroupsPage();
        groupsPage.selectGroupWithName(groupName);
    }
}