package com.neiba.tech.core.commons;


import org.apache.commons.csv.CSVFormat;
import org.apache.commons.csv.CSVPrinter;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;


public class CSVHelper {
    public static ByteArrayInputStream exportMapToCsv(List<Map<String, Object>> objectList, String[] props, String[] head) {
        assert props.length == head.length;
        final CSVFormat format = CSVFormat.DEFAULT.
                withHeader(head);
        try (
                ByteArrayOutputStream out = new ByteArrayOutputStream();
                CSVPrinter csvPrinter =
                        new CSVPrinter(new PrintWriter(out), format);) {
            for (Map<String, Object> emp : objectList) {
                List<String> data = Arrays.stream(props).map(
                        s -> emp.get(s) == null ? "" : emp.get(s).toString()
                ).collect(Collectors.toList());
                csvPrinter.printRecord(data);
            }
            csvPrinter.flush();
            return new ByteArrayInputStream(out.toByteArray());
        } catch (IOException e) {
            throw new RuntimeException("fail to import data to CSV file: "
                    + e.getMessage());
        }
    }

}
