package com.neiba.tech.core.commons;


import java.io.File;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

public class ArchivingHelper implements IArchive {
    private Integer MAX_FILE_IN_FOLDER = 100;

    @Override
    public String getCurrentPath(String serverFolder) {

        String basePath = serverFolder + File.separator + getCurrentBaseDir();

        File directory = new File(basePath);
        if (!directory.exists()) {
            directory.mkdirs();
        }
        int currentFoderNum = 0;
        if (directory.isDirectory()) {
            List<String> folders = Arrays.stream(directory.list()).sorted(String::compareTo).collect(Collectors.toList());
            Collections.reverse(folders);
            for (String folder :
                    folders) {
                System.out.println(folder);
                try {
                    currentFoderNum = Integer.parseInt(folder);
                    break;
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
            if (currentFoderNum == 0) {
                currentFoderNum = 1;
            } else {
                // count content
                File folder = new File(basePath + File.separator + currentFoderNum);
                currentFoderNum += Arrays.stream(folder.list()).count() >= MAX_FILE_IN_FOLDER ? 1 : 0;
            }
        }


        // Creation de l'aborescence
        File folder = new File(basePath + File.separator + currentFoderNum);
        if (!folder.exists()) {
            folder.mkdirs();
        }
        return basePath + File.separator + currentFoderNum;
    }


    private Boolean createSubFolder(String baseDir) {
        return null;
    }
}
