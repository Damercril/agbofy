package com.neiba.tech.core.exceptions;

public class DataAlreadyExistException extends Exception{
    public DataAlreadyExistException(String enregistrementExistant) {
        super(enregistrementExistant);
    }

    public DataAlreadyExistException() {
        super("Enregistrement existant");
    }
}
