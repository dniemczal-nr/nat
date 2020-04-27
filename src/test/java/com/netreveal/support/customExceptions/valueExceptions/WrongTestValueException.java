package com.netreveal.support.customExceptions.valueExceptions;

public class WrongTestValueException extends RuntimeException {

    /**
     * 
     */
    private static final long serialVersionUID = 1L;

    public WrongTestValueException(String message) {
        super("Change value in feature file possible options are:\n" + message);
    }

}
