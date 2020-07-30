package com.netreveal.generic.cucumber;

import java.util.HashSet;
import java.util.Set;

public class Step {
    private String name;
    private String startDate;
    private String errorMessage;
    private String duration;
    private Result status = Result.Passed;

    public Set<String> getJiras() {
        return jiras;
    }

    public void setJiras(Set<String> jiras) {
        this.jiras = jiras;
    }

    private Set<String> jiras = new HashSet<>();

    public Step() {
    }

    public Step(String name) {
        this.name = name;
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

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }

    public Result getStatus() {
        return status;
    }

    public void setStatus(Result status) {
        this.status = status;
    }

    public String getErrorMessage() {
        return errorMessage;
    }

    public void setErrorMessage(String errorMessage) {
        this.errorMessage = errorMessage;
    }
}
