import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { MapUIComponent } from '../components/UI/map-ui/map-ui.component';
import { GridUIComponent } from '../components/UI/grid-ui/grid-ui.component';
import { TableUIComponent } from '../components/UI/table-ui/table-ui.component';
import { NgIf } from '@angular/common';
import { StatsComponent } from '../components/stats/stats.component';
import { TopnavigationUIComponent } from '../components/UI/topnavigation-ui/topnavigation-ui.component';
import {
  formatCustomEndDate,
  formatCustomStartDate,
  formatDate,
} from 'src/app/utils/date-formatter';
import { NzDatePickerModule } from 'ng-zorro-antd/date-picker';
import { FormsModule } from '@angular/forms';
import { NzSelectModule } from 'ng-zorro-antd/select';

@Component({
  selector: 'app-order-list',
  templateUrl: './order-list.component.html',
  styleUrls: ['./order-list.component.scss'],
  standalone: true,
  imports: [
    TopnavigationUIComponent,
    StatsComponent,
    NgIf,
    TableUIComponent,
    NzDatePickerModule,
    GridUIComponent,
    MapUIComponent,
    FormsModule,
    NzSelectModule,
  ],
})
export class OrderListComponent {
  displayMode: string = 'LIST';
  startDate: string = '';
  endDate: string = '';
  selectedDateRange: Date[] | null = [];

  ORDER_CATEGORY = [
    {
      value: '',
      libelle: 'Toutes les commandes',
    },
    {
      value: 'CREATED',
      libelle: 'Nouvelles commandes',
    },
    {
      value: 'ACCEPTED',
      libelle: 'Commandes acceptées',
    },
    {
      value: 'PREPARED',
      libelle: 'Commandes en cours de préparation',
    },
    {
      value: 'PICKUP',
      libelle: 'Commandes récupérées par le livreur',
    },
    {
      value: 'ONGOING',
      libelle: 'Commandes en cour de livraison',
    },
    {
      value: 'DELIVERED',
      libelle: 'Commandes livrées',
    },
    {
      value: 'CANCEL',
      libelle: 'Commandes annulées',
    },
    {
      value: 'ANY_PROBLEM',
      libelle: 'Commande ayant un problème',
    },
  ];
  status: string = '';
  search: string = '';

  constructor(private _router: Router) {
    // this.selectedDateRange = [new Date(this.startDate), new Date(this.endDate)];
  }
  //Gestion de comment afficher les articles grilles/Liste

  toggleViewMode(event: any) {
    this.displayMode = event;
  }

  onFilterWithDate(e: any) {
    if (e.length === 2) {
      this.startDate = formatCustomStartDate(e[0]);
      this.endDate = formatCustomEndDate(e[1]);
    } else {
      return;
    }
  }

  goCreate(event: any) {}

  handleSearch(e: string) {
    this.search = e;
  }

  onChangeFilter(event: any) {
    this.status = event;
  }
}
