package com.netreveal.generic.cucumber;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;


public class Launch {
    private int internalNo;
    private String startDate;
    private String endDate;
    private Result status = Result.Passed;
    private int passedFeaturesNo = 0;
    private int failedFeaturesNo = 0;
    private int passedScenariosNo = 0;
    private int failedScenariosNo = 0;
    private List<Feature> features = new ArrayList<>();

    public Launch() {
    }

    public void addFeature(Feature feature) {
        features.add(feature);
    }

    public List<Feature> getFeatures() {
        return features;
    }

    public void setFeatures(List<Feature> features) {
        this.features = features;
    }


    public Launch(int internalBuildNo) {
        this.internalNo = internalBuildNo;
        this.startDate = new SimpleDateFormat("yyyy.MM.dd HH.mm.ss").format(new Date());
    }

    /**
     * It searches for WLM alert related to the message with gien ID.
     * If found it, the alert ID is stored in the ALERT_IDENTIFIER variable in the replacement container
     * and alert details are opened.
     * If not the step and scenario fail
     *
     * @throws Throwable exception
     */
    public int getInternalNo() {
        return internalNo;
    }

    public void setInternalNo(int internalNo) {
        this.internalNo = internalNo;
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

    public int getPassedFeaturesNo() {
        return passedFeaturesNo;
    }

    public void setPassedFeaturesNo(int passedFeaturesNo) {
        this.passedFeaturesNo = passedFeaturesNo;
    }

    public int getFailedFeaturesNo() {
        return failedFeaturesNo;
    }

    public void setFailedFeaturesNo(int failedFeaturesNo) {
        this.failedFeaturesNo = failedFeaturesNo;
    }

    public void increasePassedNo() {
        this.passedFeaturesNo++;
    }

    public void increaseFailedNo() {
        this.failedFeaturesNo++;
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

    public void increasePassedScenariosNo() {
        this.passedScenariosNo++;
    }

    public void increaseFailedScenariosNo() {
        this.failedScenariosNo++;
    }

    @Override
    public String toString() {
        return "Launch{"
                + "internalNo='" + internalNo + "'"
                + ", date='" + startDate + "'"
                + ", status='" + status + "'"
                + "}";
    }

    @Override
    public int hashCode() {
        int result = internalNo;
        result = 31 * result + (getStartDate() != null ? getStartDate().hashCode() : 0);
        result = 31 * result + getPassedFeaturesNo();
        result = 31 * result + getFailedFeaturesNo();
        return result;
    }


    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (o == null || getClass() != o.getClass()) {
            return false;
        }

        Launch launch = (Launch) o;

        if (getInternalNo() != launch.getInternalNo()) {
            return false;
        }

        return true;
    }
}
