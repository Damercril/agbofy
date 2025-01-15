import { Component } from '@angular/core';
import { Observable, Observer } from 'rxjs';

import { NzMessageService } from 'ng-zorro-antd/message';
import {
  NzUploadChangeParam,
  NzUploadFile,
  NzUploadModule,
} from 'ng-zorro-antd/upload';
import {
  FormGroup,
  FormBuilder,
  FormControl,
  Validators,
  FormsModule,
  ReactiveFormsModule,
} from '@angular/forms';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { getBase64 } from 'src/app/helpers/base64.convertor';
import { ModalService } from 'src/app/services/modal.service';
import { ShopAccountService } from 'src/app/services/shop-account.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { merchantRouteMap } from 'src/app/utils/merchantRouteMap';
import { numericValidator } from 'src/app/utils/validators';
import { IShop } from 'src/app/interfaces/IShop';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzDividerModule } from 'ng-zorro-antd/divider';
import { NzRadioModule } from 'ng-zorro-antd/radio';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { SimpleColorPickerComponent } from './components/simple-color-picker/simple-color-picker.component';
import { NgStyle } from '@angular/common';
import { NzModalModule } from 'ng-zorro-antd/modal';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { SliderComponent } from './components/slider/slider.component';
import { routeMap } from 'src/app/utils/routeMap';
import { UtilsService } from 'src/app/services/utils.service';

@Component({
  selector: 'app-home-params',
  templateUrl: './home-params.component.html',
  styleUrls: ['./home-params.component.scss'],
  standalone: true,
  imports: [
    FormsModule,
    ReactiveFormsModule,
    SliderComponent,
    NzUploadModule,
    NzIconModule,
    NzButtonModule,
    NzModalModule,
    NgStyle,
    SimpleColorPickerComponent,
    NzGridModule,
    NzFormModule,
    NzInputModule,
    NzSelectModule,
    NzRadioModule,
    NzDividerModule,
    NzWaveModule,
  ],
})
export class HomeParamsComponent {
  loading = false;
  isLoading: boolean = false;

  form!: FormGroup;
  storeLinks = [];
  socialLinks = [];
  splashScreenImage: any;
  faviconImage: any;
  logoImage: any;
  selectedAvatar: File | any;
  selectedSplashScreen: File | any;
  selectedIdentityPicture: File | any;
  selectedFavicon: File | any;
  selectedLogo: File | any;
  loadingDeleteShopBtn: boolean = false;
  fileList: NzUploadFile[] = [];

  shopPublishedStatus: number = 0;

  fileFaviconList: NzUploadFile[] = [];
  fileLogoList: NzUploadFile[] = [];
  previewFaviconImage: string | undefined = '';
  previewFaviconVisivile = false;
  previewLogoVisivile: boolean = false;

  previewImage: string | undefined = '';
  previewLogo: string | undefined = '';
  previewVisible = false;

  defaultSplashScreenSurfaceColor: string = '#e66465';
  defaultSplashScreenTextColor: string = '#ffffff';

  THEME: any = {
    LIGHT: {
      primary: {
        surface: '#e66465',
        text: '#ffffff',
      },
      secondary: {
        surface: '#ffffff',
        text: '#ffffff',
      },
      ternary: {
        surface: '#ffffff',
        text: '#ffffff',
      },

      error: {
        surface: '#e66465',
        text: '#ffffff',
      },
    },
    DARK: {
      primary: {
        surface: '#000000',
        text: '#ffffff',
      },
      secondary: {
        surface: '#ffffff',
        text: '#ffffff',
      },
      ternary: {
        surface: '#ffffff',
        text: '#ffffff',
      },
      error: {
        surface: '#ffffff',
        text: '#ffffff',
      },
    },
  };

  images = [
    {
      imagesSrc: '/assets/images/imgSlide.svg',
    },
    {
      imagesSrc: '/assets/images/imgSlide.svg',
    },
    {
      imagesSrc: '/assets/images/imgSlide.svg',
    },
    {
      imagesSrc: '/assets/images/imgSlide.svg',
    },
  ];
  shop!: IShop;

  constructor(
    private msg: NzMessageService,
    private _fb: FormBuilder,
    private _service: ShopAccountService,
    private _modal: ModalService,
    private _router: Router,
    private _notificationService: NzNotificationService,
    private _shopService: ShopAccountService,
    private _utilService: UtilsService
  ) {
    this._shopService.profile$.subscribe((response) => {
      this.shop = response;
      if (this.shop.image) {
        this.previewImage = this.shop.image;
      }

      this.shopPublishedStatus = this.shop.maintenance ? 0 : 1;

      this.renderImages();
    });

    this.form = this._fb.group({
      name: new FormControl(this.shop.name.fr, [Validators.required]),
      about: new FormControl(this.shop.description.fr),
      localDomain: new FormControl(this.shop.localDomain),
      email: new FormControl(this.shop.email, [Validators.email]),
      phone: new FormControl(
        this.shop.address.telephone && this.shop.address.telephone[0],
        [numericValidator()]
      ),
      currency: new FormControl(this.shop.currency, []),
      longitude: new FormControl('', []),
      latitude: new FormControl('', []),
      level: new FormControl('', []),
      otherSalePlatform: new FormControl('', []),
      category: new FormControl('', []),
      usageType: new FormControl('', []),
      splashColorText: new FormControl(this.shop.splash.text, []),
      copyRightText: new FormControl(this.shop.splash.copyRight.fr, []),
      splashColorSurface: new FormControl(this.shop.splash.surface, []),
      lightPrimaryColorText: new FormControl(
        this.shop.lightTheme.primary.text,
        []
      ),
      lightPrimaryColorSurface: new FormControl(
        this.shop.lightTheme.primary.surface,
        []
      ),
      lightSecondaryColorText: new FormControl(
        this.shop.lightTheme.secondary.text,
        []
      ),
      lightSecondaryColorSurface: new FormControl(
        this.shop.lightTheme.secondary.surface,
        []
      ),
      lightTernaryColorText: new FormControl(
        this.shop.lightTheme.ternary.text,
        []
      ),
      lightTernaryColorSurface: new FormControl(
        this.shop.lightTheme.ternary.surface,
        []
      ),
      lightErrorColorText: new FormControl(this.shop.lightTheme.error.text, []),
      lightErrorColorSurface: new FormControl(
        this.shop.lightTheme.error.surface,
        []
      ),
      darkPrimaryColorText: new FormControl(
        this.shop.darkTheme.primary.text,
        []
      ),
      darkPrimaryColorSurface: new FormControl(
        this.shop.darkTheme.primary.surface,
        []
      ),
      darkSecondaryColorText: new FormControl(
        this.shop.darkTheme.secondary.text,
        []
      ),
      darkSecondaryColorSurface: new FormControl(
        this.shop.darkTheme.secondary.surface,
        []
      ),
      darkTernaryColorText: new FormControl(
        this.shop.darkTheme.ternary.surface,
        []
      ),
      darkTernaryColorSurface: new FormControl(
        this.shop.darkTheme.ternary.surface,
        []
      ),
      darkErrorColorText: new FormControl(this.shop.darkTheme.error.text, []),
      darkErrorColorSurface: new FormControl(
        this.shop.darkTheme.ternary.surface,
        []
      ),
      maintenanceMode: new FormControl(false, []),
    });

    this.updateThemeValues();
  }

  handlePreview = async (file: NzUploadFile): Promise<void> => {
    if (!file.url && !file['preview']) {
      file['preview'] = await getBase64(file.originFileObj!);
    }
    this.previewImage = file.url || file['preview'];
    this.previewVisible = true;
  };

  handleImageChange(info: NzUploadChangeParam): void {
    if (info.file) {
      this.selectedSplashScreen = info.file.originFileObj as File;
    }
  }

  handleLogoPreview = async (file: NzUploadFile): Promise<void> => {
    if (!file.url && !file['preview']) {
      file['preview'] = await getBase64(file.originFileObj!);
    }
    this.previewLogo = file.url || file['preview'];
    this.previewLogoVisivile = true;
  };

  handleLogoChange(info: NzUploadChangeParam): void {
    if (info.file) {
      this.selectedLogo = info.file.originFileObj as File;
    }
  }
  handleFaviconPreview = async (file: NzUploadFile): Promise<void> => {
    if (!file.url && !file['preview']) {
      file['preview'] = await getBase64(file.originFileObj!);
    }
    this.previewFaviconImage = file.url || file['preview'];
    this.previewFaviconVisivile = true;
  };

  handleFaviconChange(info: NzUploadChangeParam): void {
    if (info.file) {
      this.selectedFavicon = info.file.originFileObj as File;
    }
  }

  onSplashScreenBackgroundColorChange(event: any) {
    this.defaultSplashScreenSurfaceColor = event.color;
    this.form.get('splashColorSurface')?.patchValue(event.color);
  }
  onSplashScreenTextColorChange(event: any) {
    this.defaultSplashScreenSurfaceColor = event.color;
    this.form.get('splashColorText')?.patchValue(event.color);
  }

  handleThemeColorChange(event: any) {
    const key = event.key;
    const keyParts = key.split('.');

    if (keyParts.length === 4) {
      const themeKey = keyParts[1];
      const sectionKey = keyParts[2];
      const propertyKey = keyParts[3];

      if (
        this.THEME.hasOwnProperty(themeKey) &&
        this.THEME[themeKey].hasOwnProperty(sectionKey) &&
        this.THEME[themeKey][sectionKey].hasOwnProperty(propertyKey)
      ) {
        this.THEME[themeKey][sectionKey][propertyKey] = event.color;
      } else {
        console.error('Invalid THEME key:', themeKey);
      }

      console.log(this.THEME);
    } else {
      console.error('Invalid key format:', key);
    }
  }

  onSubmit() {
    const formData = new FormData();
    const formRaw = this.form.getRawValue();
    formData.append('name', formRaw.name);

    if (formRaw.about) {
      formData.append('about', formRaw.about);
    }

    if (formRaw.email) {
      formData.append('email', formRaw.email);
    }

    if (formRaw.phone) {
      formData.append('phone', formRaw.phone);
    }

    if (formRaw.currency) {
      formData.append('currency', formRaw.currency);
    }
    if (this.selectedSplashScreen) {
      formData.append('splashScreenImage', this.selectedSplashScreen);
    }

    if (this.selectedFavicon) {
      formData.append('faviconImage', this.selectedFavicon);
    }

    if (this.selectedLogo) {
      formData.append('logoImage', this.selectedLogo);
    }
    if (formRaw.copyRightText) {
      formData.append('copyRightText', formRaw.copyRightText);
    }

    //Gerer les thèmes

    if (formRaw.splashColorText) {
      formData.append('splashColorText', formRaw.splashColorText);
    }
    if (formRaw.splashColorSurface) {
      formData.append('splashColorSurface', formRaw.splashColorSurface);
    }

    formData.append('lightPrimaryColorText', this.THEME.LIGHT.primary.text);

    formData.append(
      'lightPrimaryColorSurface',
      this.THEME.LIGHT.primary.surface
    );
    formData.append('lightSecondaryColorText', this.THEME.LIGHT.secondary.text);
    formData.append(
      'lightSecondaryColorSurface',
      this.THEME.LIGHT.secondary.surface
    );
    formData.append('lightTernaryColorText', this.THEME.LIGHT.ternary.text);
    formData.append(
      'lightTernaryColorSurface',
      this.THEME.LIGHT.ternary.surface
    );
    formData.append('lightErrorColorText', this.THEME.LIGHT.error.text);
    formData.append('lightErrorColorSurface', this.THEME.LIGHT.error.surface);

    formData.append('darkErrorColorText', this.THEME.DARK.error.text);
    formData.append('darkErrorColorSurface', this.THEME.DARK.error.surface);

    formData.append('darkPrimaryColorText', this.THEME.DARK.primary.text);

    formData.append('darkSecondaryColorText', this.THEME.DARK.secondary.text);

    formData.append('darkTernaryColorText', this.THEME.DARK.ternary.text);
    formData.append('darkTernaryColorSurface', this.THEME.DARK.ternary.surface);

    formData.append(
      'maintenanceMode',
      this.shopPublishedStatus.toString() === '0' ? '1' : '0'
    );
    this.isLoading = true;
    this._service.editOne(formData, this.shop.id).subscribe({
      next: (response: any) => {
        if (
          response.statusCode === API_RESPONSE_STATUS.SUCCESS ||
          response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000
        ) {
          this.displaySuccessModal();
        } else {
          this._notificationService.error('Erreur', response.statusMessage);
          this.isLoading = false;
        }
      },
      error: (error: any) => {
        this._notificationService.error(
          'Erreur',
          'Une erreur est survenue lors de la mise à jour des informations de votre boutique'
        );
        this.isLoading = false;
      },
    });
  }

  displaySuccessModal() {
    this._modal
      .successShopCreation('Félicitation', 'Boutique mise a jour')
      .subscribe((response) => {
        if (response.continue) {
          window.location.reload();
        }
      });
  }

  goDashboard() {
    this._router.navigate([merchantRouteMap.dashboard]);
  }

  updateThemeValues() {
    const lightTheme = this.shop.lightTheme;
    const darkTheme = this.shop.darkTheme;

    // Light Mode
    this.THEME.LIGHT.primary.text = lightTheme.primary.text;
    this.THEME.LIGHT.primary.surface = lightTheme.primary.surface;

    this.THEME.LIGHT.secondary.text = lightTheme.secondary.text;
    this.THEME.LIGHT.secondary.surface = lightTheme.secondary.surface;

    this.THEME.LIGHT.ternary.text = lightTheme.ternary.text;
    this.THEME.LIGHT.ternary.surface = lightTheme.ternary.surface;

    this.THEME.LIGHT.error.surface = lightTheme.error.surface;
    this.THEME.LIGHT.error.text = lightTheme.error.text;

    // DARK Mode
    this.THEME.DARK.primary.text = darkTheme.primary.text;
    this.THEME.DARK.primary.surface = darkTheme.primary.surface;

    this.THEME.DARK.secondary.text = darkTheme.secondary.text;
    this.THEME.DARK.secondary.surface = darkTheme.secondary.surface;

    this.THEME.DARK.ternary.text = darkTheme.ternary.text;
    this.THEME.DARK.ternary.surface = darkTheme.ternary.surface;

    this.THEME.DARK.error.text = darkTheme.error.text;
    this.THEME.DARK.error.surface = darkTheme.error.surface;
  }

  renderImages() {
    if (this.shop.image !== null && this.shop.image !== undefined) {
      this.fileLogoList.push({
        uid: '1234',
        name: 'logo.png',
        status: 'done',
        url: this.shop.image,
      });
    }

    if (this.shop.favicon !== null && this.shop.favicon !== undefined) {
      this.fileFaviconList.push({
        uid: '1',
        name: 'favicon.png',
        status: 'done',
        url: this.shop.favicon,
      });
    }
    if (this.shop.splash !== null && this.shop.splash !== undefined) {
      this.fileList.push({
        uid: '1',
        name: 'splashscreen.png',
        status: 'done',
        url: this.shop.splash.image!,
      });
    }
  }

  goMerchandProfile() {
    this._router.navigate([routeMap.merchantProfile]);
  }

  onDeleteShop() {
    this.loadingDeleteShopBtn = true;
    this._modal
      .openDeleteModal(
        'Attention',
        'Vous êtes sur le point de supprimer cette boutique. Veuillez noter que cette action entraînera la perte irréversible de toutes les données enregistrées relatives à cette boutique.'
      )
      .subscribe((response) => {
        if (response.confirmed) {
          this._service.delete(this.shop.id).subscribe({
            next: (response: any) => {
              console.log(response);
              if (
                response.statusCode === API_RESPONSE_STATUS.SUCCESS ||
                response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000
              ) {
                this._utilService.ForceLogout();
              }
            },
            error: (error: any) => {},
          });
        }
      });
  }
}
