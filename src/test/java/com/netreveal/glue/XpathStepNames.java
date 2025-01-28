package com.netreveal.glue;

import com.netreveal.support.xptfgen.XpathGeneratorRegexParsers;
import com.netreveal.support.xptfgen.XptfGen;
import io.cucumber.java.en.When;

public class XpathStepNames {

    @When("^I generate message from \"(.*)\" and \"(.*)\" and save it to \"(.*)\"$")
    public void iGenerateMessageFromTemplateAndXpathsAndSaveItToOutput(String xpaths, String template, String output) {
        XptfGen xptfGen = new XptfGen();
        xptfGen.generateFromFiles(xpaths, template, output);
    }

    @When("^I read \"(.*)\" and \"(.*)\" and generate the \"(.*)\"$")
    public void iReadAndAndGenerateThe(String xpath, String regex, String xpaths) {
        XpathGeneratorRegexParsers xpathGeneratorRegexParsers = new XpathGeneratorRegexParsers();
        xpathGeneratorRegexParsers.generateXpathFiles(xpath, regex, xpaths);
    }
}
