package com.neiba.tech.services;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import com.neiba.tech.core.config.AppConfig;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.apache.commons.io.IOUtils;
import org.apache.tika.Tika;
import org.jboss.resteasy.reactive.multipart.FileUpload;
import org.jetbrains.annotations.NotNull;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.List;
import java.util.Map;

@ApplicationScoped
public class CloudFileService  {

    @Inject
    AppConfig appConfig;


    @NotNull
    public String extractImage(FileUpload body, String folder) throws Exception {
        java.nio.file.Path path = body.uploadedFile();

        InputStream inputStream = new FileInputStream(path.toFile());
        //writeFile(inputStream, fileName);

        byte[] bytes = IOUtils.toByteArray(inputStream);
        List<String> validateMimes = List.of(new String[]{"image/png", "image/jpeg", "image/jpg", "image/gif"});

        String fileName = body.fileName();

        // check file extensions
        Tika tika = new Tika();
        String mimeType = tika.detect(bytes, fileName);
        // Validate mime
        if (!validateMimes.contains(mimeType)) {
            throw new Exception("Format non supporté");
        }
        Cloudinary cloudinary = new Cloudinary(ObjectUtils.asMap("cloud_name", appConfig.cloudinary().cloudName(), "api_key", appConfig.cloudinary().apiKey(), "api_secret", appConfig.cloudinary().apiSecret(), "secure", true));
        Map uploadResult = cloudinary.uploader().upload(bytes, ObjectUtils.asMap("folder", appConfig.cloudinary().folder() + "/" + folder));

       // CloudFile cloudFile = new CloudFile();
       // cloudFile.setBytes(Double.parseDouble(uploadResult.get("bytes").toString()));
       // cloudFile.setSecureURL(uploadResult.get("secure_url").toString());
       // cloudFile.setPublicID(uploadResult.get("public_id").toString());
       // cloudFile.setUrl(uploadResult.get("url").toString());
       // cloudFile.setMimetype(uploadResult.get("resource_type").toString());
       // cloudFile.setFormat(uploadResult.get("format").toString());
       // cloudFile.setResourceType(uploadResult.get("resource_type").toString());
       // cloudFile.setHeight(Double.parseDouble(uploadResult.get("height").toString()));
       // cloudFile.setWidth(Double.parseDouble(uploadResult.get("width").toString()));
       // cloudFile.setId(this.createOne(cloudFile));
        return uploadResult.get("secure_url").toString();
    }


    @NotNull
    public void destroy(String identifier) throws Exception {
        Cloudinary cloudinary = new Cloudinary(ObjectUtils.asMap("cloud_name", appConfig.cloudinary().cloudName(), "api_key", appConfig.cloudinary().apiKey(), "api_secret", appConfig.cloudinary().apiSecret(), "secure", true));
        Map destroyResult = cloudinary.uploader().destroy(identifier, ObjectUtils.asMap());
        System.out.println(destroyResult);
    }
}
