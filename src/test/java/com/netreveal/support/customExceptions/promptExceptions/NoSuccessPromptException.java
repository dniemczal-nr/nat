package com.netreveal.support.customExceptions.promptExceptions;

public class NoSuccessPromptException extends RuntimeException {

    /**
     * 
     */
    private static final long serialVersionUID = 1L;

    public NoSuccessPromptException(String message) {
        super("Success prompt not found on " + message);
    }

}
