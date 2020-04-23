package com.netreveal.support.customExceptions;

public class NoPromptException extends RuntimeException {

    /**
     *
     */
    private static final long serialVersionUID = 1L;

    public NoPromptException(String message) {
        super("Prompt not found on " + message);
    }

}
