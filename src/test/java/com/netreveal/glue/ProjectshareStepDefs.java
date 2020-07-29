package com.netreveal.glue;

import com.netreveal.support.Projectshare;
import com.util.Config;
import cucumber.api.java.en.And;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

public class ProjectshareStepDefs {

    private Projectshare projectshare;

    @When("^I open Projectshare$")
    public void iOpenProjectshare() {
        projectshare = Projectshare.initProjectsharePage();
        projectshare = projectshare.get().open(Config.getProjectshareURL());
    }

    @Then("^I open \"(.*)\" Projectshare folder$")
    public void iOpenProjectshareFolder(String path) {
        projectshare.goToPage(path);
    }

    @And("^I download Projectshare \"(.*)\" file into \"(.*)\"$")
    public void iDownloadProjectshareFileInto(String type, String path) throws Throwable {
        projectshare.downloadFileTo(path, type);
    }
}
