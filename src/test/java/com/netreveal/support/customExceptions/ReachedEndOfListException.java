package com.netreveal.support.customExceptions;

public class ReachedEndOfListException extends RuntimeException {

    /**
     *
     */
    private static final long serialVersionUID = 1L;

    public ReachedEndOfListException(String message) {
        super("Could not found next element on page " + message + "\n");
    }

}
