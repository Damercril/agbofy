import 'package:flutter/material.dart';
import 'package:kabena/core/repositories/AppRepository.dart';
import 'package:kabena/screens/categories_screen.dart';
import 'package:kabena/screens/profile/profile_screen.dart';
import 'package:kabena/screens/search_screen.dart';
import 'package:kabena/shared_components/loading_screen.dart';
import 'package:kabena/models/article.dart';
import 'package:kabena/models/screen_params/RegisterParams.dart';
import 'package:kabena/models/screen_params/SearchPayloadParam.dart';
import 'package:kabena/screens/cart/cart_screen.dart';
import 'package:kabena/screens/details/details_screen.dart';
import 'package:kabena/screens/home/home_screen.dart';
import 'package:kabena/screens/notifications_screen.dart';
import 'package:kabena/screens/profile/account_deletion_screen.dart';
import 'package:kabena/screens/profile/confidentiality_screen.dart';
import 'package:kabena/screens/profile/my_address_screen.dart';
import 'package:kabena/screens/profile/my_orders_screen.dart';
import 'package:kabena/screens/profile/profile_edition_screen.dart';
import 'package:kabena/screens/profile/warning_screen.dart';
import 'package:kabena/screens/security/edit_password.dart';
import 'package:kabena/screens/security/login_screen.dart';

import 'package:kabena/screens/order_process/Add_address_screen.dart';
import 'package:kabena/screens/order_process/add_card_screen.dart';
import 'package:kabena/screens/article_signal_signal_screen.dart';
import 'package:kabena/screens/order_process/checkout_screen.dart';
import 'package:kabena/screens/code_verify_screen.dart';
import 'package:kabena/screens/security/register_screen.dart';
import 'package:kabena/screens/security/reset_password_screen.dart';
import 'package:kabena/screens/order_process/shopping_screen.dart';
import 'package:kabena/screens/splash_screen.dart';
import 'package:kabena/screens/order_process/status_payment.dart';

// Onboarding screens
import 'package:kabena/screens/onboarding/welcome_screen.dart';
import 'package:kabena/screens/onboarding/phone_verification_screen.dart';
import 'package:kabena/screens/onboarding/pin_verification_screen.dart';
import 'package:kabena/screens/onboarding/business_sector_screen.dart';
import 'package:kabena/screens/onboarding/business_type_screen.dart';
import 'package:kabena/screens/onboarding/shop_logo_question_screen.dart';
import 'package:kabena/screens/onboarding/shop_logo_upload_screen.dart';
import 'package:kabena/screens/onboarding/shop_name_description_screen.dart';
import 'package:kabena/screens/onboarding/shop_location_screen.dart';
import 'package:kabena/screens/onboarding/shop_phone_screen.dart';
import 'package:kabena/screens/onboarding/product_image_question_screen.dart';
import 'package:kabena/screens/onboarding/product_image_upload_screen.dart';
import 'package:kabena/screens/onboarding/product_name_screen.dart';
import 'package:kabena/screens/onboarding/product_description_screen.dart';
import 'package:kabena/screens/onboarding/product_price_screen.dart';
import 'package:kabena/screens/onboarding/product_categories_screen.dart';
import 'package:kabena/screens/onboarding/add_more_products_screen.dart';
import 'package:kabena/screens/onboarding/app_preview_screen.dart';
import 'package:kabena/screens/onboarding/pricing_screen.dart';
import 'package:kabena/screens/onboarding/development_plan_screen.dart';
import 'package:kabena/screens/onboarding/payment_screen.dart';
import 'package:kabena/screens/onboarding/payment_confirmation_screen.dart';
import 'package:kabena/screens/onboarding/setup_info_screen.dart';
import 'package:kabena/screens/onboarding/business_status_screen.dart';
import 'package:kabena/screens/onboarding/app_benefits_screen.dart';
import 'package:kabena/screens/onboarding/setup_assistance_screen.dart';
import 'package:kabena/screens/onboarding/assisted_setup_info_screen.dart';
import 'package:kabena/screens/onboarding/marketing_needs_screen.dart';
import 'package:kabena/screens/onboarding/technician_phone_screen.dart';
import 'package:kabena/screens/onboarding/technician_schedule_screen.dart';
import 'package:kabena/screens/onboarding/technician_summary_screen.dart';
import 'package:kabena/screens/onboarding/first_business_screen.dart';
import 'package:kabena/screens/onboarding/multiple_activities_screen.dart';
import 'package:kabena/screens/onboarding/training_mode_screen.dart';
import 'package:kabena/screens/onboarding/create_product_question_screen.dart';
import 'package:kabena/screens/onboarding/product_added_success_screen.dart';
import 'package:kabena/screens/onboarding/create_pin_screen.dart';
import 'package:kabena/screens/onboarding/product_creation_choice_screen.dart';
import 'package:kabena/screens/onboarding/add_another_product_screen.dart';
import 'package:kabena/screens/onboarding/shop_almost_ready_screen.dart';
import 'package:kabena/screens/onboarding/pricing_transparency_screen.dart';
import 'package:kabena/screens/onboarding/shop_setup_loading_screen.dart';
import 'package:kabena/screens/onboarding/technician_services_screen.dart';

class RouterGenerator {
  static const splashRoute = "/";
  static const introRoute = "/intro";
  static const homeRoute = "/home";
  static const detailsRoute = "/details";
  static const cartRoute = "/cart";
  static const profileRoute = "/profile";
  static const profileEditionRoute = "/profileEdition";
  static const myOrdersRoute = "/myOrders";
  static const myAdressRoute = "/myAddress";
  static const loginRoute = "/login";
  static const registerRoute = "/register";
  static const shoppingRoute = "/shopping";
  static const categoriesRoute = "/categories";
  static const searchProductRoute = "/searchProduct";
  static const notificationsRoute = "/notifications";
  static const resetpasswordRoute = "/resetpassword";
  static const editpasswordRoute = "/editpassword";
  static const checkoutRoute = "/checkout";
  static const addcardRoute = "/addcard";
  static const addadressRoute = "/addadress";
  static const statuspaymentRoute = "/statuspayment";
  static const codeverifyRoute = "/codeverify";
  static const articlesignalRoute = "/articlesignal";
  static const accountDeletionRoute = "/accountdeletion";
  static const confidentialityRoute = "/confidentiality";
  static const warningRoute = "/warning";

  // Onboarding routes
  static const onboardingWelcomeRoute = "/onboarding/welcome";
  static const onboardingPhoneVerificationRoute = "/onboarding/phone-verification";
  static const onboardingPinVerificationRoute = "/onboarding/pin-verification";
  static const onboardingSetupInfoRoute = "/onboarding/setup-info";
  static const onboardingBusinessSectorRoute = "/onboarding/business-sector";
  static const onboardingFirstBusinessRoute = "/onboarding/first-business";
  static const onboardingBusinessStatusRoute = "/onboarding/business-status";
  static const onboardingMarketingNeedsRoute = "/onboarding/marketing-needs";
  static const onboardingMultipleActivitiesRoute = "/onboarding/multiple-activities";
  static const onboardingAppBenefitsRoute = "/onboarding/app-benefits";
  static const onboardingSetupAssistanceRoute = "/onboarding/setup-assistance";
  static const onboardingAssistedSetupInfoRoute = "/onboarding/assisted-setup-info";
  static const onboardingTechnicianPhoneRoute = "/onboarding/technician-phone";
  static const onboardingTrainingModeRoute = "/onboarding/training-mode";
  static const onboardingTechnicianScheduleRoute = "/onboarding/technician-schedule";
  static const onboardingTechnicianSummaryRoute = "/onboarding/technician-summary";
  static const onboardingBusinessTypeRoute = "/onboarding/business-type";
  static const onboardingShopLogoQuestionRoute = "/onboarding/shop-logo-question";
  static const onboardingShopLogoUploadRoute = "/onboarding/shop-logo-upload";
  static const onboardingShopNameDescriptionRoute = "/onboarding/shop-name-description";
  static const onboardingShopLocationRoute = "/onboarding/shop-location";
  static const onboardingShopPhoneRoute = "/onboarding/shop-phone";
  static const onboardingCreateProductQuestionRoute = "/onboarding/create-product-question";
  static const onboardingCreatePinRoute = "/onboarding/create-pin";
  static const onboardingProductCreationChoiceRoute = "/onboarding/product-creation-choice";
  static const onboardingProductImageQuestionRoute = "/onboarding/product-image-question";
  static const onboardingProductImageUploadRoute = "/onboarding/product-image-upload";
  static const onboardingProductAddedSuccessRoute = "/onboarding/product-added-success";
  static const onboardingProductNameRoute = "/onboarding/product-name";
  static const onboardingProductDescriptionRoute = "/onboarding/product-description";
  static const onboardingProductPriceRoute = "/onboarding/product-price";
  static const onboardingProductCategoriesRoute = "/onboarding/product-categories";
  static const onboardingAddAnotherProductRoute = "/onboarding/add-another-product";
  static const onboardingShopSetupLoadingRoute = "/onboarding/shop-setup-loading";
  static const onboardingShopAlmostReadyRoute = "/onboarding/shop-almost-ready";
  static const onboardingTechnicianServicesRoute = "/onboarding/technician-services";
  static const onboardingPricingTransparencyRoute = "/onboarding/pricing-transparency";
  static const onboardingAddMoreProductsRoute = "/onboarding/add-more-products";
  static const onboardingAppPreviewRoute = "/onboarding/app-preview";
  static const onboardingPricingRoute = "/onboarding/pricing";
  static const onboardingDevelopmentPlanRoute = "/onboarding/development-plan";
  static const onboardingDataPreviewRoute = "/onboarding/data-preview";
  static const onboardingPaymentRoute = "/onboarding/payment";
  static const onboardingPaymentConfirmationRoute = "/onboarding/payment-confirmation";

  static Route<dynamic> navigate(RouteSettings setting) {
    debugPrint("RouteSettings $setting");

    bool isSecure = false;

    Widget page = LoadingScreen();

    switch (setting.name) {
      case RouterGenerator.splashRoute:
        page = const SplashScreen();
        break;
      case RouterGenerator.homeRoute:
        page = const HomeScreen();
        break;
      case RouterGenerator.loginRoute:
        page = const LoginScreen();
        break;
      case RouterGenerator.registerRoute:
        page = RegisterScreen(
          params: setting.arguments as RegisterParams?,
        );
        break;
      case RouterGenerator.editpasswordRoute:
        page = const EditPasswordScreen();
        isSecure = true;
        break;
      case RouterGenerator.shoppingRoute:
        page = const ShoppinngScreen();
        break;
      case RouterGenerator.categoriesRoute: 
        page = const CategoriesScreen();
        break;
      case RouterGenerator.warningRoute:
        page = const warningScreen();
        break;
      case RouterGenerator.searchProductRoute:
        page = SearchScreen(
          payload: setting.arguments as SearchPayloadParam,
        );
        break;
      case RouterGenerator.notificationsRoute:
        page = const NotificationsScreen();
        isSecure = true;
        break;
      case RouterGenerator.checkoutRoute:
        page = const CheckoutScreen();
        break;
      case RouterGenerator.articlesignalRoute:
        page = const ArticleSignalScreen();
        break;
      case RouterGenerator.codeverifyRoute:
        page = CodeVerifyScreen();
        break;
      case RouterGenerator.addcardRoute:
        page = AddCardScreen();
        break;
      case RouterGenerator.profileRoute:
        page = ProfileScreen();
        isSecure = true;
        break;
      case RouterGenerator.profileEditionRoute:
        page = ProfileEditionScreen();
        isSecure = true;
        break;
      case RouterGenerator.myOrdersRoute:
        page = MyOrdersScreen();
        isSecure = true;
        break;
      case RouterGenerator.myAdressRoute:
        page = MyAdressScreen();
        isSecure = true;
        break;
      case RouterGenerator.statuspaymentRoute:
        page = StatusPayement(setting.arguments);
        break;
      case RouterGenerator.addadressRoute:
        page = const AddAdressScreen();
        break;
      case RouterGenerator.resetpasswordRoute:
        page = const ResetPasswordScreen();
        break;
      case RouterGenerator.accountDeletionRoute:
        page =  AccountDeletionScreen();
        break;
      case RouterGenerator.confidentialityRoute:
        page =  ConfidentialityScreen();
        break;
      case detailsRoute:
        page = DetailsScreen(product: setting.arguments as Article);
        break;
      case cartRoute:
        page = const CartScreen();
        break;

      // Onboarding routes
      case onboardingWelcomeRoute:
        page = const WelcomeScreen();
        break;
      case onboardingPhoneVerificationRoute:
        page = const PhoneVerificationScreen();
        break;
      case onboardingPinVerificationRoute:
        page = const PinVerificationScreen();
        break;
      case onboardingSetupInfoRoute:
        page = const SetupInfoScreen();
        break;
      case onboardingBusinessSectorRoute:
        page = const BusinessSectorScreen();
        break;
      case onboardingFirstBusinessRoute:
        page = const FirstBusinessScreen();
        break;
      case onboardingBusinessStatusRoute:
        page = const BusinessStatusScreen();
        break;
      case onboardingMarketingNeedsRoute:
        page = const MarketingNeedsScreen();
        break;
      case onboardingMultipleActivitiesRoute:
        page = const MultipleActivitiesScreen();
        break;
      case onboardingAppBenefitsRoute:
        page = const AppBenefitsScreen();
        break;
      case onboardingSetupAssistanceRoute:
        page = const SetupAssistanceScreen();
        break;
      case onboardingAssistedSetupInfoRoute:
        page = const AssistedSetupInfoScreen();
        break;
      case onboardingTechnicianPhoneRoute:
        page = const TechnicianPhoneScreen();
        break;
      case onboardingTrainingModeRoute:
        page = const TrainingModeScreen();
        break;
      case onboardingTechnicianScheduleRoute:
        page = const TechnicianScheduleScreen();
        break;
      case onboardingTechnicianSummaryRoute:
        page = const TechnicianSummaryScreen();
        break;
      case onboardingBusinessTypeRoute:
        page = const BusinessTypeScreen();
        break;
      case onboardingShopLogoQuestionRoute:
        page = const ShopLogoQuestionScreen();
        break;
      case onboardingShopLogoUploadRoute:
        page = const ShopLogoUploadScreen();
        break;
      case onboardingShopNameDescriptionRoute:
        page = const ShopNameDescriptionScreen();
        break;
      case onboardingShopLocationRoute:
        page = const ShopLocationScreen();
        break;
      case onboardingShopPhoneRoute:
        page = const ShopPhoneScreen();
        break;
      case onboardingCreateProductQuestionRoute:
        page = const CreateProductQuestionScreen();
        break;
      case onboardingCreatePinRoute:
        page = const CreatePinScreen();
        break;
      case onboardingProductCreationChoiceRoute:
        page = const ProductCreationChoiceScreen();
        break;
      case onboardingProductImageQuestionRoute:
        final args = setting.arguments as Map<String, dynamic>?;
        page = ProductImageQuestionScreen(
          businessType: args?['businessType'] ?? '',
        );
        break;
      case onboardingProductImageUploadRoute:
        page = const ProductImageUploadScreen();
        break;
      case onboardingProductAddedSuccessRoute:
        page = const ProductAddedSuccessScreen();
        break;
      case onboardingProductNameRoute:
        page = const ProductNameScreen();
        break;
      case onboardingProductDescriptionRoute:
        page = const ProductDescriptionScreen();
        break;
      case onboardingProductPriceRoute:
        page = const ProductPriceScreen();
        break;
      case onboardingProductCategoriesRoute:
        page = const ProductCategoriesScreen();
        break;
      case onboardingAddAnotherProductRoute:
        page = const AddAnotherProductScreen();
        break;
      case onboardingShopSetupLoadingRoute:
        page = const ShopSetupLoadingScreen();
        break;
      case onboardingShopAlmostReadyRoute:
        page = const ShopAlmostReadyScreen();
        break;
      case onboardingTechnicianServicesRoute:
        page = const TechnicianServicesScreen();
        break;
      case onboardingPricingTransparencyRoute:
        page = const PricingTransparencyScreen();
        break;
      case onboardingAddMoreProductsRoute:
        page = const AddMoreProductsScreen();
        break;
      case onboardingAppPreviewRoute:
        page = const AppPreviewScreen();
        break;
      case onboardingPricingRoute:
        page = const PricingScreen();
        break;
      case onboardingDevelopmentPlanRoute:
        page = const DevelopmentPlanScreen();
        break;
      case onboardingDataPreviewRoute:
        // DataPreviewScreen doesn't exist, use AppPreviewScreen instead
        page = const AppPreviewScreen();
        break;
      case onboardingPaymentRoute:
        // PaymentScreen doesn't take shopId parameter
        page = const PaymentScreen();
        break;
      case onboardingPaymentConfirmationRoute:
        page = const PaymentConfirmationScreen();
        break;

      default:
        page = const SplashScreen();
        break;
    }

    bool isAuth = AppRepository().hasUser();

    if (isSecure && !isAuth) {
      page = const LoginScreen();
    }

    return MaterialPageRoute(
      builder: (_) => page,
    );
  }
}
