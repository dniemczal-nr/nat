package com.netreveal.support.customExceptions.valueExceptions;

public class ValueNotFoundException extends RuntimeException {

    /**
     *
     */
    private static final long serialVersionUID = 1L;

    public ValueNotFoundException(String message) {
        super("Could not find value: " + message + " in value list \n");
    }

    public ValueNotFoundException() {
        super("Could not find value in value list \n");
    }

}
