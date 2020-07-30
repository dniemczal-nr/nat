package com.netreveal.generic.cucumber;

import gherkin.pickles.PickleTag;

import java.util.ArrayList;
import java.util.List;

public class Scenario {
    private String scenarioId;
    private String name;
    private String priority;
    private String startDate;
    private String duration;
    private Result status = Result.Passed;
    private int passedStepsNo = 0;
    private int failedStepsNo = 0;
    private int skippedStepsNo = 0;
    private String errorScreenshotName;
    private List<Step> steps = new ArrayList<>();
    private List<String> tags = new ArrayList<>();
    private List<String> jiras = new ArrayList<>();

    public Scenario() {

    }

    public Scenario(String name,String startDate) {
        this.name = name;
        this.startDate = startDate;
    }

    public String getScenarioId() {
        return scenarioId;
    }

    public void setScenarioId(String scenarioId) {
        this.scenarioId = scenarioId;
    }
    

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }

    public void setStartDate(String startDate) {
        this.startDate = startDate;
    }

    public String getStartDate() {
        return startDate;
    }

    public Result getStatus() {
        return status;
    }

    public void setStatus(Result status) {
        this.status = status;
    }

    public int getPassedStepsNo() {
        return passedStepsNo;
    }

    public void setPassedStepsNo(int passedStepsNo) {
        this.passedStepsNo = passedStepsNo;
    }

    public int getFailedStepsNo() {
        return failedStepsNo;
    }

    public void setFailedStepsNo(int failedStepsNo) {
        this.failedStepsNo = failedStepsNo;
    }

    public List<Step> getSteps() {
        return steps;
    }

    public void setSteps(List<Step> steps) {
        this.steps = steps;
    }

    public void addStep(Step step) {
        steps.add(step);
    }

    public int getSkippedStepsNo() {
        return skippedStepsNo;
    }

    public void setSkippedStepsNo(int skippedStepsNo) {
        this.skippedStepsNo = skippedStepsNo;
    }

    public void increasePassedNo() {
        this.passedStepsNo++;
    }

    public void increaseFailedNo() {
        this.failedStepsNo++;
    }

    public void increaseSkippedNo() {
        this.skippedStepsNo++;
    }

    public List<String> getTags() {
        return tags;
    }

    public void setTags(List<String> tags) {
        this.tags = tags;
    }

    /**
     * It searches for WLM alert related to the message with gien ID.
     * If found it, the alert ID is stored in the ALERT_IDENTIFIER variable in the replacement container
     * and alert details are opened.
     * If not the step and scenario fail
     *
     * @param tags list of tags
     */
    public void handleTags(List<PickleTag> tags) {
        for (PickleTag tag : tags) {
            String tagName = tag.getName();
            if (tagName.matches("^@DNBPLATMIG.*$")) {
                for (String jira : tagName.substring(1).split(",")) {
                    addJira(jira);
                }
            } else if (tagName.matches("@P[1-3]")) {
                setPriority(tagName.substring(1));
            } else {
                addTag(tagName);
            }
        }
    }

    public String getErrorScreenshotName() {
        return errorScreenshotName;
    }

    public void setErrorScreenshotName(String errorScreenshotName) {
        this.errorScreenshotName = errorScreenshotName;
    }

    public void addTag(String tag) {
        this.tags.add(tag);
    }

    public List<String> getJiras() {
        return jiras;
    }

    public void setJiras(List<String> jiras) {
        this.jiras = jiras;
    }

    public void addJira(String jira) {
        this.jiras.add(jira);
    }

    public String getPriority() {
        return priority;
    }

    public void setPriority(String priority) {
        this.priority = priority;
    }

    @Override
    public int hashCode() {
        int result = getName() != null ? getName().hashCode() : 0;
        for (Step step : steps) {
            result = 31 * result +  step.getName().hashCode();
        }
        return result;
    }

    @Override
    public boolean equals(Object obj) {
        return super.equals(obj);
    }

    @Override
    public String toString() {
        return "Feature{"
                + "name='" + name + "'"
                + ", date='" + startDate + "'"
                + ", status='" + status + "'"
                + "}";
    }
}
