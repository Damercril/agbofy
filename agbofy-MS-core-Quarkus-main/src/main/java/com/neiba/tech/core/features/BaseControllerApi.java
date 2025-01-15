package com.neiba.tech.core.features;


import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.json.JsonMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import com.neiba.tech.core.commons.CSVHelper;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.enums.EXPORT_TYPE;
import com.neiba.tech.data.models.BaseEntityModel;
import com.neiba.tech.data.request.ExportDataRequest;
import com.neiba.tech.data.request.IllustrationRequest;
import com.neiba.tech.services.CloudFileService;
import jakarta.inject.Inject;
import jakarta.transaction.Transactional;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.jboss.resteasy.reactive.RestPath;
import org.jboss.resteasy.reactive.RestQuery;

import javax.annotation.security.RolesAllowed;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.lang.reflect.Field;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.time.Instant;
import java.util.*;
import java.util.stream.Collectors;

public abstract class BaseControllerApi<T extends BaseCrudService> {

    @Inject
    T serviceImpl;
    @Inject
    CloudFileService cloudFileService;
    @Inject
    AppConfig appConfig;


    @PUT
    @Operation(summary = "Permet de mettre un enregistrement offline ( isActive à false ) ... Met aussi a jour <<lastUpdated>>")
    @Path(value = "/off/{id}")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response putOfflineById(@RestPath("id") String id) {
        serviceImpl.putOffline(id);
        ApiResponse<Object> res = new ApiResponse<>();
        res.setStatusCode(200);
        res.setStatusMessage("ok");
        res.setData(serviceImpl.getOne(id));
        return Response.status(200).entity(res).build();
    }

    @PUT
    @Path(value = "/on/{id}")
    @Operation(summary = "Permet de mettre un enregistrement onLine ( isActive à true ) ... Met aussi a jour <<lastUpdated>>")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response putOnlineById(@RestPath("id") String id) {
        serviceImpl.putOnline(id);
        ApiResponse<Map> res = new ApiResponse<>();
        res.setStatusCode(200);
        res.setStatusMessage("ok");
        return Response.status(200).entity(res).build();
    }

    @Path(value = "/remove-bulk")
    @DELETE
    @Operation(summary = "Permet de supprimer un ensemble  d'enregistrements")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response removeBulk(List<String> payload) {


        ApiResponse<Object> res = new ApiResponse<>();

        Map<Object, Object> mapData = new HashMap<>();
        for (String id : payload) {
            Map dto = serviceImpl.getOne(id);
            if (dto == null) {

                mapData.put(id, "Not found");
            } else {
                serviceImpl.deleteOne(id);
                mapData.put(id, "Delete successful");
            }
        }
        res.setStatusCode(200);
        res.setStatusMessage("Delete successful");

        return Response.status(200).entity(res).build();
    }

    //@PreAuthorize("hasRole('MASTER')")
    @Path(value = "/all")
    @GET
    @Operation(summary = "Récupère la liste de tous les éléments", description = "La liste de tous les éléments ")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response findAll(@RestQuery("limit") Integer limit, @RestQuery("page") Integer page, @RestQuery("filter") String filter, @RestQuery("orderBy") String orderBy, @RestQuery("orderType") String orderType) {

        page = page == null ? 1 : page;
        limit = limit == null ? 100 : limit;
        filter = filter == null ? "" : filter;

        ApiResponse<List<Object>> res = serviceImpl.getAll(filter, limit, page, orderBy, orderType);
        res.setStatusCode(200);
        res.setStatusMessage("Ok");
        return Response.status(200).entity(res).build();
    }


    @Path(value = "/trash/all")
    @GET
    @Operation(summary = "Récupère la liste de tous les éléments supprimés", description = "La liste de tous les éléments supprimés")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response findAllTrash(@RestQuery("limit") Integer limit, @RestQuery("page") Integer page, @RestQuery("filter") String filter, @RestQuery("orderBy") String orderBy, @RestQuery("orderType") String orderType) {

        page = page == null ? 1 : page;
        limit = limit == null ? 100 : limit;
        filter = filter == null ? "" : filter;

        ApiResponse<List<Object>> res = serviceImpl.getAllTrash(filter, limit, page, orderBy, orderType);
        res.setStatusCode(200);
        res.setStatusMessage("Ok");
        return Response.status(200).entity(res).build();
    }

    @Path(value = "/one/{id}")
    @GET
    @Operation(summary = "Récupère un élément à partir de son ID")
    public Response findById(@RestPath("id") String id) {
        Map dto = serviceImpl.getOne(id);
        ApiResponse<Map> res = new ApiResponse<>();

        if (dto == null) {
            res.setStatusCode(700);
            res.setStatusMessage("Not found");
        } else {
            res.setStatusCode(200);
            res.setStatusMessage("Found ");
            res.setData(dto);
        }
        return Response.status(200).entity(res).build();
    }

    @Path(value = "/{id}")
    @DELETE
    @Operation(summary = "Supprimer un élément à partir de son ID")
    public Response deleteOne(@RestPath("id") String id) {

        ApiResponse<Map> res = new ApiResponse<>();


        Map dto = serviceImpl.getOne(id);
        if (dto == null) {
            res.setStatusCode(700);
            res.setStatusMessage("Deletion fail");
        } else {
            res.setStatusCode(200);
            serviceImpl.deleteOne(id);
            res.setStatusMessage("Delete successful");
        }
        res.setData(null);
        return Response.status(200).entity(res).build();
    }


    @Path(value = "/active/{id}/{state}")
    @Operation(summary = "Permet de changer l'etat ( isActive ?) d'un enregistrement ( isActive à true ou à false ) ... Met aussi a jour <<lastUpdated>>")
    public Response activeOne(@RestPath("id") String id, @RestPath("state") int state) {

        ApiResponse<Map> res = new ApiResponse<>();


        Map dto = serviceImpl.getOne(id);
        if (dto == null) {
            res.setStatusCode(700);
            res.setStatusMessage("State changing fail");
        } else {
            res.setStatusCode(200);
            Map<Object, Object> mapUpdateData = new HashMap<>();
            mapUpdateData.put("isActive", state == 1);
            Map result = serviceImpl.updateOne(id, mapUpdateData);
            res.setData(result);
            res.setStatusMessage("State changing successful");
        }

        return Response.status(200).entity(res).build();
    }

    //@PreAuthorize("hasRole('MASTER')")
    /*@Path(value = "/all-filter-column")
    @Operation(summary = "Récupère la liste de tous les éléments",
            description = "La liste de tous les éléments ")
    @ApiImplicitParams({
            @ApiImplicitParam(name = "page", value = "Le numéro de la page", defaultValue = "1", required = false, dataType = "String", paramType = "query"),
            @ApiImplicitParam(name = "limit", value = "La limite d'éléments retournés par requête", defaultValue = "100", required = false, dataType = "String", paramType = "query"),
            @ApiImplicitParam(name = "filter", value = "Filtre de recherche", defaultValue = "", required = false, dataType = "String", paramType = "query"),
            @ApiImplicitParam(name = "filter_column", value = "La colonne du filtre de recherche", defaultValue = "", required = false, dataType = "String", paramType = "query")
    })
    @ApiResponses(value = {@ApiResponse(code = 200, message = "Api response", response = ResponseData.class)})
    public Response<ResponseData<List<Object>>> findAllWithFilterColumn(HttpServletRequest request) {

        int page = request.getParameterMap().containsKey("page") ? Integer.parseInt(request.getParameter("page")) : 1;
        int limit = request.getParameterMap().containsKey("limit") ? Integer.parseInt(request.getParameter("limit")) : 100;
        String filter = request.getParameterMap().containsKey("filter") ? request.getParameter("filter") : "";
        String filterColumn = request.getParameterMap().containsKey("filter_column") ? request.getParameter("filter_column") : "name";

        ResponseData<List<Object>> res = serviceImpl.getAllWithFilterColumn(filterColumn, filter, limit, page);
        res.setStatusCode(200);
        res.setStatusMessage("ok");
        return new Response(res, HttpStatus.OK);
    }

    //@PreAuthorize("hasRole('MASTER')")
    @Path(value = "/trash/all")
    @Operation(summary = "Récupère la liste de tous les éléments suprimés",
            description = "La liste de tous les éléments ")
    @ApiImplicitParams({
            @ApiImplicitParam(name = "page", value = "Le numéro de la page", defaultValue = "1", required = false, dataType = "String", paramType = "query"),
            @ApiImplicitParam(name = "limit", value = "La limite d'éléments retournés par requête", defaultValue = "100", required = false, dataType = "String", paramType = "query"),
            @ApiImplicitParam(name = "filter", value = "Filtre de recherche", defaultValue = "", required = false, dataType = "String", paramType = "query"),
            @ApiImplicitParam(name = "filter_column", value = "La colonne du filtre de recherche", defaultValue = "", required = false, dataType = "String", paramType = "query")
    })
    @ApiResponses(value = {@ApiResponse(code = 200, message = "Api response", response = ResponseData.class)})
    public Response<ResponseData<List<Object>>> findAllTrash(HttpServletRequest request) {

        int page = request.getParameterMap().containsKey("page") ? Integer.parseInt(request.getParameter("page")) : 1;
        int limit = request.getParameterMap().containsKey("limit") ? Integer.parseInt(request.getParameter("limit")) : 100;
        String filter = request.getParameterMap().containsKey("filter") ? request.getParameter("filter") : "";
        String filterColumn = request.getParameterMap().containsKey("filter_column") ? request.getParameter("filter_column") : "name";

        ResponseData<List<Object>> res = serviceImpl.getAllTrash(filterColumn, filter, limit, page);
        res.setStatusCode(200);
        res.setStatusMessage("ok");
        return new Response(res, HttpStatus.OK);
    }



    @Path(value = "/stats")
    public Response stats() {

        ResponseData<Map> res = new ResponseData<>();


        long total = serviceImpl.count();
        List stats = serviceImpl.statsCountByDate();

        res.setStatusCode(200);
        Map<Object, Object> data = new HashMap<>();
        data.put("total", total);
        data.put("stats", stats);
        res.setData(data);
        res.setStatusMessage("stats");


        return new Response(res, HttpStatus.OK);
    }*/

    @Path("upload-illustrator/{id}")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(summary = "Upload icon.", description = "Upload icon to link entry.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    @Transactional
    public Response uploadIllustrator(@PathParam("id") String entryId, IllustrationRequest body) throws Exception {
        ApiResponse<Object> response = new ApiResponse<>();
        try {
            if (serviceImpl.getTableDescriptor().singleMediaField() == null || serviceImpl.getTableDescriptor().singleMediaField().isEmpty()) {
                response.setStatusCode(452);
                response.setData(Map.of("id", entryId));
                response.setStatusMessage("Opération non supportée");
                return Response.status(200).entity(response).build();

            }

            BaseEntityModel entry = serviceImpl.getEntity(entryId);

            if (entry == null) {
                response.setStatusCode(422);
                response.setData(Map.of("id", entryId));
                response.setStatusMessage("Données invalides");
                return Response.status(200).entity(response).build();
            }

            String cloudFileUrl = cloudFileService.extractImage(body.image, serviceImpl.getTableName());

            serviceImpl.updateOne(entryId, Map.of(serviceImpl.getTableDescriptor().singleMediaField(), cloudFileUrl));

            response.setStatusCode(200);
            response.setStatusMessage("OPERATION_SUCCESSFUL");
            response.setData(entry);
        } catch (Exception exception) {
            exception.printStackTrace();
            response.setStatusCode(500);
            response.setStatusMessage(exception.getLocalizedMessage());
        }
        return Response.status(200).entity(response).build();
    }

    @Path("upload-multiple-illustrator/{id}")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(summary = "Upload icon.", description = "Upload icon to link entry.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    @Transactional
    public Response uploadMultipleIllustrator(@PathParam("id") String entryId, IllustrationRequest body) throws Exception {
        ApiResponse<Object> response = new ApiResponse<>();
        try {
            if (serviceImpl.getTableDescriptor().multiMediaFields() == null || serviceImpl.getTableDescriptor().multiMediaFields().isEmpty()) {
                response.setStatusCode(452);
                response.setData(Map.of("id", entryId));
                response.setStatusMessage("Opération non supportée");
                return Response.status(200).entity(response).build();
            }

            BaseEntityModel entry = serviceImpl.getEntity(entryId);

            if (entry == null) {
                response.setStatusCode(422);
                response.setData(Map.of("id", entryId));
                response.setStatusMessage("Données invalides");
                return Response.status(200).entity(response).build();
            }

            String cloudFileUrl = cloudFileService.extractImage(body.image, serviceImpl.getTableName());

            serviceImpl.updateOneColumnArray(entryId, serviceImpl.getTableDescriptor().multiMediaFields(), cloudFileUrl);

            response.setStatusCode(200);
            response.setStatusMessage("OPERATION_SUCCESSFUL");
            response.setData(entry);
        } catch (Exception exception) {
            exception.printStackTrace();
            response.setStatusCode(500);
            response.setStatusMessage(exception.getLocalizedMessage());
        }
        return Response.status(200).entity(response).build();
    }

    @Path(value = "/drop-down")
    @GET
    @Operation(summary = "Récupère la liste de tous les éléments", description = "La liste de tous les éléments ")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response dropDown(@RestQuery("limit") Integer limit, @RestQuery("page") Integer page, @RestQuery("filter") String filter) {
        page = page == null ? 1 : page;
        limit = limit == null ? 100 : limit;
        filter = filter == null ? "" : filter;
        ApiResponse<List<Object>> res = new ApiResponse();
        List<Object> data = serviceImpl.dropDown(filter, limit, page);
        res.setStatusCode(200);
        res.setStatusMessage("Ok");
        res.setData(data);
        return Response.status(200).entity(res).build();
    }

    @Path("export-data")
    @POST
    @RolesAllowed({"Admin"})
    @Produces(MediaType.APPLICATION_OCTET_STREAM)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Exportation", description = "Permet d'exporter les données d'un object")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response exportData(ExportDataRequest body) {
        ApiResponse<Map> response = new ApiResponse<>();
        try {
            Integer page = body.page == null ? 1 : body.page;
            Integer limit = body.size == null ? 999999999 : body.size;
            String filter = body.filter == null ? "" : body.filter;

            List<T> data = ((ApiResponse<Pagination<T>>) serviceImpl.getAll(filter, limit, page, null, null)).getData().getItems();

            System.out.println(data);
            String fileName = serviceImpl.tableName + "_" + (Instant.now().toEpochMilli());
            DateFormat df = new SimpleDateFormat("yyyy-MM-dd HH:mm a z");
            JsonMapper mapper = new JsonMapper();
            mapper.configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
            mapper.configure(DeserializationFeature.FAIL_ON_IGNORED_PROPERTIES, false);

            mapper.registerModule(new JavaTimeModule());
            mapper.setDateFormat(df);
            if (body.exportType == EXPORT_TYPE.JSON) {
                fileName += ".json";
                // return JSON file to stream


                String jsonData = mapper.writeValueAsString(data);
                try (ByteArrayOutputStream outputStream = new ByteArrayOutputStream()) {
                    // Write the JSON data to the output stream
                    outputStream.write(jsonData.getBytes());

                    // Get the bytes from the output stream
                    byte[] _data = outputStream.toByteArray();

                    return Response.ok(_data, MediaType.APPLICATION_OCTET_STREAM).header("content-disposition", "attachment; filename=" + fileName).build();
                } catch (IOException e) {
                    e.printStackTrace();
                    return Response.status(Response.Status.INTERNAL_SERVER_ERROR).build();
                }
            } else if (body.exportType == EXPORT_TYPE.CSV) {
                fileName += ".csv";
                // return CSV file to stream
                List<Map<String, Object>> listeDeMaps = new ArrayList<>();
                for (Object objet : data) {
                    // Utilisation de JsonMapper pour mapper l'objet vers un JsonNode
                    JsonNode jsonNode = mapper.valueToTree(objet);
                    // Convertir le JsonNode en Map<String, Object>
                    Map<String, Object> map = mapper.convertValue(jsonNode, Map.class);
                    // Ajouter la Map résultante à la liste
                    listeDeMaps.add(map);
                }

                Field[] _fields = serviceImpl.retrieveFields();
                ByteArrayInputStream outputStream = CSVHelper.exportMapToCsv(listeDeMaps, Arrays.stream(_fields).map(it -> it.getName()).toArray(String[]::new), Arrays.stream(_fields).map(it -> it.getName()).toArray(String[]::new));
                byte[] _data = outputStream.readAllBytes();

                return Response.ok(_data, MediaType.APPLICATION_OCTET_STREAM).header("content-disposition", "attachment; filename=" + fileName).build();
            } else if (body.exportType == EXPORT_TYPE.EXCEL) {
                fileName += ".xlsx";
                // return EXCEL file to stream
            } else if (body.exportType == EXPORT_TYPE.PDF) {
                fileName += ".pdf";
                // return PDF file to stream
            } else if (body.exportType == EXPORT_TYPE.XML) {
                fileName += ".xml";
                // return XML file to stream
            } else {

            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return Response.status(200).entity(response).build();
    }

    @Path("meta-data")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @RolesAllowed({"Admin"})
    @Operation(summary = "Meta description", description = "Permet de retourner les meta description d'un object")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response metaDescription() {
        Field[] _fields = serviceImpl.retrieveFields();
        List<Map<String, Object>> fields = Arrays.stream(_fields).map(it -> {
            Map<String, Object> map = new HashMap<>();
            map.put("name", it.getName());
            map.put("type", it.getType().getSimpleName());
            if (it.getType().toString().contains("com.kidimi.data.models.")) {
                map.put("_object", getDesc(it.getType()));
            }

            return map;
        }).collect(Collectors.toList());
        ApiResponse<Object> res = new ApiResponse();
        res.setStatusCode(200);
        res.setStatusMessage("Ok");
        res.setData(fields);
        return Response.status(200).entity(res).build();
    }

    private Object getDesc(Class<?> type) {
        System.out.println(type);
        if (type.toString().contains("com.neiba.tech.data.models.")) {
            try {
                Field[] _fields = BaseCrudService.getAllFields(type);
                List<Map<String, Object>> fields = Arrays.stream(_fields).map(it -> {
                    Map<String, Object> map = new HashMap<>();
                    map.put("name", it.getName());
                    map.put("type", it.getType().getSimpleName());
                    return map;
                }).collect(Collectors.toList());
                return fields;
            } catch (Exception e) {
                return null;
            }
        }
        return null;
    }
}
