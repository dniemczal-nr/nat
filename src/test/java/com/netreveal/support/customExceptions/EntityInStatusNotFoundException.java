package com.netreveal.support.customExceptions;

public class EntityInStatusNotFoundException extends RuntimeException {

    /**
     *
     */
    private static final long serialVersionUID = 1L;

    public EntityInStatusNotFoundException(String message) {
        super("Could not find entity in status: " + message + " in value list \n");
    }

}
