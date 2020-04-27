package com.netreveal.support.customExceptions.valueExceptions;

public class ValueNotFoundInDropdown extends RuntimeException {

    /**
     * 
     */
    private static final long serialVersionUID = 1L;

    public ValueNotFoundInDropdown(String message) {
        super("Value " + message + " could not be found in the dropdown ");
    }
}
