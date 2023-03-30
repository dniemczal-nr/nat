package com.netreveal.glue;

import io.cucumber.java.en.And;

public class HelpStepDefs  {

    // ----------- JIRA METHODS -----------
    /**
     * Those methods are used, when was created another issue regards our test scenario i.e. there was a typo in
     * the checked value
     */
    @And("^I run test for following jira stories: \"([^\"]*)\"$")
    public void iRunTestForFollowingJiraStories(String jiras) throws Throwable {
    }

    @And("^I clear step specific jiras$")
    public void iClearStepSpecificJiraStories() throws Throwable {
    }
}
