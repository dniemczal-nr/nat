package com.netreveal.support.batchgen;

import com.netreveal.support.CommonDataHolder;
import com.util.ifs.CustomersFields;
import org.apache.commons.lang.RandomStringUtils;

public final class CustomerBatchGenerator extends BaseBatchGenerator {
    public CustomerBatchGenerator(String template) {
        super(template);
    }

    public void editFieldBySMName(String smName, String value) {
        try {
            CustomersFields fields = CustomersFields.valueOf(smName.toUpperCase());
            editField(fields.getValue(), value);
            System.out.printf("%s:%s value added to the customer%n", smName, value);
        } catch (IllegalArgumentException e) {
            System.out.println("Not a valid services manager name, exiting the test... ");
            e.printStackTrace();
        }
    }

    public void resetFields() {
        listOfFields = this.ifsTemplate.split("\\|");
    }

    public void randomiseIdAndName() {
        String id = RandomStringUtils.randomAlphanumeric(16);
        CommonDataHolder.getInstance().setCustomerId(id);
        CustomersFields field1 = CustomersFields.CUSTOMERSOURCEUNIQUEID;
        editField(field1.getValue() - 1, id);
        CustomersFields field2 = CustomersFields.CUSTOMERSOURCEREFID;
        editField(field2.getValue() - 1, id);
        CustomersFields field3 = CustomersFields.CUSTOMERNAME;
        editField(field3.getValue() - 1, id);
    }

    public void pseudoRandomiseIdAndName(String prefix) {
        CustomersFields field1 = CustomersFields.CUSTOMERSOURCEUNIQUEID;
        CustomersFields field2 = CustomersFields.CUSTOMERSOURCEREFID;
        CustomersFields field3 = CustomersFields.CUSTOMERNAME;
        String id = prefix + RandomStringUtils.randomAlphanumeric(16);
        editField(field1.getValue(), id);
        editField(field2.getValue(), id);
        editField(field3.getValue(), id);
        CommonDataHolder.getInstance().setCustomerId(id);
    }

    public void randomizeIds(String prefix) {
        CustomersFields field1 = CustomersFields.CUSTOMERSOURCEUNIQUEID;
        CustomersFields field2 = CustomersFields.CUSTOMERSOURCEREFID;
        String id = prefix + RandomStringUtils.randomAlphanumeric(16);
        editField(field1.getValue(), id);
        editField(field2.getValue(), id);
        CommonDataHolder.getInstance().setCustomerId(id);
    }
}
