package com.netreveal.support;

import com.util.ifs.CustomersFields;
import org.apache.commons.lang.RandomStringUtils;

public class CustomerBatchGenerator extends BaseBatchGenerator {
    public CustomerBatchGenerator(String template) {
        super(template);
    }

    public void editFieldBySMName(String smName, String value) {
        try {
            CustomersFields fields = CustomersFields.valueOf(smName.toUpperCase());
            editField(fields.getValue(), value);
            System.out.println(String.format("{0}:{1} value added to the customer", smName, value));
        } catch (IllegalArgumentException e) {
            System.out.println("Not a valid services manager name, exiting the test... ");
            e.printStackTrace();
        }
    }

    public void resetFields() {
        listOfFields = this.ifsTemplate.split("\\|");
    }

    public void randomiseIdAndName() {
        CustomersFields field1 = CustomersFields.CUSTOMERSOURCEUNIQUEID;
        CustomersFields field2 = CustomersFields.CUSTOMERSOURCEREFID;
        CustomersFields field3 = CustomersFields.CUSTOMERNAME;
        String id = RandomStringUtils.randomAlphanumeric(16);
        editField(field1.getValue() - 1, id);
        editField(field2.getValue() - 1, id);
        editField(field3.getValue() - 1, id);
    }

    public void pseudoRandomiseIdAndName(String prefix) {
        CustomersFields field1 = CustomersFields.CUSTOMERSOURCEUNIQUEID;
        CustomersFields field2 = CustomersFields.CUSTOMERSOURCEREFID;
        CustomersFields field3 = CustomersFields.CUSTOMERNAME;
        String id = RandomStringUtils.randomAlphanumeric(16);
        editField(field1.getValue() - 1, prefix + id);
        editField(field2.getValue() - 1, prefix + id);
        editField(field3.getValue() - 1, prefix + id);
    }
}
