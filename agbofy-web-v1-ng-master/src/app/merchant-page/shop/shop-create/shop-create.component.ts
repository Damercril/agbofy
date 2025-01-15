import { Component } from '@angular/core';
import { FormGroup, FormBuilder, FormControl, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { NzMessageService } from 'ng-zorro-antd/message';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { NzUploadChangeParam, NzUploadFile, NzUploadModule } from 'ng-zorro-antd/upload';
import { Observable, Observer } from 'rxjs';
import { getBase64 } from 'src/app/helpers/base64.convertor';
import { ModalService } from 'src/app/services/modal.service';
import { ShopAccountService } from 'src/app/services/shop-account.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { merchantRouteMap } from 'src/app/utils/merchantRouteMap';
import { numericValidator } from 'src/app/utils/validators';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NgStyle } from '@angular/common';
import { NzModalModule } from 'ng-zorro-antd/modal';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzTagModule } from 'ng-zorro-antd/tag';

@Component({
    selector: 'app-shop-create',
    templateUrl: './shop-create.component.html',
    styleUrls: ['./shop-create.component.scss'],
    standalone: true,
    imports: [
        NzTagModule,
        FormsModule,
        ReactiveFormsModule,
        NzUploadModule,
        NzIconModule,
        NzButtonModule,
        NzModalModule,
        NgStyle,
        NzGridModule,
        NzFormModule,
        NzInputModule,
        NzWaveModule,
    ],
})
export class ShopCreateComponent {
  loading = false;
  isLoading: boolean = false;
  avatarUrl?: string;

  radioValue = 'A';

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

  fileList: NzUploadFile[] = [];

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
      light_theme_main_color: '#ffffff',
      light_theme_secondary_color: '#ff7c41',
      light_theme_tertiarie_color: '#383440',
      light_theme_error_color: '#af2709',
    },
    DARK: {
      dark_theme_main_color: '#000000',
      dark_theme_secondary_color: '#ffffff',
      dark_theme_tertiarie_color: '#383440',
      dark_theme_error_color: '#af2709',
    },
  };

  constructor(
    private msg: NzMessageService,
    private _fb: FormBuilder,
    private _service: ShopAccountService,
    private _modal: ModalService,
    private _router: Router,
    private _notificationService: NzNotificationService
  ) {
    this.form = this._fb.group({
      name: new FormControl('', [Validators.required]),
      about: new FormControl(''),
      email: new FormControl('', [Validators.email]),
      phone: new FormControl('', [Validators.required, numericValidator()]),
      currency: new FormControl('', []),
      longitude: new FormControl('', []),
      latitude: new FormControl('', []),
      level: new FormControl('', []),
      otherSalePlatform: new FormControl('', []),
      category: new FormControl('', []),
      usageType: new FormControl('', []),
      splashColorText: new FormControl('', []),
      copyRightText: new FormControl('(c) Neiba Technologies 2023', []),
      splashColorSurface: new FormControl('', []),
      lightPrimaryColorText: new FormControl('', []),
      lightPrimaryColorSurface: new FormControl('', []),
      lightSecondaryColorText: new FormControl('', []),
      lightSecondaryColorSurface: new FormControl('', []),
      lightTernaryColorText: new FormControl('', []),
      lightTernaryColorSurface: new FormControl('', []),
      lightErrorColorText: new FormControl('', []),
      lightErrorColorSurface: new FormControl('', []),
      darkPrimaryColorText: new FormControl('', []),
      darkPrimaryColorSurface: new FormControl('', []),
      darkSecondaryColorText: new FormControl('', []),
      darkSecondaryColorSurface: new FormControl('', []),
      darkTernaryColorText: new FormControl('', []),
      darkTernaryColorSurface: new FormControl('', []),
      darkErrorColorText: new FormControl('', []),
      darkErrorColorSurface: new FormControl('', []),
      maintenanceMode: new FormControl(false, []),
    });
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

    const keyTHEME = key.split('.');
    const themeKey = keyTHEME[1];
    const propertyKey = keyTHEME[2];

    if (
      this.THEME.hasOwnProperty(themeKey) &&
      this.THEME[themeKey].hasOwnProperty(propertyKey)
    ) {
      let currentTheme = this.THEME[themeKey][propertyKey];

      this.THEME[themeKey][propertyKey] = event.color;
    } else {
      console.error('Invalid THEME key:', themeKey);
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
    // if (this.selectedSplashScreen) {
    //   formData.append('splashScreenImage', this.selectedSplashScreen);
    // }

    // if (this.selectedFavicon) {
    //   formData.append('faviconImage', this.selectedFavicon);
    // }

    if (this.selectedLogo) {
      formData.append('logoImage', this.selectedLogo);
    }
    // if (formRaw.copyRightText) {
    //   formData.append('copyRightText', formRaw.copyRightText);
    // }
    // if (formRaw.splashColorText) {
    //   formData.append('splashColorText', formRaw.splashColorText);
    // }
    // if (formRaw.splashColorSurface) {
    //   formData.append('splashColorSurface', formRaw.splashColorSurface);
    // }

    // formData.append(
    //   'lightPrimaryColorText',
    //   this.THEME.LIGHT.light_theme_main_color
    // );

    // formData.append(
    //   'lightPrimaryColorSurface',
    //   this.THEME.LIGHT.light_theme_main_color
    // );
    // formData.append(
    //   'lightSecondaryColorText',
    //   this.THEME.LIGHT.light_theme_secondary_color
    // );
    // formData.append(
    //   'lightSecondaryColorSurface',
    //   this.THEME.LIGHT.light_theme_secondary_color
    // );
    // formData.append(
    //   'lightTernaryColorText',
    //   this.THEME.LIGHT.light_theme_tertiarie_color
    // );
    // formData.append(
    //   'lightTernaryColorSurface',
    //   this.THEME.LIGHT.light_theme_tertiarie_color
    // );
    // formData.append(
    //   'lightErrorColorText',
    //   this.THEME.LIGHT.light_theme_error_color
    // );

    // formData.append(
    //   'darkPrimaryColorText',
    //   this.THEME.DARK.dark_theme_main_color
    // );

    // formData.append(
    //   'darkSecondaryColorText',
    //   this.THEME.DARK.dark_theme_secondary_color
    // );

    // formData.append(
    //   'darkTernaryColorText',
    //   this.THEME.DARK.dark_theme_tertiarie_color
    // );
    // formData.append(
    //   'darkTernaryColorSurface',
    //   this.THEME.DARK.dark_theme_tertiarie_color
    // );
    // formData.append(
    //   'lightErrorColorText',
    //   this.THEME.DARK.dark_theme_error_color
    // );
    this.isLoading = true;
    this._service.create(formData).subscribe({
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
          'Une erreur est survenue lors de la création de votre boutique'
        );
        this.isLoading = false;
      },
    });
  }

  displaySuccessModal() {
    this._modal.successShopCreation().subscribe((response) => {
      if (response.continue) {
        this._router.navigate([merchantRouteMap.dashboard]);
      }
    });
  }

  goDashboard() {
    this._router.navigate([merchantRouteMap.dashboard]);
  }
}
