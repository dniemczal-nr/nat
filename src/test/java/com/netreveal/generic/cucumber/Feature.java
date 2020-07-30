package com.netreveal.generic.cucumber;

import java.util.ArrayList;
import java.util.List;


public class Feature {
    private String featureId;
    private String name;
    private String startDate;
    private String endDate;
    private Result status = Result.Passed;
    private int passedScenariosNo = 0;
    private int failedScenariosNo = 0;
    private List<Scenario> scenarios = new ArrayList<>();
    private List<String> tags = new ArrayList<>();

    public Feature() {

    }

    public Feature(String featureId, String name, String startTime) {
        this.featureId = featureId;
        this.name = name;
        this.startDate = startTime;
    }

    public String getFeatureId() {
        return featureId;
    }

    public void setFeatureId(String featureId) {
        this.featureId = featureId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getStartDate() {
        return startDate;
    }

    public void setStartDate(String startDate) {
        this.startDate = startDate;
    }

    public String getEndDate() {
        return endDate;
    }

    public void setEndDate(String endDate) {
        this.endDate = endDate;
    }

    public Result getStatus() {
        return status;
    }

    public void setStatus(Result status) {
        this.status = status;
    }

    public int getPassedScenariosNo() {
        return passedScenariosNo;
    }

    public void setPassedScenariosNo(int passedScenariosNo) {
        this.passedScenariosNo = passedScenariosNo;
    }

    public int getFailedScenariosNo() {
        return failedScenariosNo;
    }

    public void setFailedScenariosNo(int failedScenariosNo) {
        this.failedScenariosNo = failedScenariosNo;
    }

    public List<Scenario> getScenarios() {
        return scenarios;
    }

    public void setScenarios(List<Scenario> scenarios) {
        this.scenarios = scenarios;
    }

    public void addScenario(Scenario scenario) {
        this.scenarios.add(scenario);
    }

    public void increasePassedNo() {
        this.passedScenariosNo++;
    }

    public void increaseFailedNo() {
        this.failedScenariosNo++;
    }

    public List<String> getTags() {
        return tags;
    }

    public void setTags(List<String> tags) {
        this.tags = tags;
    }

    public void addTag(String tag) {
        this.tags.add(tag);
    }

    @Override
    public String toString() {
        return "Feature{"
                + "name='" + name + "'"
                + ", startDate='" + startDate + "'"
                + ", status='" + status + "'"
                + "}";
    }

    @Override
    public int hashCode() {
        return super.hashCode();
    }

    @Override
    public boolean equals(Object obj) {
        return super.equals(obj);
    }
}
