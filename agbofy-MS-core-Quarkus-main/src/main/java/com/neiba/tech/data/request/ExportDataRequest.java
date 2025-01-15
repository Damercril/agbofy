package com.neiba.tech.data.request;


import com.neiba.tech.data.enums.EXPORT_TYPE;
import jakarta.validation.constraints.NotNull;

public class ExportDataRequest {
    @NotNull
    public EXPORT_TYPE exportType;
    public Integer page;
    public Integer size;
    public String filter;
}
