import { platformBrowserDynamic } from '@angular/platform-browser-dynamic';

import { AppComponent } from './app/app.component';
import { NzPaginationModule } from 'ng-zorro-antd/pagination';
import { NzTableModule } from 'ng-zorro-antd/table';
import { initialAppRoutes } from './app/globalRouting';
import { provideRouter } from '@angular/router';
import { SlickCarouselModule } from 'ngx-slick-carousel';
import { FormsModule } from '@angular/forms';
import { provideAnimations } from '@angular/platform-browser/animations';
import { BrowserModule, bootstrapApplication } from '@angular/platform-browser';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { NzModalService } from 'ng-zorro-antd/modal';
import { ErrorInterceptor } from './app/helpers/error.interceptor';
import { JwtInterceptor } from './app/helpers/jwt.interceptor';
import {
  HTTP_INTERCEPTORS,
  withInterceptorsFromDi,
  provideHttpClient,
} from '@angular/common/http';
import {
  DEFAULT_CURRENCY_CODE,
  LOCALE_ID,
  importProvidersFrom,
} from '@angular/core';
import { NZ_I18N, fr_FR } from 'ng-zorro-antd/i18n';
import { registerLocaleData } from '@angular/common';
import localeFr from '@angular/common/locales/fr';

registerLocaleData(localeFr, 'fr');

bootstrapApplication(AppComponent, {
  providers: [
    { provide: NZ_I18N, useValue: fr_FR },
    {
      provide: LOCALE_ID,
      useValue: 'fr-FR',
    },
    importProvidersFrom(
      BrowserModule,
      FormsModule,
      SlickCarouselModule,
      NzTableModule,
      NzPaginationModule
    ),

    { provide: DEFAULT_CURRENCY_CODE, useValue: 'CFA' },
    { provide: HTTP_INTERCEPTORS, useClass: JwtInterceptor, multi: true },
    { provide: HTTP_INTERCEPTORS, useClass: ErrorInterceptor, multi: true },
    NzModalService,
    NzNotificationService,
    provideAnimations(),
    provideHttpClient(withInterceptorsFromDi()),
    provideRouter(initialAppRoutes),
  ],
}).catch((err) => console.error(err));
