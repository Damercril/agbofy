import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { LayoutsRoutingModule } from './layouts-routing.module';
import { HaederComponent } from './haeder/haeder.component';
import { FooterComponent } from './footer/footer.component';
import { LayoutsComponent } from './layouts.component';


@NgModule({
  declarations: [
    HaederComponent,
    FooterComponent,
    LayoutsComponent
  ],
  imports: [
    CommonModule,
    LayoutsRoutingModule
  ]
})
export class LayoutsModule { }
