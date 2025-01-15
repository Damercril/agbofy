package com.neiba.tech.core.noSql;


import com.fasterxml.jackson.databind.ObjectMapper;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.core.commons.PrettyPrinter;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.data.LocalizedString;
import com.neiba.tech.data.Price;
import com.neiba.tech.data.enums.LANGUAGE;
import com.neiba.tech.data.models.*;
import com.neiba.tech.data.models.security.Permission;
import com.neiba.tech.data.models.security.Profile;
import com.neiba.tech.services.*;
import com.rethinkdb.net.Connection;
import com.rethinkdb.net.Result;
import io.quarkus.runtime.StartupEvent;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.enterprise.event.Observes;
import jakarta.inject.Inject;
import org.reflections.Reflections;

import javax.annotation.PostConstruct;
import java.io.File;
import java.io.IOException;
import java.util.*;
import java.util.stream.Collectors;

import static com.rethinkdb.RethinkDB.r;
import static java.lang.System.out;

@ApplicationScoped
public class RethinkDbConfigurationService {

    private RethinkDBConnectionFactory rethinkDBConnectionFactory;

    @Inject
    AppConfig appConfig;
    @Inject
    UserAdminService adminService;
    @Inject
    ProfileService profileService;
    @Inject
    PermissionService permissionService;
    @Inject
    FeatureService featureService;
    @Inject
    OfferTypeService offerTypeService;
    @Inject
    OfferService offerService;

    @Inject
    ConfigurationService configurationService;

    @PostConstruct
    void onConstructed() {
        System.out.println("@RethinkDbConfigurationService constructed");
        // //Sentry.captureMessage("@RethinkDbConfigurationService constructed :  time = " + new Date().toString());
        //
    }

    void onStart(@Observes StartupEvent ev) {
        rethinkDBConnectionFactory = new RethinkDBConnectionFactory(appConfig.rethinkDb().address(), appConfig.rethinkDb().port(), appConfig.rethinkDb().user(), appConfig.rethinkDb().password().isPresent() ? appConfig.rethinkDb().password().get() : "");
        this.initNoSqlStorage();
    }

    public Connection getConnection() {
        return rethinkDBConnectionFactory.createConnection();
    }


    private void initNoSqlStorage() {
        // //Sentry.captureMessage("initNoSqlStorage :  time = " + new Date().toString());
        String dbName = appConfig.rethinkDb().name();


        Reflections reflections = new Reflections("com.neiba.tech.data.models");
        Set<Class<?>> pathAnnotatedClasses = reflections.getTypesAnnotatedWith(RethinkTable.class);


        Connection connection = this.getConnection();

        Result<Object> dbList = r.dbList().run(connection);
        List<String> listeDataBase = (List<String>) dbList.first();
        if (!listeDataBase.contains(dbName)) {
            r.dbCreate(dbName).run(connection);
        }
        Result<Object> tables = r.db(dbName).tableList().run(connection);
        List<String> listeTables = (List<String>) tables.first();


        List<String> analyseTables = new ArrayList<>();


        String[][] lines = new String[pathAnnotatedClasses.size() + 1][3];
        lines[0] = new String[]{"Table name", "Index", "MediaField"};

        // prettyPrinter
        for (Class entity : pathAnnotatedClasses) {
            RethinkTable rethinkTable = (RethinkTable) entity.getAnnotation(RethinkTable.class);
            String tableName = rethinkTable.tableName();
            analyseTables.add(tableName);
            if (!listeTables.contains(tableName)) {
                r.db(dbName).tableCreate(tableName).run(connection);
                //r.db(dbName).table(tableName).indexCreate("id").run(connection);
                r.db(dbName).table(tableName).indexCreate("createdAt").run(connection);
            }
            lines[analyseTables.size()] = new String[]{tableName, null, rethinkTable.singleMediaField()};
        }


        final PrettyPrinter printer = new PrettyPrinter(out);
        printer.print(lines);
        //.indexCreate("reservedById").run(connection);
        for (String listeTable : listeTables) {
            if (!analyseTables.contains(listeTable)) {
                r.db(dbName).tableDrop(listeTable).run(connection);
            }
        }

        // create root admins


        try {
            runSeed();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }


    }

    private void runSeed() throws Exception {
        // //Sentry.captureMessage("runSeed :  time = " + new Date().toString());
        runSecuritySeed();
        runFeaturesSeed();
    }

    private void runFeaturesSeed() {
        try {
            List<Feature> features = new ArrayList<>();
            features.add(new Feature("0x4D414E4147455F43415445474F52594553", // hexa code MANAGE_CATALOG = 0x4D414E4147455F43415445474F52594553
                    new LocalizedString(LANGUAGE.FR, "Gestion du catalogue"),
                    new LocalizedString(LANGUAGE.FR, "Gestion du catalogue")));

            features.add(new Feature("0x4D414E4147455F4F5244455253", // hexa code MANAGE_ORDERS = 0x4D414E4147455F4F5244455253
                    new LocalizedString(LANGUAGE.FR, "Gestion des commandes"),
                    new LocalizedString(LANGUAGE.FR, "Gestion des commandes")));

            features.add(new Feature("0x4D414E4147455F4D554C54495F53484F50", // hexa code MANAGE_MULTI_SHOP = 0x4D414E4147455F4D554C54495F53484F50
                    new LocalizedString(LANGUAGE.FR, "Gestion de plusieurs boutiques"),
                    new LocalizedString(LANGUAGE.FR, "Gestion de plusieurs boutiques")));

            features.add(new Feature("0x4D414E4147455F4D554C54495F44454C495652595F4D414E", // hexa code MANAGE_MULTI_DELIVERY_MAN = 0x4D414E4147455F4D554C54495F44454C495652595F4D414E
                    new LocalizedString(LANGUAGE.FR, "Gestion de plusieurs livreurs"),
                    new LocalizedString(LANGUAGE.FR, "Gestion de plusieurs livreurs")));

            // Categories
            features.add(new Feature("0x4D414E4147455F43415445474F52594553", // hexa code MANAGE_CATEGORIES = 0x4D414E4147455F43415445474F52594553
                    new LocalizedString(LANGUAGE.FR, "Gestion des catégories"),
                    new LocalizedString(LANGUAGE.FR, "Gestion des catégories")));

            // MANAGE OPEN HOURS
            features.add(new Feature("0x4D414E4147455F4F50454E5F485F4F555253", // hexa code MANAGE_OPEN_HOURS = 0x4D414E4147455F4F50454E5F485F4F555253
                    new LocalizedString(LANGUAGE.FR, "Gestion des horaires d'ouverture"),
                    new LocalizedString(LANGUAGE.FR, "Gestion des horaires d'ouverture")));

            // COMPILE MOBILE APP

            features.add(new Feature("0x4D4F42494C455F415050", // hexa code COMPILE_MOBILE_APP = 0x4D4F42494C455F415050
                    new LocalizedString(LANGUAGE.FR, "Compiler l'application mobile"),
                    new LocalizedString(LANGUAGE.FR, "Compiler l'application mobile")));

            // MANAGE DELIVERY ZONES

            features.add(new Feature("0x4D414E4147455F44454C495652595F5A4F4E4553", // hexa code MANAGE_DELIVERY_ZONES = 0x4D414E4147455F44454C495652595F5A4F4E4553
                    new LocalizedString(LANGUAGE.FR, "Gestion des zones de livraison"),
                    new LocalizedString(LANGUAGE.FR, "Gestion des zones de livraison")));

            // DEPLOY NEW DOMAIN NAME

            features.add(new Feature("0x4445504C4F595F4E45575F444F4D41494E5F4E414D45", // hexa code DEPLOY_NEW_DOMAIN_NAME = 0x4445504C4F595F4E45575F444F4D41494E5F4E414D45
                    new LocalizedString(LANGUAGE.FR, "Déployer un nouveau nom de domaine"),
                    new LocalizedString(LANGUAGE.FR, "Déployer un nouveau nom de domaine")));

            // CUSTOMIZE MOBILE APP

            features.add(
                    new Feature("0x434F5354554D495A455F4D4F42494C455F415050", // hexa code CUSTOMIZE_MOBILE_APP = 0x434F5354554D495A455F4D4F42494C455F415050
                            new LocalizedString(LANGUAGE.FR, "Personnaliser l'application mobile"),
                            new LocalizedString(LANGUAGE.FR, "Personnaliser l'application mobile"))
            );

            for (int i = 0; i < features.size(); i++) {
                Feature feature = features.get(i);
                if (!featureService.exitByProperty("code", feature.getCode())) {
                    feature.setId(featureService.createOne(feature));
                } else {
                    Feature f = featureService.getOneEntityByColumnProperty("code", feature.getCode());
                    feature.setId(f.getId());
                    featureService.updateEntity(feature);
                }
            }


            List<OfferType> offerTypeList = new ArrayList<>();

            // Offre sur durée : l'utilisation est limitée dans le temps

            offerTypeList.add(new OfferType("0x4F464645525F54494D455F4C494D49544544", // hexa code OFFER_TIME_LIMITED = 0x4F464645525F54494D455F4C494D49544544
                    new LocalizedString(LANGUAGE.FR, "Offre sur durée"),
                    new LocalizedString(LANGUAGE.FR, "l'utilisation est limitée dans le temps")));

            // Offre sur nombre d'utilisation : l'utilisation est limitée au nombre d'utilisation, un quota est attribué à chaque feature

            offerTypeList.add(new OfferType("0x4F464645525F4E554D4245525F4F465F555345", // hexa code OFFER_NUMBER_OF_USE = 0x4F464645525F4E554D4245525F4F465F555345
                    new LocalizedString(LANGUAGE.FR, "Offre sur nombre d'utilisation"),
                    new LocalizedString(LANGUAGE.FR, "l'utilisation est limitée au nombre d'utilisation, un quota est attribué à chaque feature")));

            for (int i = 0; i < offerTypeList.size(); i++) {
                OfferType offerType = offerTypeList.get(i);
                if (!offerTypeService.exitByProperty("code", offerType.getCode())) {
                    offerType.setId(offerTypeService.createOne(offerType));
                } else {
                    OfferType f = offerTypeService.getOneEntityByColumnProperty("code", offerType.getCode());
                    offerType.setId(f.getId());
                    offerTypeService.updateEntity(offerType);
                }
            }


            List<Offer> offerList = new ArrayList<>();

            // OFFER_FREE // hexa code OFFER_FREE = 0x4F464645525F46524545

            offerList.add(new Offer("0x4F464645525F46524545", "0x4F464645525F54494D455F4C494D49544544", // hexa code OFFER_FREE = 0x4F464645525F46524545
                    "https://res.cloudinary.com/djx5h4cjt/image/upload/v1623349666/offer_free_512x512.png",
                    new LocalizedString(LANGUAGE.FR, "Offre gratuite"),
                    new LocalizedString(LANGUAGE.FR, "Offre gratuite 15 jours"),
                    null,
                    null,
                    false,
                    15,
                    new Price(0, 0, "XOF"),
                    null,
                    null,
                    true,
                    null,
                    null));

            // BASIC OFFER // hexa code OFFER_BASIC = 0x4F464645525F4241534943

            offerList.add(new Offer("0x4F464645525F4241534943", "0x4F464645525F54494D455F4C494D49544544", // hexa code OFFER_BASIC = 0x4F464645525F46524545
                    "https://res.cloudinary.com/djx5h4cjt/image/upload/v1623349666/offer_free_512x512.png",
                    new LocalizedString(LANGUAGE.FR, "Offre GOUHABO"),
                    new LocalizedString(LANGUAGE.FR, "Offre marchand GOUHABO 30 jours"),
                    null,
                    null,
                    true,
                    30,
                    new Price(15000, 0, "XOF"),
                    null,
                    null,
                    true,
                    features,
                    null));


            for (int i = 0; i < offerList.size(); i++) {
                Offer offer = offerList.get(i);
                List<String> featuresIds = new ArrayList<>();
                if (offer.getFeatures() != null) {
                    for (int j = 0; j < offer.getFeatures().size(); j++) {
                        featuresIds.add(offer.getFeatures().get(j).getId());
                    }
                }

                String offerTypeId = offerTypeService.getOneEntityByColumnProperty("code", offer.getTypeId()).getId();
                offer.setTypeId(offerTypeId);
                offer.setFeaturesIds(featuresIds);

                if (!offerService.exitByProperty("code", offer.getCode())) {
                    offer.setId(offerService.createOne(offer));
                } else {
                    Offer f = offerService.getOneEntityByColumnProperty("code", offer.getCode());
                    offer.setId(f.getId());
                    //offerService.updateEntity(offer);
                }
            }


        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void runConfigSeed() throws Exception {
        try {
            File file = new File(appConfig.base_assets_folder() + "configurations.json");

            ObjectMapper mapper = new ObjectMapper();

            //JSON file to Java object
            Configuration[] configurations = mapper.readValue(file, Configuration[].class);
            for (Configuration p :
                    configurations) {
                if (!configurationService.exitByProperty("name", p.getName())) {
                    p.setId(configurationService.createOne(p));
                } else {
                    // check if the value is different
                    Configuration c = configurationService.getOneEntityByColumnProperty("name", p.getName());

                    if (c != null) {
                        Map<String, Object> map = new HashMap<>();

                        if (c.getLabel() == null || !c.getLabel().equals(p.getLabel())) {
                            map.put("label", p.getLabel());
                        }
                        if (c.getType() == null || !c.getType().equals(p.getType())) {
                            map.put("type", p.getType());
                        }
                        if (c.getCategory() == null || !c.getCategory().equals(p.getCategory())) {
                            map.put("category", p.getCategory());
                        }

                        if (c.getEditable() == null || !c.getEditable().equals(p.getEditable())) {
                            map.put("editable", p.getEditable());
                        }
                        if (c.getMobileSupport() == null || !c.getMobileSupport().equals(p.getMobileSupport())) {
                            map.put("mobileSupport", p.getMobileSupport());
                        }

                        if (!map.isEmpty()) {
                            configurationService.updateOne(c.getId(), map);
                        }

                    }
                }
            }


        } catch (IOException e) {
            //Sentry.captureException(e);
            e.printStackTrace();
        }
    }


    private void runSecuritySeed() throws Exception {
        //Sentry.captureMessage("runSecuritySeed :  time = " + new Date().toString());
        //runPermissionsSeed();
        if (!profileService.exitByProperty("code", "ROOT")) {
            Profile root = new Profile();
            root.setName("root");
            root.setCode("ROOT");
            root.setPermissionsIds(new ArrayList<>());
            root.setIsActive(true);
            //root.setCode("ROOT");
            String roleId = profileService.createOne(root);

            UserAdmin administrator = new UserAdmin();
            administrator.setProfileId(roleId);
            administrator.setIsRoot(true);
            administrator.setIsActive(true);
            administrator.setEmail("admin@agbofy.fr");
            administrator.setFirstName("Agbofy");
            administrator.setLastName("Admin");
            // SHA-256 : azerty
            administrator.setPassword("f2d81a260dea8a100dd517984e53c56a7523d96942a834b9cdc249bd4e8c7aa9");

            adminService.createOne(administrator);


            //SEED PERMISSIONS


        }
    }

    private void runPermissionsSeed() throws Exception {
        List<String> permissionsString = new ArrayList<>();
        try {
            File file = new File(appConfig.base_assets_folder() + "permissions.json");

            ObjectMapper mapper = new ObjectMapper();

            //JSON file to Java object
            Permission[] permissionsArray = mapper.readValue(file, Permission[].class);
            List<Permission> permissionList = new ArrayList<>();
            for (Permission p :
                    permissionsArray) {
                if (!permissionService.exitByProperty("code", p.getCode())) {
                    p.setId(permissionService.createOne(p));
                    permissionList.add(p);
                } else {
                    permissionList.add(permissionService.getOneEntityByColumnProperty("code", p.getCode()));
                }
            }
            Map<String, Object> updater = new HashMap<>();

            updater.put("permissionsIds", permissionList.stream().map(permission -> permission.getId()).collect(Collectors.toList()));

            if (!permissionList.isEmpty()) {
                for (int i = 0; i < permissionList.size(); i++) {
                    permissionsString.add(permissionList.get(i).getId());
                }
            }

        } catch (IOException e) {
            //Sentry.captureException(e);
            e.printStackTrace();
        }
    }

}
