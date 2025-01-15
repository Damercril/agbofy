import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { PagesRoutingModule } from './pages-routing.module';
import { HomeComponent } from './home/home.component';
import { TarificationComponent } from './tarification/tarification.component';
import { CguComponent } from './cgu/cgu.component';
import { PrivacyComponent } from './privacy/privacy.component';


@NgModule({
  declarations: [
    HomeComponent,
    TarificationComponent,
    CguComponent,
    PrivacyComponent
  ],
  imports: [
    CommonModule,
    PagesRoutingModule
  ]
})
export class PagesModule { }
